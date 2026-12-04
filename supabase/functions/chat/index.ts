// Casa Crew — Edge Function `chat` (Platinotto).
//
// TODO: non funziona con lo schema attuale. Usa assistant_settings,
// conversations, messages e il budget AI (reserve/settle/release_ai_usage), che
// 20261202000019_drop_unused_tables ha tolto. Da rifare insieme a Platinotto e
// al nuovo budget AI.
//
// POST /functions/v1/chat
//   Authorization: Bearer <JWT dell'utente>
//   { "conversation_id": uuid, "message": string, "request_id": uuid }
//
// Risposta: stream SSE
//   data: {"type":"delta","text":"..."}
//   data: {"type":"done","message_id":123,"sources":[...]}
//   data: {"type":"error","code":"budget_exceeded" | ...}

import { createClient } from "jsr:@supabase/supabase-js@2";

const MAX_MESSAGE_CHARS = 4000;
const HISTORY_MESSAGES = 12;
const MAX_OUTPUT_TOKENS = 1500;
const STALE_RESPONDING_MS = 3 * 60 * 1000;

// Stima prenotata prima della chiamata (micro-USD: 1_000_000 = 1 $).
const ESTIMATE_CHAT = 20_000;
const ESTIMATE_WEB_SEARCH = 20_000;

// Prezzi per calcolare il costo reale. Impostali coi secrets in base al modello.
const PRICE_IN = Number(Deno.env.get("OPENAI_PRICE_IN_MICRO_PER_MTOK") ?? "2500000");
const PRICE_OUT = Number(Deno.env.get("OPENAI_PRICE_OUT_MICRO_PER_MTOK") ?? "10000000");
const PRICE_WEB_SEARCH_CALL = Number(Deno.env.get("OPENAI_PRICE_WEB_SEARCH_MICRO") ?? "10000");
const PRICE_FILE_SEARCH_CALL = Number(Deno.env.get("OPENAI_PRICE_FILE_SEARCH_MICRO") ?? "2500");

const SUPABASE_URL = Deno.env.get("SUPABASE_URL")!;
const ANON_KEY = Deno.env.get("SUPABASE_ANON_KEY")!;
const SERVICE_KEY = Deno.env.get("SUPABASE_SERVICE_ROLE_KEY")!;
const OPENAI_API_KEY = Deno.env.get("OPENAI_API_KEY");

const corsHeaders = {
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Headers": "authorization, content-type, apikey, x-client-info",
  "Access-Control-Allow-Methods": "POST, OPTIONS",
};

const UUID_RE = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;

type Source = { title: string; url?: string };

function json(status: number, body: unknown) {
  return new Response(JSON.stringify(body), {
    status,
    headers: { ...corsHeaders, "Content-Type": "application/json" },
  });
}

