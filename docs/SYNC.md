# Local-first e sync

L'app lavora **sempre sul database del dispositivo** (Drift). Supabase sta
dietro: le modifiche partono appena c'è rete, quelle fatte altrove arrivano
con `refresh()`. Senza rete l'app funziona lo stesso e **nessuna modifica
dell'utente va persa**.

Il motore è uno solo e vale per tutte le tabelle sincronizzate.
In fondo: [come aggiungere una tabella](#aggiungere-una-tabella-sincronizzata).

## I pezzi

```mermaid
flowchart LR
    UI["Schermata / ViewModel"] -->|"create, update, delete, refresh"| R["Repository<br/>(es. DraftRepositoryImpl)"]
    R --> S["LocalFirstSync<br/>il motore"]
    S -->|"legge e scrive sempre"| L[("Drift<br/>sul dispositivo")]
    S -->|"invia e scarica quando c'è rete"| N[("Supabase")]
    L -->|"watchAll(): elenco aggiornato"| UI
```

La UI legge **solo** da Drift. Non aspetta mai il server per mostrare i dati.

## Salvare

```mermaid
sequenceDiagram
    participant UI
    participant S as LocalFirstSync
    participant L as Drift
    participant N as Supabase
    UI->>S: save(bozza)
    S->>L: salva come "in attesa" (pending)
    L-->>UI: l'elenco si aggiorna subito
    alt c'è rete
        S->>N: invia la riga
        N-->>S: salvata, nuova versione
        S->>L: segna "allineata"
    else niente rete
        Note over S,L: resta "in attesa":<br/>partirà al prossimo refresh()
    end
```

Senza rete `save()` **non fallisce**: la bozza è già salvata sul dispositivo.

## Aggiornare (`refresh`)

```mermaid
flowchart TD
    A["refresh()"] --> B["Invia le righe in attesa,<br/>una per una"]
    B --> C["Scarica tutte le righe dal server"]
    C --> D{"Per ogni riga scaricata:<br/>in locale è in attesa<br/>o ha un problema?"}
    D -->|sì| E["Non toccarla:<br/>c'è una modifica dell'utente"]
    D -->|no| F["Aggiorna la copia locale"]
    C --> G{"Il server ha risposto<br/>con zero righe?"}
    G -->|sì| H["Non cancellare niente<br/>(più probabile un accesso negato)"]
    G -->|no| I["Togli in locale le righe<br/>che sul server non ci sono più"]
```

Si chiama all'apertura di una schermata, al pull-to-refresh e quando torna la
rete.

## Se qualcuno ha modificato la stessa riga

Ogni riga ha una **versione** (su Supabase è `revision`). L'app manda la
versione che conosce: se nel frattempo è cambiata, il server risponde
"conflitto" (`40001`). A quel punto il motore confronta **campo per campo**
tre copie: com'era (la base), la mia e quella del server.

```mermaid
flowchart TD
    A["Il server risponde: conflitto"] --> B["Scarica la versione del server"]
    B --> C{"Per ogni campo"}
    C -->|"uguale nelle due versioni"| D["ok"]
    C -->|"cambiato solo da me"| E["tengo il mio"]
    C -->|"cambiato solo dall'altro"| F["tengo il suo"]
    C -->|"cambiato da entrambi,<br/>valori diversi"| G["vero conflitto"]
    D --> H{"Ci sono veri conflitti?"}
    E --> H
    F --> H
    G --> H
    H -->|no| I["Unisce e reinvia<br/>(massimo 3 tentativi)"]
    H -->|sì| J["Segna la riga 'Conflitto'<br/>tiene la mia versione<br/>e salva quella del server accanto"]
```

Esempio: io cambio la didascalia, un collega cambia i canali → si uniscono da
soli. Tutti e due cambiamo la didascalia → decide l'utente.

## Gli stati di una riga

```mermaid
stateDiagram-v2
    [*] --> InAttesa: save / update / delete
    InAttesa --> Allineata: il server la accetta
    InAttesa --> InAttesa: niente rete
    InAttesa --> Conflitto: stesso campo cambiato altrove
    InAttesa --> Rifiutata: il server dice di no<br/>(vincolo, abbonamento)
    Conflitto --> InAttesa: l'utente la modifica
    Rifiutata --> InAttesa: l'utente la modifica
    Allineata --> InAttesa: nuova modifica
```

| Stato (`DraftSyncState`) | Cosa vede l'utente |
| --- | --- |
| `synced` | Niente: è tutto a posto |
| `pending` | "In attesa di invio" |
| `conflict` | "Modificata anche altrove": scegliere quale tenere |
| `rejected` | Il motivo (es. "serve un abbonamento attivo"): correggere |

Una riga in conflitto o rifiutata **non si perde e non si reinvia da sola**:
basta modificarla per farla ripartire.

## Cancellare

Una riga non si elimina: si segna `deleted_at` e parte come una modifica
qualsiasi. Così una cancellazione fatta senza rete arriva al server e agli
altri dispositivi. Le righe cancellate restano in tabella ma non si mostrano.

## Quando parte il sync

Nessuna schermata deve ricordarsi di farlo: ci pensa `SyncScheduler`
(`casacrew_data`), avviato una volta in `main.dart` con
`SyncRepository.start()`.

```mermaid
flowchart LR
    A["Accesso verificato<br/>(login o controllo invito all'avvio)"] --> S["SyncScheduler"]
    B["L'app torna<br/>in primo piano"] --> S
    C["Torna la rete"] --> S
    D["Pull-to-refresh<br/>(syncNow)"] --> S
    S -->|"un sync alla volta"| R["refresh() di ogni tabella<br/>(oggi: bozze)"]
```

Oltre a questi momenti, ogni `save` prova a inviare subito. Se arrivano più
occasioni insieme parte **un solo** sync: le altre si agganciano a quello in
corso. Ad app chiusa non parte niente: le modifiche aspettano la prossima
apertura.

## Più utenti sullo stesso dispositivo

Ogni utente ha **il suo database** sul dispositivo (`casacrew_<userId>`,
classe `UserDatabase`). L'utente è il `userId` della sessione Supabase, ma il
database si apre solo quando **l'accesso è verificato**: dopo un `signIn`
riuscito (che controlla già l'invito) o dopo `checkAccess()` positivo nella
Splash. `SessionRepository.watchVerifiedSession()` lo segnala a
`SyncScheduler`; al logout, o se la sessione Supabase finisce, torna `null`
e il database si chiude. Chi non ha un'agenzia non apre mai un database.

```mermaid
sequenceDiagram
    participant M as Mario
    participant S as SyncScheduler
    participant DB as UserDatabase
    participant L as Luca
    M->>S: login
    S->>DB: apri casacrew_mario
    Note over DB: Mario crea 2 bozze senza rete:<br/>restano in attesa nel suo file
    M->>S: logout
    S->>DB: chiudi casacrew_mario
    L->>S: login
    S->>DB: apri casacrew_luca
    Note over DB: Luca vede solo le sue bozze.<br/>Quelle di Mario restano nel file di Mario
    M->>S: Mario rientra
    S->>DB: apri casacrew_mario e sincronizza
    Note over DB: le 2 bozze partono a nome di Mario
```

Due protezioni in più:

- **Prima di inviare** si controlla che l'utente collegato a Supabase sia
  quello del database aperto (`AccountChangedException`): durante un cambio
  di utente non parte niente, così le modifiche di uno non finiscono a nome
  dell'altro.
- **Prima del logout** la schermata chiama `syncNow()` e poi
  `pendingCount()`: se ci sono ancora modifiche non inviate avvisa l'utente
  ("Hai 2 bozze non ancora inviate: partono quando rientri").

## Esempio: le bozze social

Una bozza ha anche una grafica, che va nello Storage prima della riga.

```mermaid
sequenceDiagram
    participant UI
    participant R as DraftRepository
    participant L as Drift
    participant ST as Storage media
    participant N as social_drafts
    UI->>R: create(grafica, didascalia, …)
    R->>ST: carica la grafica<br/>social_drafts/<id bozza>.jpg
    alt caricata
        ST-->>R: percorso del file
    else niente rete
        Note over R: senza percorso per ora
    end
    R->>L: salva la bozza (con la grafica in locale)
    R->>N: invia la bozza (se c'è rete)
    Note over R,N: Al prossimo refresh(): prima le grafiche<br/>rimaste indietro, poi le bozze in attesa
```

La grafica resta anche nel database del dispositivo, così l'elenco delle bozze
la mostra senza rete.

### Dove sono i file delle bozze

Le tabelle di Casa Crew usano `revision` come versione (trigger
`app.bump_revision`, `40001` = conflitto): per queste c'è
`SupabaseRevisionSyncRemoteDataSource` (insert per le righe nuove, RLS/paywall
= rifiuto `write_not_allowed`).

| Strato | File |
| --- | --- |
| Supabase | `20261130000010_social_drafts_sync.sql` (`deleted_at`), `20261130000011_social_drafts_image_path.sql` (`image_path`) |
| domain | `models/draft.dart`, `repositories/draft_repository.dart` |
| local | `entity/draft_entity.dart` (tabella + entità), `datasource/draft_dao.dart`, `AppDatabase` v2 |
| network | `draft/dto/response/draft_dto.dart` |
| data | `datasource/draft/*`, `mappers/draft_mapper.dart`, `repositories/draft_repository_impl.dart` |

La grafica: bytes in Drift (restano sul dispositivo) e un file nello Storage
`media/<org>/personal/<user>/social_drafts/<id bozza>_<tag>.jpg`, il cui
percorso va in `social_drafts.image_path`.

- **Formato e CPU**: le bozze vengono salvate sempre in **JPEG compresso**
  (`quality: 80`), convertito in background tramite `compute(...)` su mobile/desktop
  (`GraphicExporter.exportJpg`), mentre **Scarica** in Studio/Contenuti social
  mantiene il formato scelto dall'utente (PNG o JPG ad alta qualità).
- **Zero upload/download superflui**: `<tag>` è un hash deterministico dei byte
  dell'immagine (FNV-1a 32-bit + lunghezza).
  - In `update()`, se i byte dell'immagine non sono cambiati (`listEquals`),
    l'upload viene saltato (es. modifica alla sola didascalia/canali); se invece
    cambia `imagePath` (nuova grafica o vecchia `.png` sostituita da `.jpg`),
    il vecchio file sullo Storage viene eliminato.
  - In `refresh()`, l'immagine viene riscaricata dallo Storage solo se manca in
    locale o se `imagePath` è cambiato sul server (modifiche al solo testo o
    canali non riscaricano il JPEG).
- Senza rete l'upload riprova al prossimo `refresh()`. Le bozze arrivate da un
  altro dispositivo scaricano la grafica al primo `refresh()`.

## Dove sta il codice

| Package | Cartella | Cosa contiene |
| --- | --- | --- |
| `casacrew_local` | `lib/src/sync/`, `lib/src/database/` | `SyncMeta`, `SyncableEntity`, `SyncLocalDataSource`, `InMemorySyncLocalDataSource`, `AuthoredLocalDataSource`, `UserScopedLocalDataSource`, `SyncTableColumns` (Drift), `UserDatabase` |
| `casacrew_domain` | `repositories/sync_repository.dart` | `SyncRepository`: `start`, `syncNow`, `pendingCount` |
| `casacrew_network` | `lib/src/sync/` | `RemoteRow`, `SaveResult`, `SyncRemoteDataSource`, `SupabaseSyncRemoteDataSource`, `rejectionReason` |
| `casacrew_data` | `lib/src/sync/` | `LocalFirstSync`, `SyncField`, `threeWayMerge`, `SyncMapper`, `SyncIssuesException`, `syncError`, `SyncScheduler` |

## Aggiungere una tabella sincronizzata

Esempio completo da copiare: le bozze social (file nella tabella sopra).

1. **Supabase**: le tabelle di Casa Crew hanno già `id uuid`, `revision` col
   trigger `app.bump_revision()` e RLS. Aggiungi `deleted_at timestamptz` e
   `grant update (deleted_at)` (come `20261130000010_social_drafts_sync.sql`).
2. **Drift** (`casacrew_local`): tabella `with SyncTableColumns`, entità
   `with SyncableEntity<E>` e un DAO che implementa `SyncLocalDataSource`
   (stesso comportamento di `InMemorySyncLocalDataSource`). Aggiungi la
   tabella ad `AppDatabase`, alza `schemaVersion` e crea la tabella in
   `onUpgrade`. La sorgente per il repository è
   `UserScopedLocalDataSource(userDatabase, (db) => db.tuoDao)`.
3. **Supabase lato app** (`casacrew_network` / `casacrew_data`): DTO che
   implementa `RemoteRow` (`updatedAt` = `revision` come testo) e una
   `SupabaseRevisionSyncRemoteDataSource` con `table`, `fromJson`, `toWrite`
   e `insertExtras` (`organization_id`).
4. **Mapper** (`SyncMapper`): conversioni, `label` per i messaggi e i campi
   del confronto a tre (`SyncField`).
5. **Repository**: `LocalFirstSync(local, remote, mapper)`; gli errori verso il
   dominio passano da `syncError()`. `AuthoredLocalDataSource` firma le
   modifiche con l'utente.
6. Aggiungi il suo `refresh()` in `SyncScheduler._syncAll()` e le sue righe
   in attesa in `pendingCount()`.
7. `dart run build_runner build --workspace` (Drift, JSON, DI).

Per una tabella **senza** `revision` (versione = `updated_at`) c'è
`SupabaseSyncRemoteDataSource`: `update` filtrato su `id` + `updated_at`
scaricato; se non tocca righe è un conflitto. Serve un trigger che aggiorni
`updated_at` a ogni scrittura.

## Test

```bash
cd packages/casacrew_data && flutter test test/sync test/repositories
```

- `test/sync/local_first_sync_test.dart`: il motore (salvataggio, invio,
  scarico, conflitti, rifiuti, cancellazioni) su una tabella di prova con un
  server finto (`test/sync/support/`).
- `test/sync/three_way_merge_test.dart`: confronto a tre, motivi dei rifiuti,
  messaggi d'errore.
- `test/repositories/draft_repository_impl_test.dart`: le bozze social.
- `test/sync/user_database_test.dart`: un database per utente.
