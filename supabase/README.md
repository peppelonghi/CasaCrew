# Casa Crew — backend Supabase

Schema Postgres dell'app: Studio grafiche, bozze social, chatbot e abbonamenti. Google Calendar si legge direttamente dall'app, senza token nel database. Ogni dato appartiene a un'**agenzia** (`organizations`) e l'isolamento è applicato da **RLS** nel database, non dall'app.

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
    20261127000009.sql           abbonamento personale (paywall su creare e modificare)
    ..._social_drafts_sync.sql   deleted_at sulle bozze social (sync local-first)
    ..._social_drafts_image_path.sql  grafica della bozza nello Storage (image_path)
    ..._social_drafts_studio_columns.sql  colonne Studio su social_drafts
    ..._purge_deleted_social_drafts.sql  pulizia bozze con deleted_at > 1 giorno
    ..._enable_pg_cron_purge_drafts.sql  abilita pg_cron e schedula pulizia bozze
  functions/
    chat/                        chatbot (TODO: da rifare, usa tabelle tolte)
    import-listing/              import annuncio RE/MAX
    crew-generate/               testi della squadra scritti dall'AI (Team)
  seed.sql                       3 template globali neutri
```

## Avvio

Dalla root del progetto:

```bash
supabase start         # Supabase locale (serve Docker)
supabase db reset      # applica migrazioni + seed
supabase migration list  # Local e Remote devono avere le stesse righe
```

Per il progetto online: `supabase link --project-ref <ref>`, poi `supabase db push`.

Prima agenzia (dalla SQL editor o da una Edge Function con service_role):

```sql
select public.create_organization('Nome Agenzia', '<uuid utente owner>');
```

## Regole principali

| Ruolo | Cosa può fare |
| --- | --- |
| **owner / manager** | Gestisce l'agenzia, i template, i file condivisi, i documenti e le istruzioni del chatbot. Invita membri. Legge immobili e bozze di tutti |
| **agent** | Crea e modifica solo i suoi immobili, bozze e file personali. Usa template e file condivisi |
| **backend (service_role)** | Chiamate OpenAI, consumi AI, risposte del chatbot, abbonamenti (webhook Stripe) |

- **Chat private:** le conversazioni le vede solo chi le ha scritte, nemmeno il manager.
- **Conflitti di salvataggio:** immobili e bozze hanno `revision`. Il client manda la revisione che ha letto; se nel frattempo è cambiata, Postgres risponde con l'errore `40001` e non sovrascrive. L'app lo usa per il sync local-first: [`docs/SYNC.md`](../docs/SYNC.md).
- **Abbonamento:** creare o modificare contenuti richiede abbonamento personale attivo e agenzia attiva (policy `*_paywall_*`); leggere i propri dati resta sempre possibile.
- **Budget AI** (**TODO**: tolto da `20261202000019_drop_unused_tables`, da rivedere; la descrizione qui sotto è dello schema iniziale): `reserve_ai_usage` prenota il costo prima della chiamata e `settle_ai_usage` registra il costo reale. Il tetto è per agenzia e per mese (fuso Europe/Rome), con una quota personale opzionale. Le richieste parallele sono serializzate, quindi il budget non si sfora.
- **Riferimenti tra agenzie:** le chiavi esterne composte `(organization_id, id)` impediscono a una bozza di puntare a un immobile o a un file di un'altra agenzia.
- **Creazione agenzie:** solo dal backend (`create_organization`). Gli utenti entrano tramite invito (`create_invitation` / `accept_invitation`), e l'email dell'account deve coincidere con quella dell'invito.

## Dal vecchio schema (22 tabelle) al nuovo

| Vecchio (Sites/D1) | Nuovo |
| --- | --- |
| — | `organizations`, `memberships`, `profiles`, `invitations` |
| `assets` + `gallery_images` | `assets` (campi galleria inclusi) |
| `templates` | `templates` (globali + per agenzia) |
| dati immobile copiati in ogni bozza | `properties` + `property_photos` |
| `studio_drafts` + `editorial_drafts` + `assistant_editorial_drafts` | `graphic_drafts` (`kind` = listing / editorial) |
| `social_drafts` | `social_drafts` |
| `assistant_settings` | `assistant_settings` (una riga per agenzia) |
| `assistant_conversations` (array JSON) | `conversations` + `messages` |
| `knowledge_documents` | `knowledge_documents` |
| `assistant_usage` (somma globale) | `ai_usage` (per agenzia, utente, mese) |
| `google_oauth_*` + `google_assistant_*` (6 tabelle) | nessuna: Google Calendar si legge dall'app |

**Tolte:** `workspaces` (i tre finti assistenti del Team), `assistant_live_sessions` (Live vocale), `assistant_chats` (vecchio formato), `assistant_preferences`, `lab_settings` (Guide e Lab).

## Da fare

- Edge Function `index-document` (documenti per il chatbot).
- Cron per `release_stale_ai_reservations`.
- Script di import dei dati dal backup v19, se serve davvero.

## Edge Function `crew-generate`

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
supabase functions deploy crew-generate --project-ref <ref>
```

Il chatbot (`chat`) usa ancora OpenAI.
