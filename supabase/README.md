# Casa Crew — backend Supabase

Schema Postgres dell'app: bozze social, squadra e abbonamenti. La generazione AI delle attività del Team usa `write-property-text`; la chat di Platinotto non è ancora attiva. Google Calendar si legge direttamente dall'app, senza token nel database. Le bozze appartengono a un'**agenzia** (`organizations`); `crews` appartiene invece al singolo utente. L'isolamento è applicato da **RLS** nel database.

## Struttura

```
supabase/
  migrations/
    ..._core.sql                 agenzie, membri, profili, inviti, funzioni di supporto
    ..._studio.sql               file, template, immobili, bozze grafiche, bozze social
    ..._assistant.sql            impostazioni chatbot, conversazioni, messaggi, documenti, consumi AI
    ..._google.sql               Google Calendar (tabelle tolte poi da _drop_google)
    ..._storage.sql              bucket media/knowledge e permessi sui file
    ..._drop_google.sql          Google Calendar letto dall'app: via le tabelle dei token
    ..._rename_roles.sql         ruoli owner / manager / agent
    ..._reserve_duplicate.sql    budget AI: prenotazioni ripetute
    20261127000009.sql           abbonamento personale (paywall tolto poi da _drop_paywall)
    ..._social_drafts_sync.sql   deleted_at sulle bozze social (sync local-first)
    ..._social_drafts_image_path.sql  grafica della bozza nello Storage (image_path)
    ..._social_drafts_studio_columns.sql  colonne Studio su social_drafts
    ..._purge_deleted_social_drafts.sql  pulizia bozze con deleted_at > 1 giorno
    ..._enable_pg_cron_purge_drafts.sql  abilita pg_cron e schedula pulizia bozze
    ..._crews.sql                squadra per utente (`members` jsonb)
    ..._agent_signatures.sql     firma dell'agente
    ..._drop_unused_tables.sql   elimina tabelle anticipate e budget AI
    ..._drop_paywall.sql         toglie il paywall (nessun blocco su creare e modificare)
    ..._social_drafts_owner_only.sql  bozze social: ognuno vede solo le sue (admin compresi)
  functions/
    chat/                        chatbot (TODO: da rifare, usa tabelle tolte)
    import-listing/              import annuncio RE/MAX
    _shared/ai.ts                codice comune alle funzioni AI (auth, Gemini, log)
    write-property-text/         testi su un immobile scritti dall'AI (Team, didascalie)
    write-topic-post/            post su un argomento scritti dall'AI
  seed.sql                       seed storico dei template (da aggiornare)
```

Le migration iniziali creano anche immobili, template, file e tabelle del
chatbot; `20261202000019_drop_unused_tables.sql` le elimina. Nello schema
attuale restano, tra le altre, `social_drafts`, `crews`, `agent_signatures`,
`organizations`, `memberships`, `profiles`, `invitations`, `plans` e
`subscriptions`. La tabella `crews` esiste, ma l'app usa ancora una squadra
in memoria.

## Avvio

Dalla root del progetto:

```bash
supabase start         # Supabase locale (serve Docker)
supabase db reset      # applica migrazioni + seed (vedi nota sotto)
supabase migration list  # Local e Remote devono avere le stesse righe
```

Per il progetto online: `supabase link --project-ref <ref>`, poi `supabase db push`.

**Da correggere prima del reset:** `seed.sql` inserisce ancora righe in
`public.templates`, eliminata dalla migration `20261202000019_drop_unused_tables`.
Il reset con quel seed fallisce.

Prima agenzia (dalla SQL editor o da una Edge Function con service_role):

```sql
select public.create_organization('Nome Agenzia', '<uuid utente owner>');
```

**Da correggere prima dell'uso:** `create_organization` inserisce ancora in
`assistant_settings`, tabella eliminata dalla stessa migration. La funzione
fallisce finché non viene aggiornata.

## Regole principali

| Ruolo | Cosa può fare |
| --- | --- |
| **owner / manager** | Gestisce l'agenzia e invita membri; legge le bozze dell'agenzia secondo le policy RLS |
| **agent** | Crea e modifica le proprie bozze e la propria squadra |
| **backend (service_role)** | Operazioni riservate, come la creazione delle agenzie e la gestione degli abbonamenti |

