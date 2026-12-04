// Casa Crew — Edge Function `crew-generate`: un testo della squadra scritto
// dall'AI con Google Gemini, quando il consulente sceglie "AI".
//
// POST /functions/v1/crew-generate
//   Authorization: Bearer <JWT dell'utente>
//   {
//     "request_id": uuid,            // nuovo a ogni richiesta (per i log)
//     "draft_id": uuid,              // bozza dell'immobile in social_drafts
//     "kind": "socialPost" | ...,    // CrewTaskKind.name
//     "tone": "precise" | "empathetic" | "brilliant",
//     "persona_name": "Mia",
//     "persona_character": "brilliant",
//     "client_name": "Sig.ra Russo"  // solo per le attività verso un cliente
//   }
//
// Risposta 200: { "text": "..." }
// Errori: 400 input, 401 non autenticato, 404 bozza non trovata (o non ancora
// sincronizzata), 502 Gemini.
// L'app, se riceve un errore, usa il testo da modello.
//
// I dati dell'immobile non arrivano dal client: si leggono dalla bozza con la
// RLS dell'utente, quindi solo le sue bozze (o quelle che il suo ruolo può
// leggere).

import { createClient } from "jsr:@supabase/supabase-js@2";

// Comprende i token di ragionamento dei modelli che "pensano": con un limite
// troppo basso il testo può uscire vuoto.
const MAX_OUTPUT_TOKENS = 2048;

const SUPABASE_URL = Deno.env.get("SUPABASE_URL")!;
const ANON_KEY = Deno.env.get("SUPABASE_ANON_KEY")!;
const GEMINI_API_KEY = Deno.env.get("GEMINI_API_KEY");
// Il modello Gemini dei testi, es. "gemini-3.5-flash-lite".
const GEMINI_MODEL = Deno.env.get("GEMINI_MODEL");

const corsHeaders = {
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Headers": "authorization, content-type, apikey, x-client-info",
  "Access-Control-Allow-Methods": "POST, OPTIONS",
};

const UUID_RE = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;

// --- Attività e toni ----------------------------------------------------------
// Le chiavi sono i nomi degli enum Dart (CrewTaskKind, Character).

type Kind =
  | "listing" | "socialPost" | "reelScript"
  | "firstReply" | "afterVisit" | "priceRequest"
  | "visitSheet" | "pitch" | "buyerQuestions";

const TASKS: Record<Kind, { client: boolean; brief: string }> = {
  listing: {
    client: false,
    brief: "Annuncio immobiliare per i portali: 80-150 parole, un titolo breve, poi descrizione dell'immobile e prezzo in fondo se c'è.",
  },
  socialPost: {
    client: false,
    brief: "Didascalia per un post Instagram/Facebook: una prima frase che aggancia, 2-4 frasi sull'immobile, un invito a scrivere per una visita, poi 3-6 hashtag pertinenti su una riga. Massimo 1200 caratteri. Emoji con misura, al massimo 3.",
  },
  reelScript: {
    client: false,
    brief: "Copione di un reel di 30 secondi: 4-5 scene con i secondi (es. 0-5 s), cosa si inquadra e la voce fuori campo.",
  },
  firstReply: {
    client: true,
    brief: "Prima risposta a un cliente che ha chiesto informazioni sull'immobile: conferma che è disponibile, riassumi i dati principali e proponi una visita. Breve, adatto a WhatsApp o email.",
  },
  afterVisit: {
    client: true,
    brief: "Messaggio al cliente dopo la visita all'immobile: ringrazia, offri risposte su spese, tempi o mutuo, proponi un secondo appuntamento. Breve.",
  },
  priceRequest: {
    client: true,
    brief: "Risposta a un cliente che chiede del prezzo: comunica la richiesta se c'è, spiega che la proprietà valuta proposte motivate e proponi di parlarne. Se il prezzo non c'è, proponi di parlarne a voce senza inventare cifre.",
  },
  visitSheet: {
    client: false,
    brief: "Scheda per il consulente prima della visita: cosa portare, percorso consigliato tra gli ambienti, punti da verificare. Elenco puntato.",
  },
  pitch: {
    client: false,
    brief: "Presentazione a voce di circa 60 secondi da dire al cliente durante la visita. Frasi naturali, niente elenchi.",
  },
  buyerQuestions: {
    client: true,
    brief: "Domande che il consulente fa all'acquirente per capire le sue esigenze (tempi, mutuo, priorità, decisori). 5-7 domande in elenco. Il nome del cliente serve solo per il titolo.",
  },
};

const TONES: Record<string, string> = {
  precise: "Preciso: frasi chiare e concrete, dati in evidenza, niente enfasi.",
  empathetic: "Empatico: caldo e attento alle persone, senza essere sdolcinato.",
  brilliant: "Brillante: vivace e con energia, qualche immagine evocativa, senza esagerare.",
};

function json(status: number, body: unknown) {
  return new Response(JSON.stringify(body), {
    status,
    headers: { ...corsHeaders, "Content-Type": "application/json" },
  });
}

type DraftRow = {
  title: string | null;
  contract: string | null;
  city: string | null;
  area: string | null;
  sqm: string | null;
  rooms: string | null;
  baths: string | null;
  price: string | null;
  price_period: string | null;
};

