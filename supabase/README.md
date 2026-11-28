# Casa Crew — backend Supabase

Schema Postgres per la parte necessaria dell'app: Studio grafiche, bozze social, Agenda (Google Calendar in lettura) e chatbot. Ogni dato appartiene a un'**agenzia** (`organizations`) e l'isolamento è applicato da **RLS** nel database, non dall'app.

## Struttura

```
supabase/
  migrations/
    ..._core.sql        agenzie, membri, profili, inviti, funzioni di supporto
    ..._studio.sql      file, template, immobili, bozze grafiche, bozze social
    ..._assistant.sql   impostazioni chatbot, conversazioni, messaggi, documenti, consumi AI
    ..._google.sql      collegamento Google Calendar (token solo lato backend)
    ..._storage.sql     bucket media/knowledge e permessi sui file
  seed.sql              3 template globali neutri
db-tests/               test di isolamento su Postgres locale (non vanno su Supabase)
```

## Avvio

```bash
cd casa-crew-backend
supabase init          # crea config.toml, lascia intatte migrations/ e seed.sql
supabase start         # Supabase locale (serve Docker)
supabase db reset      # applica migrazioni + seed
```

Per il progetto online: `supabase link --project-ref <ref>`, poi `supabase db push`.

Prima agenzia (dalla SQL editor o da una Edge Function con service_role):

```sql
select public.create_organization('Nome Agenzia', '<uuid utente owner>');
```

## Regole principali

| Ruolo | Cosa può fare |
| --- | --- |
| **owner / admin** | Gestisce l'agenzia, i template, i file condivisi, i documenti e le istruzioni del chatbot. Invita membri. Legge immobili e bozze di tutti |
| **member** | Crea e modifica solo i suoi immobili, bozze e file personali. Usa template e file condivisi |
| **backend (service_role)** | Chiamate OpenAI, consumi AI, token Google, risposte del chatbot |

- **Chat private:** le conversazioni le vede solo chi le ha scritte, nemmeno l'admin.
- **Conflitti di salvataggio:** immobili e bozze hanno `revision`. Il client manda la revisione che ha letto; se nel frattempo è cambiata, Postgres risponde con l'errore `40001` e non sovrascrive.
- **Budget AI:** `reserve_ai_usage` prenota il costo prima della chiamata e `settle_ai_usage` registra il costo reale. Il tetto è per agenzia e per mese (fuso Europe/Rome), con una quota personale opzionale. Le richieste parallele sono serializzate, quindi il budget non si sfora.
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
| `google_oauth_*` + `google_assistant_*` (6 tabelle) | `google_connections` + `oauth_states` |

**Tolte:** `workspaces` (i tre finti assistenti del Team), `assistant_live_sessions` (Live vocale), `assistant_chats` (vecchio formato), `assistant_preferences`, `lab_settings` (Guide e Lab). Le credenziali del client Google passano dal database ai secrets delle Edge Functions.

## Test

```bash
db-tests/run.sh   # serve un Postgres 15+ locale (variabili PGHOST, PGPORT, PGUSER)
```

Simula `auth` e `storage` di Supabase e verifica, con due agenzie e quattro utenti, 37 controlli: isolamento tra agenzie, permessi admin/membro, chat private, conflitti di revisione, budget AI, inviti, storage, token Google.

## Da fare dopo

- Edge Functions: `chat` (OpenAI + ricerca web + documenti), `google-oauth` (collegamento e cifratura token), `google-calendar` (lettura giorno e orari liberi), `import-listing` (parser RE/MAX), `index-document`.
- Cron per `release_stale_ai_reservations` e per pulire gli `oauth_states` scaduti.
- Script di import dei dati dal backup v19, se serve davvero.