- **Squadra privata:** `crews` ha una riga per utente e le policy consentono l'accesso solo al proprietario.
- **Conflitti di salvataggio:** le bozze hanno `revision`. Il client manda la revisione che ha letto; se nel frattempo è cambiata, Postgres risponde con l'errore `40001` e non sovrascrive. L'app lo usa per il sync local-first: [`docs/SYNC.md`](../docs/SYNC.md).
- **Abbonamento:** nessun blocco. Le policy `*_paywall_*` della 20261127000009 sono state tolte con la 20261211000022; `plans` e `subscriptions` restano ma non limitano niente.
- **Budget AI:** non è attivo. `ai_usage` e le funzioni di prenotazione sono state eliminate; `write-property-text` registra i token solo nei log.
- **Creazione agenzie:** solo dal backend (`create_organization`). Gli utenti entrano tramite invito (`create_invitation` / `accept_invitation`), e l'email dell'account deve coincidere con quella dell'invito.

## Dal vecchio schema (22 tabelle) a quello attuale

| Vecchio (Sites/D1) | Nuovo |
| --- | --- |
| — | `organizations`, `memberships`, `profiles`, `invitations` |
| `assets` + `gallery_images` | File nello Storage; tabella `assets` eliminata |
| `templates` | Template nell'app; tabella `templates` eliminata |
| dati immobile copiati in ogni bozza | `social_drafts`; `properties` e `property_photos` eliminate |
| `studio_drafts` + `editorial_drafts` + `assistant_editorial_drafts` | `social_drafts`; `graphic_drafts` eliminata |
| `social_drafts` | `social_drafts` |
| `assistant_settings` | Eliminata; chat da riprogettare |
| `assistant_conversations` (array JSON) | `conversations` e `messages` eliminate |
| `knowledge_documents` | Eliminata |
| `assistant_usage` (somma globale) | `ai_usage` eliminata; budget da riprogettare |
| `google_oauth_*` + `google_assistant_*` (6 tabelle) | nessuna: Google Calendar si legge dall'app |

**Tolte:** `workspaces` (i tre finti assistenti del Team), `assistant_live_sessions` (Live vocale), `assistant_chats` (vecchio formato), `assistant_preferences`, `lab_settings` (Guide e Lab).

**Aggiunte:** `crews` (squadra privata), `agent_signatures` (firma) e tabelle
per piani e abbonamenti.

## Da fare

- Riprogettare la chat di Platinotto e l'eventuale indicizzazione dei documenti.
- Definire un nuovo budget AI prima dell'apertura ai consulenti.
- Aggiornare `seed.sql` e `create_organization` dopo la rimozione delle tabelle.
- Script di import dei dati dal backup v19, se serve davvero.

## Edge Function `write-property-text`

Scrive con l'AI (**Google Gemini**) un testo della squadra, quando il
consulente sceglie "AI". Riceve id della bozza, tipo di attività, tono,
persona ed eventuale nome del cliente; i dati dell'immobile li legge da
`social_drafts` con la RLS dell'utente. Se risponde con un errore, l'app usa
il testo da modello.

Non c'è un budget AI: tabella e funzioni (`ai_usage`, `reserve_ai_usage`) sono
state tolte da `20261202000019_drop_unused_tables`. I token usati finiscono
solo nei log della funzione. **TODO**: rivedere il budget AI (tetto, prenotazione,
costo reale) prima di aprire l'AI ai consulenti.

Secrets (per progetto, staging e prod separati):

| Secret | Obbligatorio | Cosa |
| --- | --- | --- |
| `GEMINI_API_KEY` | sì | Chiave della Gemini API (Google AI Studio) |
| `GEMINI_MODEL` | sì | Modello, es. `gemini-3.5-flash-lite` |

```bash
supabase secrets set --project-ref <ref> GEMINI_API_KEY=... GEMINI_MODEL=gemini-3.5-flash-lite
supabase functions deploy write-property-text --project-ref <ref>
```

La vecchia Edge Function `chat` usa OpenAI, ma non funziona con lo
schema attuale: `conversations`, `messages`, `assistant_settings` e le funzioni
del budget sono state eliminate. La generazione AI del Team usa invece
`write-property-text` con Gemini.