/** I dati dell'immobile per il prompt: solo i campi compilati. */
function propertyFacts(d: DraftRow): string {
  const period: Record<string, string> = { month: "al mese", week: "a settimana", day: "al giorno" };
  const lines = [
    d.title && `Titolo: ${d.title}`,
    d.contract && `Contratto: ${d.contract === "rent" ? "affitto" : "vendita"}`,
    (d.area || d.city) && `Luogo: ${[d.area, d.city].filter(Boolean).join(", ")}`,
    d.sqm && `Superficie: ${d.sqm} m²`,
    d.rooms && `Locali: ${d.rooms}`,
    d.baths && `Bagni: ${d.baths}`,
    d.price && `Prezzo: ${d.price} €${d.price_period && period[d.price_period] ? " " + period[d.price_period] : ""}`,
  ].filter(Boolean);
  return lines.length ? lines.join("\n") : "Nessun dato compilato.";
}

type GeminiResponse = {
  candidates?: { content?: { parts?: { text?: string; thought?: boolean }[] } }[];
  usageMetadata?: { promptTokenCount?: number; candidatesTokenCount?: number; thoughtsTokenCount?: number };
};

/** Il testo della prima risposta di Gemini, senza le parti di ragionamento. */
function outputText(res: GeminiResponse): string {
  return (res.candidates?.[0]?.content?.parts ?? [])
    .filter((p) => !p.thought && typeof p.text === "string")
    .map((p) => p.text)
    .join("")
    .trim();
}

Deno.serve(async (req) => {
  if (req.method === "OPTIONS") return new Response(null, { headers: corsHeaders });
  if (req.method !== "POST") return json(405, { error: "method_not_allowed" });
  if (!GEMINI_API_KEY || !GEMINI_MODEL) return json(500, { error: "server_not_configured" });

  // --- Autenticazione ----------------------------------------------------------
  const token = (req.headers.get("Authorization") ?? "").replace(/^Bearer\s+/i, "");
  if (!token) return json(401, { error: "unauthorized" });

  const userClient = createClient(SUPABASE_URL, ANON_KEY, {
    global: { headers: { Authorization: `Bearer ${token}` } },
    auth: { persistSession: false },
  });

  const { data: userData, error: userError } = await userClient.auth.getUser(token);
  if (userError || !userData.user) return json(401, { error: "unauthorized" });

  // --- Input -------------------------------------------------------------------
  let body: Record<string, unknown>;
  try {
    body = await req.json();
  } catch {
    return json(400, { error: "invalid_json" });
  }
  const str = (k: string) => (typeof body[k] === "string" ? (body[k] as string).trim() : "");
  const requestId = str("request_id");
  const draftId = str("draft_id");
  const kind = str("kind") as Kind;
  const tone = str("tone");
  const personaName = str("persona_name");
  const personaCharacter = str("persona_character");
  const clientName = str("client_name");

  if (!UUID_RE.test(requestId)) return json(400, { error: "invalid_request_id" });
  if (!UUID_RE.test(draftId)) return json(400, { error: "invalid_draft_id" });
  if (!(kind in TASKS)) return json(400, { error: "invalid_kind" });
  if (!(tone in TONES)) return json(400, { error: "invalid_tone" });
  if (!(personaCharacter in TONES)) return json(400, { error: "invalid_persona_character" });
  if (personaName.length < 1 || personaName.length > 24) return json(400, { error: "invalid_persona_name" });
  if (clientName.length > 80) return json(400, { error: "invalid_client_name" });
  const task = TASKS[kind];

  // --- Bozza (la RLS garantisce che l'utente possa leggerla) -------------------
  const { data: draft } = await userClient
    .from("social_drafts")
    .select("title, contract, city, area, sqm, rooms, baths, price, price_period")
    .eq("id", draftId)
    .is("deleted_at", null)
    .maybeSingle<DraftRow>();
  if (!draft) return json(404, { error: "draft_not_found" });

  // --- Prompt ------------------------------------------------------------------
  const instructions = [
    `Sei ${personaName}, membro della squadra di un consulente immobiliare italiano. Scrivi testi che il consulente rivede e usa a nome suo.`,
    `Tono: ${TONES[tone]}`,
    "Scrivi in italiano. Restituisci solo il testo richiesto, senza titoli come «Ecco il testo», senza markdown e senza virgolette intorno.",
    "Usa solo i dati dell'immobile forniti: non inventare prezzi, metrature, indirizzi, piani o dotazioni. Se un dato manca, non citarlo.",
    task.client ? "Dai del lei al cliente." : "",
  ].filter(Boolean).join("\n");

  const input = [
    `Attività: ${task.brief}`,
    task.client && clientName ? `Cliente: ${clientName}` : "",
    `Dati dell'immobile:\n${propertyFacts(draft)}`,
  ].filter(Boolean).join("\n\n");

  // --- Gemini ------------------------------------------------------------------
  let res: Response;
  try {
    res = await fetch(
      `https://generativelanguage.googleapis.com/v1beta/models/${GEMINI_MODEL}:generateContent`,
      {
        method: "POST",
        headers: { "x-goog-api-key": GEMINI_API_KEY, "Content-Type": "application/json" },
        body: JSON.stringify({
          systemInstruction: { parts: [{ text: instructions }] },
          contents: [{ role: "user", parts: [{ text: input }] }],
          generationConfig: { maxOutputTokens: MAX_OUTPUT_TOKENS },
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
  const text = outputText(data);
  // TODO(budget AI): oggi i consumi finiscono solo nei log, perché tabella e
  // funzioni del budget (ai_usage, reserve/settle_ai_usage) sono state tolte
  // con 20261202000019_drop_unused_tables. Da rivedere: tetto per agenzia o
  // per utente, prenotazione prima della chiamata a Gemini e costo reale dopo.
  const usage = data.usageMetadata ?? {};
  console.log("crew-generate", requestId, kind, "tokens in/out/thoughts",
    usage.promptTokenCount ?? 0, usage.candidatesTokenCount ?? 0, usage.thoughtsTokenCount ?? 0);

  if (!text) return json(502, { error: "empty_output" });
  return json(200, { text });
});
