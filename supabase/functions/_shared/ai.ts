// Casa Crew — codice in comune alle funzioni AI (write-property-text,
// write-topic-post): CORS, risposte JSON, autenticazione, toni, Gemini e
// log dei consumi. Le funzioni lo importano con "../_shared/ai.ts".

import { createClient, type SupabaseClient } from "jsr:@supabase/supabase-js@2";

// Comprende i token di ragionamento dei modelli che "pensano": con un limite
// troppo basso il testo può uscire vuoto.
const MAX_OUTPUT_TOKENS = 2048;

const SUPABASE_URL = Deno.env.get("SUPABASE_URL")!;
const ANON_KEY = Deno.env.get("SUPABASE_ANON_KEY")!;
const GEMINI_API_KEY = Deno.env.get("GEMINI_API_KEY");
// Il modello Gemini dei testi, es. "gemini-3.5-flash-lite".
const GEMINI_MODEL = Deno.env.get("GEMINI_MODEL");

export const corsHeaders = {
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Headers": "authorization, content-type, apikey, x-client-info",
  "Access-Control-Allow-Methods": "POST, OPTIONS",
};

export const UUID_RE = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;

// Le chiavi sono i nomi di Character in Dart.
export const TONES: Record<string, string> = {
  precise: "Preciso: frasi chiare e concrete, dati in evidenza, niente enfasi.",
  empathetic: "Empatico: caldo e attento alle persone, senza essere sdolcinato.",
  brilliant: "Brillante: vivace e con energia, qualche immagine evocativa, senza esagerare.",
};

export /** Taglia a [max] caratteri senza spezzare l'ultima parola. */
function cut(value: string, max: number): string {
  const v = value.trim();
  if (v.length <= max) return v;
  const head = v.slice(0, max);
  const space = head.lastIndexOf(" ");
  return (space > max * 0.6 ? head.slice(0, space) : head).trimEnd();
}

export function json(status: number, body: unknown) {
  return new Response(JSON.stringify(body), {
    status,
    headers: { ...corsHeaders, "Content-Type": "application/json" },
  });
}

/**
 * Controlli comuni prima dell'input: metodo, configurazione, utente.
 * Restituisce il client con la RLS dell'utente e il body JSON, oppure la
 * risposta d'errore già pronta (anche per l'OPTIONS del CORS).
 */
export async function authorize(
  req: Request,
): Promise<{ userClient: SupabaseClient; body: Record<string, unknown> } | Response> {
  if (req.method === "OPTIONS") return new Response(null, { headers: corsHeaders });
  if (req.method !== "POST") return json(405, { error: "method_not_allowed" });
  if (!GEMINI_API_KEY || !GEMINI_MODEL) return json(500, { error: "server_not_configured" });

  const token = (req.headers.get("Authorization") ?? "").replace(/^Bearer\s+/i, "");
  if (!token) return json(401, { error: "unauthorized" });

  const userClient = createClient(SUPABASE_URL, ANON_KEY, {
    global: { headers: { Authorization: `Bearer ${token}` } },
    auth: { persistSession: false },
  });
  const { data: userData, error: userError } = await userClient.auth.getUser(token);
  if (userError || !userData.user) return json(401, { error: "unauthorized" });

  try {
    return { userClient, body: await req.json() };
  } catch {
    return json(400, { error: "invalid_json" });
  }
}

export type GeminiResponse = {
  candidates?: { content?: { parts?: { text?: string; thought?: boolean }[] } }[];
  usageMetadata?: { promptTokenCount?: number; candidatesTokenCount?: number; thoughtsTokenCount?: number };
};

/** Il testo della prima risposta di Gemini, senza le parti di ragionamento. */
export function outputText(res: GeminiResponse): string {
  return (res.candidates?.[0]?.content?.parts ?? [])
    .filter((p) => !p.thought && typeof p.text === "string")
    .map((p) => p.text)
    .join("")
    .trim();
}

/**
 * Chiama Gemini. [json] = schema della risposta strutturata (JSON), se serve.
 * Restituisce il testo e i consumi, oppure un errore già pronto per il client.
 */
export async function callGemini(
  instructions: string,
  input: string,
  responseSchema?: unknown,
): Promise<{ text: string; usage: GeminiResponse["usageMetadata"] } | Response> {
  let res: Response;
  try {
    res = await fetch(
      `https://generativelanguage.googleapis.com/v1beta/models/${GEMINI_MODEL}:generateContent`,
      {
        method: "POST",
        headers: { "x-goog-api-key": GEMINI_API_KEY!, "Content-Type": "application/json" },
        body: JSON.stringify({
          systemInstruction: { parts: [{ text: instructions }] },
          contents: [{ role: "user", parts: [{ text: input }] }],
          generationConfig: {
            maxOutputTokens: MAX_OUTPUT_TOKENS,
            ...(responseSchema
              ? { responseMimeType: "application/json", responseSchema }
              : {}),
          },
        }),
      },
    );
  } catch (e) {
    console.error("gemini fetch", e);
    return json(502, { error: "provider_unreachable" });
  }
  if (!res.ok) {
    console.error("gemini status", res.status, (await res.text().catch(() => "")).slice(0, 300));
    return json(502, { error: "provider_error" });
  }
  const data: GeminiResponse = await res.json();
  return { text: outputText(data), usage: data.usageMetadata ?? {} };
}

export function logUsage(
  fn: string,
  requestId: string,
  kind: string,
  usage: GeminiResponse["usageMetadata"],
) {
  // TODO(budget AI): oggi i consumi finiscono solo nei log, perché tabella e
  // funzioni del budget (ai_usage, reserve/settle_ai_usage) sono state tolte
  // con 20261202000019_drop_unused_tables. Da rivedere: tetto per agenzia o
  // per utente, prenotazione prima della chiamata a Gemini e costo reale dopo.
  const u = usage ?? {};
  console.log(fn, requestId, kind, "tokens in/out/thoughts",
    u.promptTokenCount ?? 0, u.candidatesTokenCount ?? 0, u.thoughtsTokenCount ?? 0);
}
