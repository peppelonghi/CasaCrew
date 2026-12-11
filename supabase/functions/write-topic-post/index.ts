// Casa Crew — Edge Function `write-topic-post`: un post su un argomento
// (Contenuti social e Platinotto) scritto dall'AI con Google Gemini. Nessuna
// bozza: l'argomento e il tono li sceglie il consulente.
//
// POST /functions/v1/write-topic-post
//   Authorization: Bearer <JWT dell'utente>
//   {
//     "request_id": uuid,
//     "topic": "curiosita" | "consigliVendita" | "consigliAcquisto",  // DraftTopic.name
//     "brief": "tre errori da evitare quando vendi",                    // 1-500 caratteri
//     "tone": "precise" | "empathetic" | "brilliant",
//     "revise": {                                                     // facoltativo
//       "title": "...", "text": "...", "caption": "...",              // il post da rivedere
//       "change": "più breve"                                         // 1-300 caratteri
//     }
//   }
// Risposta 200: { "topic": <lo stesso ricevuto>, "title": "...", "text": "...", "caption": "..." }
// Gemini scrive solo titolo (max 90), testo (max 240) e didascalia (max 2200).
// Errori: 400 input, 401 non autenticato, 502 Gemini.

import { authorize, callGemini, cut, json, logUsage, TONES, UUID_RE } from "../_shared/ai.ts";

const TOPICS: Record<string, string> = {
  curiosita: "Curiosità sul mondo della casa e del mercato immobiliare",
  consigliVendita: "Consigli per chi vende casa",
  consigliAcquisto: "Consigli per chi compra casa",
};

const TOPIC_LIMITS = { title: 90, text: 240, caption: 2200 };
const MAX_BRIEF = 500;
const MAX_CHANGE = 300;

/** Post su un argomento: nessuna bozza, risposta in JSON. */
async function writePost(
  body: Record<string, unknown>,
  requestId: string,
  tone: string,
): Promise<Response> {
  const topic = typeof body.topic === "string" ? body.topic : "";
  const brief = typeof body.brief === "string" ? body.brief.trim() : "";
  if (!(topic in TOPICS)) return json(400, { error: "invalid_topic" });
  if (brief.length < 1 || brief.length > MAX_BRIEF) return json(400, { error: "invalid_brief" });

  // Revisione: il post precedente e cosa cambiare.
  let revise: { title: string; text: string; caption: string; change: string } | null = null;
  if (body.revise != null) {
    const r = body.revise as Record<string, unknown>;
    const field = (k: string) => (typeof r?.[k] === "string" ? (r[k] as string).trim() : "");
    revise = { title: field("title"), text: field("text"), caption: field("caption"), change: field("change") };
    if (!revise.title || !revise.caption || revise.change.length < 1 || revise.change.length > MAX_CHANGE ||
        revise.title.length > TOPIC_LIMITS.title || revise.text.length > TOPIC_LIMITS.text ||
        revise.caption.length > TOPIC_LIMITS.caption) {
      return json(400, { error: "invalid_revise" });
    }
  }

  const instructions = [
    "Prepari post social per un consulente immobiliare italiano, che li rivede e li pubblica a nome suo.",
    `Tono: ${TONES[tone]}`,
    `Argomento del post: ${TOPICS[topic]}. Resta su questo argomento.`,
    `Scrivi in italiano tre campi: title, il titolo sulla grafica (massimo ${TOPIC_LIMITS.title} caratteri, breve e chiaro); text, il testo breve sulla grafica (massimo ${TOPIC_LIMITS.text} caratteri); caption, la didascalia per Instagram/Facebook (massimo ${TOPIC_LIMITS.caption} caratteri): una prima frase che aggancia, il contenuto, un invito a scrivere al consulente, poi 3-6 hashtag pertinenti su una riga. Emoji con misura, al massimo 3.`,
    "Non inventare numeri, statistiche, leggi, prezzi o risultati. Niente markdown. Non aggiungere firma, nomi o contatti: la firma è nella grafica.",
  ].join("\n");

  const input = revise
    ? [
        `Richiesta iniziale: ${brief}`,
        `Post attuale:\nTitolo: ${revise.title}\nTesto: ${revise.text}\nDidascalia: ${revise.caption}`,
        `Riscrivi il post applicando questa modifica e lasciando il resto com'è: ${revise.change}`,
      ].join("\n\n")
    : `Richiesta: ${brief}`;

  const schema = {
    type: "OBJECT",
    properties: {
      title: { type: "STRING" },
      text: { type: "STRING" },
      caption: { type: "STRING" },
    },
    required: ["title", "text", "caption"],
    propertyOrdering: ["title", "text", "caption"],
  };

  const out = await callGemini(instructions, input, schema);
  if (out instanceof Response) return out;
  logUsage("write-topic-post", requestId, revise ? "revise" : "write", out.usage);

  let post: Record<string, unknown>;
  try {
    post = JSON.parse(out.text);
  } catch {
    console.error("topicPost json", out.text.slice(0, 200));
    return json(502, { error: "invalid_output" });
  }
  const str = (k: string) => (typeof post[k] === "string" ? (post[k] as string) : "");
  const title = cut(str("title"), TOPIC_LIMITS.title);
  const text = cut(str("text"), TOPIC_LIMITS.text);
  const caption = cut(str("caption"), TOPIC_LIMITS.caption);
  if (!title || !caption) return json(502, { error: "empty_output" });

  // L'argomento torna identico: lo ha scelto il consulente, non Gemini.
  return json(200, { topic, title, text, caption });
}

Deno.serve(async (req) => {
  const auth = await authorize(req);
  if (auth instanceof Response) return auth;
  const { body } = auth;

  const requestId = typeof body.request_id === "string" ? body.request_id.trim() : "";
  const tone = typeof body.tone === "string" ? body.tone.trim() : "";
  if (!UUID_RE.test(requestId)) return json(400, { error: "invalid_request_id" });
  if (!(tone in TONES)) return json(400, { error: "invalid_tone" });
  return await writePost(body, requestId, tone);
});
