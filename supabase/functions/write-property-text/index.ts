// Casa Crew — Edge Function `write-property-text`: un testo su un immobile
// (annuncio, didascalia, copione reel, risposte ai clienti…) scritto dall'AI
// con Google Gemini, partendo dalla bozza dell'immobile. La usano il Team e
// la didascalia della grafica (Platinotto, dettaglio bozza).
//
// POST /functions/v1/write-property-text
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
//
// Errori: 400 input, 401 non autenticato, 404 bozza non trovata (o non ancora
// sincronizzata), 502 Gemini.
// L'app, se riceve un errore, usa il testo da modello.
//
// I dati dell'immobile non arrivano dal client: si leggono dalla bozza con la
// RLS dell'utente, quindi solo le sue bozze (o quelle che il suo ruolo può
// leggere).

import { authorize, callGemini, json, logUsage, TONES, UUID_RE } from "../_shared/ai.ts";

// --- Attività -----------------------------------------------------------------
// Le chiavi sono i nomi di CrewTaskKind in Dart.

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

Deno.serve(async (req) => {
  const auth = await authorize(req);
  if (auth instanceof Response) return auth;
  const { userClient, body } = auth;

  // --- Input -------------------------------------------------------------------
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
  const out = await callGemini(instructions, input);
  if (out instanceof Response) return out;
  const text = out.text;
  logUsage("write-property-text", requestId, kind, out.usage);

  if (!text) return json(502, { error: "empty_output" });
  return json(200, { text });
});