Deno.serve(async (req) => {
  if (req.method === "OPTIONS") return new Response(null, { headers: corsHeaders });
  if (req.method !== "POST") return json(405, { error: "method_not_allowed" });
  if (!OPENAI_API_KEY) return json(500, { error: "server_not_configured" });

  // --- Autenticazione --------------------------------------------------------
  const authHeader = req.headers.get("Authorization") ?? "";
  const token = authHeader.replace(/^Bearer\s+/i, "");
  if (!token) return json(401, { error: "unauthorized" });

  const userClient = createClient(SUPABASE_URL, ANON_KEY, {
    global: { headers: { Authorization: `Bearer ${token}` } },
    auth: { persistSession: false },
  });
  const admin = createClient(SUPABASE_URL, SERVICE_KEY, { auth: { persistSession: false } });

  const { data: userData, error: userError } = await userClient.auth.getUser(token);
  if (userError || !userData.user) {
    console.error("getUser", userError?.message, "anon:", !!ANON_KEY, "tokenLen:", token.length);
    return json(401, { error: "unauthorized", detail: userError?.message ?? "no user" });
  }
  const userId = userData.user.id;

  // --- Input -----------------------------------------------------------------
  let body: { conversation_id?: string; message?: string; request_id?: string };
  try {
    body = await req.json();
  } catch {
    return json(400, { error: "invalid_json" });
  }
  const message = (body.message ?? "").trim();
  if (!body.conversation_id || !UUID_RE.test(body.conversation_id)) return json(400, { error: "invalid_conversation_id" });
  if (!body.request_id || !UUID_RE.test(body.request_id)) return json(400, { error: "invalid_request_id" });
  if (message.length < 1 || message.length > MAX_MESSAGE_CHARS) return json(400, { error: "invalid_message" });

  // --- Conversazione (la RLS garantisce che sia dell'utente) ------------------
  const { data: conv } = await userClient
    .from("conversations")
    .select("id, organization_id, title, status, updated_at")
    .eq("id", body.conversation_id)
    .maybeSingle();
  if (!conv) return json(404, { error: "conversation_not_found" });

  if (conv.status === "responding" && Date.now() - new Date(conv.updated_at).getTime() < STALE_RESPONDING_MS) {
    return json(409, { error: "already_responding" });
  }

  const orgId: string = conv.organization_id;

  const { data: settings } = await admin
    .from("assistant_settings")
    .select("assistant_name, instructions, web_search_enabled, documents_enabled, model, openai_vector_store_id")
    .eq("organization_id", orgId)
    .maybeSingle();
  if (!settings) return json(409, { error: "assistant_not_configured" });

  const useWeb = settings.web_search_enabled;
  const useDocs = settings.documents_enabled && !!settings.openai_vector_store_id;

  // --- Budget: prenota prima di chiamare OpenAI -------------------------------
  const estimate = ESTIMATE_CHAT + (useWeb ? ESTIMATE_WEB_SEARCH : 0);
  const { data: usageId, error: reserveError } = await admin.rpc("reserve_ai_usage", {
    p_org: orgId,
    p_user: userId,
    p_kind: "chat",
    p_estimate: estimate,
    p_request: body.request_id,
  });
  if (reserveError) {
    const msg = reserveError.message ?? "";
    if (msg.includes("organization_budget_exceeded")) return json(402, { error: "budget_exceeded" });
    if (msg.includes("user_quota_exceeded")) return json(402, { error: "user_quota_exceeded" });
    if (msg.includes("not_a_member")) return json(403, { error: "forbidden" });
    if (msg.includes("duplicate_request")) return json(409, { error: "duplicate_request" });
    console.error("reserve_ai_usage", msg);
    return json(500, { error: "usage_error" });
  }

  const release = () => admin.rpc("release_ai_usage", { p_id: usageId });

  // --- Salva il messaggio dell'utente (con la RLS dell'utente) ----------------
  const { error: insertError } = await userClient
    .from("messages")
    .insert({ conversation_id: conv.id, role: "user", content: message });
  if (insertError) {
    await release();
    return json(400, { error: "message_not_saved" });
  }

  await admin.from("conversations").update({ status: "responding" }).eq("id", conv.id);

  const { data: history } = await userClient
    .from("messages")
    .select("role, content")
    .eq("conversation_id", conv.id)
    .order("id", { ascending: false })
    .limit(HISTORY_MESSAGES);
  const input = (history ?? []).reverse().map((m) => ({ role: m.role, content: m.content }));

  // --- Chiamata a OpenAI (Responses API, streaming) ---------------------------
  const tools: unknown[] = [];
  if (useWeb) tools.push({ type: "web_search" });
  if (useDocs) tools.push({ type: "file_search", vector_store_ids: [settings.openai_vector_store_id] });

  const instructions = [
    `Sei ${settings.assistant_name}, l'assistente di un'agenzia immobiliare. Rispondi in italiano, in modo chiaro e concreto.`,
    "Non inventare dati su immobili, prezzi o normative: se non li trovi, dillo.",
    settings.instructions,
  ].filter(Boolean).join("\n\n");

  let openaiRes: Response;
  try {
    openaiRes = await fetch("https://api.openai.com/v1/responses", {
      method: "POST",
      headers: { Authorization: `Bearer ${OPENAI_API_KEY}`, "Content-Type": "application/json" },
      body: JSON.stringify({
        model: settings.model,
        instructions,
        input,
        tools,
        stream: true,
        store: false,
        max_output_tokens: MAX_OUTPUT_TOKENS,
      }),
    });
  } catch (e) {
    console.error("openai fetch", e);
    await release();
    await admin.from("conversations").update({ status: "interrupted" }).eq("id", conv.id);
    return json(502, { error: "provider_unreachable" });
  }

  if (!openaiRes.ok || !openaiRes.body) {
    const errText = await openaiRes.text().catch(() => "");
    console.error("openai status", openaiRes.status, errText);
    await release();
    await admin.from("conversations").update({ status: "interrupted" }).eq("id", conv.id);
    return json(502, { error: "provider_error", detail: openaiRes.status + " " + errText.slice(0, 300) });
  }

  // --- Stream verso il client + salvataggio finale ----------------------------
  const encoder = new TextEncoder();
  const decoder = new TextDecoder();
  const upstream = openaiRes.body.getReader();

  const stream = new ReadableStream({
    async start(controller) {
      let clientOpen = true;
      const send = (obj: unknown) => {
        if (!clientOpen) return;
        try {
          controller.enqueue(encoder.encode(`data: ${JSON.stringify(obj)}\n\n`));
        } catch {
          clientOpen = false; // il client si è disconnesso: continuiamo comunque a salvare
        }
      };

      let text = "";
      const sources = new Map<string, Source>();
      let inputTokens = 0;
      let outputTokens = 0;
      let webCalls = 0;
      let fileCalls = 0;
      let failed = false;
      let errorDetail = "";
      let buffer = "";

      const handle = (event: Record<string, unknown>) => {
        switch (event.type) {
          case "response.output_text.delta": {
            const delta = String(event.delta ?? "");
            text += delta;
            send({ type: "delta", text: delta });
            break;
          }
          case "response.output_text.annotation.added": {
            const a = event.annotation as Record<string, unknown> | undefined;
            if (a?.type === "url_citation" && typeof a.url === "string") {
              sources.set(a.url, { title: String(a.title ?? a.url), url: a.url });
            } else if (a?.type === "file_citation" && a.filename) {
              sources.set(String(a.filename), { title: String(a.filename) });
            }
            break;
          }
          case "response.completed": {
            const r = event.response as Record<string, unknown>;
            const usage = r?.usage as { input_tokens?: number; output_tokens?: number } | undefined;
            inputTokens = usage?.input_tokens ?? 0;
            outputTokens = usage?.output_tokens ?? 0;
            for (const item of (r?.output as Array<{ type: string }> | undefined) ?? []) {
              if (item.type === "web_search_call") webCalls++;
              if (item.type === "file_search_call") fileCalls++;
            }
            break;
          }
          case "response.failed":
          case "response.incomplete":
          case "error":
            failed = true;
            errorDetail = JSON.stringify(event).slice(0, 400);
            console.error("openai event", errorDetail);
            break;
        }
      };

      try {
        while (true) {
          const { done, value } = await upstream.read();
          if (done) break;
          buffer += decoder.decode(value, { stream: true });
          let idx: number;
          while ((idx = buffer.indexOf("\n\n")) !== -1) {
            const block = buffer.slice(0, idx);
            buffer = buffer.slice(idx + 2);
            const dataLine = block.split("\n").find((l) => l.startsWith("data: "));
            if (!dataLine) continue;
            try {
              handle(JSON.parse(dataLine.slice(6)));
            } catch { /* riga non JSON: ignorata */ }
          }
        }
      } catch (e) {
        console.error("stream", e);
        failed = true;
      }

      const cost = Math.ceil(
        (inputTokens * PRICE_IN) / 1e6 +
          (outputTokens * PRICE_OUT) / 1e6 +
          webCalls * PRICE_WEB_SEARCH_CALL +
          fileCalls * PRICE_FILE_SEARCH_CALL,
      );

      if (failed || text.trim().length === 0) {
        if (cost > 0) await admin.rpc("settle_ai_usage", { p_id: usageId, p_actual: cost });
        else await release();
        await admin.from("conversations").update({ status: "interrupted" }).eq("id", conv.id);
        send({ type: "error", code: "provider_error", detail: errorDetail || "empty_response" });
      } else {
        const { data: saved } = await admin
          .from("messages")
          .insert({ conversation_id: conv.id, role: "assistant", content: text, sources: [...sources.values()] })
          .select("id")
          .single();
        await admin.rpc("settle_ai_usage", { p_id: usageId, p_actual: cost });

        const patch: Record<string, unknown> = {
          status: "ready",
          preview: text.replace(/\s+/g, " ").slice(0, 240),
        };
        if (conv.title === "Nuova conversazione") patch.title = message.replace(/\s+/g, " ").slice(0, 60);
        await admin.from("conversations").update(patch).eq("id", conv.id);

        send({ type: "done", message_id: saved?.id ?? null, sources: [...sources.values()] });
      }

      try {
        controller.close();
      } catch { /* già chiuso */ }
    },
    cancel() {
      // Il client ha chiuso: start() continua a leggere da OpenAI e salva comunque.
    },
  });

  return new Response(stream, {
    headers: {
      ...corsHeaders,
      "Content-Type": "text/event-stream; charset=utf-8",
      "Cache-Control": "no-cache",
      "X-Accel-Buffering": "no",
    },
  });
});
