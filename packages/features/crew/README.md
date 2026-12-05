# Team — squadra e attività

La squadra del consulente e i testi che prepara con lei. Il codice sta in tre
posti: il tab **Team** nella feature `home`, le schermate **Attività** e
**Modifica membro** nella feature `crew` (questo package), modelli e
generazione dei testi in `casacrew_domain` e `casacrew_data`.

Mia, Leo e Nico **non sono agenti AI separati**: sono profili (nome, carattere)
che danno il tono ai testi. La generazione AI usa `crew-generate`; la chat
libera di Platinotto è ancora da realizzare.

- [Funzionalità](#funzionalità)
  - [1. Squadra (tab Team)](#1-squadra-tab-team)
  - [2. Attività](#2-attività)
  - [3. Modifica membro](#3-modifica-membro)
  - [4. Scrittura dei testi](#4-scrittura-dei-testi)
  - [5. La squadra salvata](#5-la-squadra-salvata)
- [Esempio: Prima risposta con Leo](#esempio-prima-risposta-con-leo)
- [Architettura](#architettura)
- [Test](#test)
- [Da fare](#da-fare)

## Funzionalità

### 1. Squadra (tab Team)

Una card per ogni membro **attivo**: iniziali, nome, "ruolo · carattere", la
matita per modificarlo e le sue tre attività. Su tablet e web le card sono
affiancate.

| Ruolo | Attività |
| --- | --- |
| Marketing | Annuncio immobiliare, Post social, Copione reel |
| Assistente clienti | Prima risposta, Dopo la visita, Richiesta sul prezzo |
| Assistente visite | Scheda visita, Presentazione in 60 secondi, Domande per l'acquirente |

- **Dove**: `packages/features/home/lib/src/presentation/tab_team/`
- **Classi**: `TeamScreen`, `TeamViewModel`, `TeamData` (`TeamStatus`:
  loading, list, error), `TeamCardUiModel`, widget `TeamContent`,
  `TeamMemberCard`, etichette in `team_labels.dart`
- **Dati**: `CrewRepository.watchAll()` (ascoltato finché il tab è aperto);
  le attività da `CrewTaskKind.of(role)`
- **Azioni**: tap su un'attività → [Attività](#2-attività); matita →
  [Modifica membro](#3-modifica-membro); errore → "Riprova"

### 2. Attività

Il consulente prepara un testo con un membro della squadra:

1. sceglie l'**immobile** tra le sue bozze (gli stessi dati dello Studio);
2. scrive il **nome del cliente**, se l'attività lo chiede
   (`CrewTaskKind.needsClient`);
3. sceglie il **tono**: parte dal carattere del membro, si può cambiare;
4. sceglie **chi scrive il testo**: **Modello** (default: immediato e gratis)
   o **AI** (qualche secondo);
5. **Prepara il testo** → testo modificabile, con l'etichetta "Da modello" o
   "AI" e il tono usato;
6. **Rigenera** o **Copia**. Con la fonte Modello, cambiare tono riscrive
   subito il testo; con l'AI no, serve "Rigenera". Cambiare fonte non
   rigenera mai da solo. Le modifiche a mano restano finché non rigeneri.

| Stato | Cosa si vede |
| --- | --- |
| Immobili in caricamento / errore | Riquadro di caricamento / di errore |
| Nessun immobile | "Aggiungine uno nello Studio"; il bottone non si attiva |
| Nome cliente mancante | Errore sul campo, nessun testo generato |
| Generazione fallita | Messaggio di errore, il testo precedente resta |
| AI scelta ma non ha risposto | Testo da modello con l'avviso "L'AI non ha risposto" |

- **Dove**: `packages/features/crew/lib/src/presentation/crew_task/`
- **Classi**: `CrewTaskScreen`, `CrewTaskViewModel`, `CrewTaskData`,
  `CrewTaskContent`, `CrewTaskResult` (campo di testo riallineato da
  `textRevision`), effetto `CrewTaskCopyEffect` (la View copia negli appunti)
- **Dati**: membro da `CrewRepository`, immobili da `DraftRepository`
  (solo `PropertySubject`), testo da `CrewTaskRunner`
- **Argomenti**: `CrewTaskArgs(role, kind)`

### 3. Modifica membro

Nome (massimo 24 caratteri, non vuoto) e carattere. Il carattere decide il
tono di partenza dei testi preparati con quel membro. **Salva** → torna alla
squadra con "Modifiche salvate"; se il salvataggio fallisce resta aperta.

- **Dove**: `packages/features/crew/lib/src/presentation/crew_member_edit/`
- **Classi**: `CrewMemberEditScreen`, `CrewMemberEditViewModel`,
  `CrewMemberEditData`, `CrewMemberEditContent`
- **Dati**: `CrewRepository.save(member)`
- **Argomenti**: `CrewMemberArgs(role)`

### 4. Scrittura dei testi

Ogni attività ha il suo generator. Due tipi, stesso contratto
(`TaskGenerator<T>`):

- **da modello**: frasi fisse con dentro i dati; niente rete, niente costi,
  stesso risultato a parità di dati;
- **AI** (`AiTaskGenerator`): il testo lo scrive l'LLM tramite la Edge Function
  `crew-generate`.

Tutte le attività hanno entrambi. **Sceglie il consulente**, testo per testo,
con il selettore Modello / AI: la scelta arriva al runner come `source`
(`CrewTaskRunner.run(task, persona, source: …)`).

- Il tono cambia apertura, chiusura e slogan (`CrewVoice`): Empatico "grazie di
  cuore… Un caro saluto", Preciso "la ringrazio… Cordiali saluti", Brillante
  "che piacere… A presto!".
- I dati dell'immobile arrivano già formattati (`PropertyFacts`): titolo,
  zona e città, m², locali, bagni, prezzo con migliaia e periodo. I campi
  vuoti spariscono (senza prezzo non compare "Prezzo:").
- I messaggi ai clienti (prima risposta, dopo la visita, prezzo) hanno sempre
  apertura col nome, corpo e chiusura.

- **Dove**: `packages/casacrew_data/lib/src/crew/`
- **Classi**: `CrewTaskRunnerImpl` (registrato in DI da `CrewDataModule`),
  `AiTaskGenerator`, `TemplateTaskGenerator`, `ClientMessageGenerator`, i 9
  generator in `template_generators.dart`, `CrewVoice`, `PropertyFacts`
- **Rete**: `CrewGenerateApiClient` e i DTO in
  `casacrew_network/lib/src/crew/`. Chiama la funzione con
  `SupabaseClient.functions.invoke`, che mette da solo chiave e token; gli
  errori arrivano come `FunctionException`
- **I due generator di ogni attività**: `CrewTaskRunnerImpl.templates` (modello)
  e `CrewTaskRunnerImpl.live` (AI, con il modello come ripiego). Il prompt di
  ogni attività sta in `supabase/functions/crew-generate`.

#### Come funziona `AiTaskGenerator`

1. Controlla che la bozza dell'immobile (`CrewTask.draftId`) sia sul server;
   se è ancora in coda la invia (`DraftRepository.refresh`).
2. Manda a `crew-generate` solo id della bozza, tipo di attività, tono, nome
   del cliente e persona: **i dati dell'immobile il server li legge dalla
   bozza**, con la RLS dell'utente.
3. La Edge Function costruisce il prompt dell'attività e chiama Google
   Gemini. Non c'è un budget AI (tolto dallo schema): i token finiscono solo
   nei log.
4. Il testo torna con origine `ai` e la UI mostra "AI · tono X".

Se un passo fallisce (bozza non sincronizzata, niente rete, chiave non valida,
errore dell'AI, risposta vuota) usa il generator da modello: il consulente ha
sempre un testo e l'etichetta "Da modello" dice la verità.

### 5. La squadra salvata

Da uno a tre membri, uno per ruolo: il ruolo fa da chiave. `save` aggiorna il
membro con lo stesso ruolo, ripulisce il nome e rifiuta un nome vuoto o
troppo lungo.

- **Dove**: contratto `CrewRepository` in `casacrew_domain`,
  `CrewRepositoryImpl` in `casacrew_data`
- **Oggi**: in memoria, riparte da Mia (Brillante), Leo (Empatico), Nico
  (Preciso) a ogni avvio
- **Poi**: collegare la tabella Supabase `crews`, una riga per utente con i
  membri in jsonb `members`

## Esempio: Prima risposta con Leo

1. Il tab Team legge la squadra: Leo è `clients`, `empathetic`. La sua card
   mostra le attività di `CrewTaskKind.of(clients)`.
2. Tap su "Prima risposta": `TeamViewModel` chiede la destinazione a
   `HomeCoordinator` e manda `TeamTaskArgs(clients, firstReply)`; lo shell lo
   converte in `CrewTaskArgs`.
3. `CrewTaskViewModel` carica Leo (tono di partenza Empatico) e gli immobili
   delle bozze; `firstReply.needsClient` mostra il campo del cliente.
4. "Prepara il testo": `CrewTask.of(firstReply, immobile, tono, "Sig.ra
   Russo")` crea un `FirstReplyTask` (Factory → Command).
5. `CrewTaskRunner.run(task, Leo)` prende il generator registrato per
   `firstReply`: `FirstReplyTemplateGenerator` (Registry → Strategy).
6. Il generator è un `ClientMessageGenerator` (Template Method): apertura e
   chiusura da `CrewVoice`, dati da `PropertyFacts`, scrive solo il corpo.
7. Torna un `GeneratedText` con `origin: template`: si modifica, si cambia
   tono, si copia.

In una frase: la persona colora il testo, il comando dice cosa scrivere, la
strategia decide come, il registry sceglie la strategia per il tipo di comando.

## Architettura

### Dove sta il codice

| Cosa | Dove |
| --- | --- |
| `CrewMember`, `CrewRole`, `Character` | `casacrew_domain/lib/domain/models/crew_member.dart` |
| `CrewTaskKind`, `CrewTask` sealed, `CrewTask.of` | `casacrew_domain/lib/domain/models/crew_task.dart` |
| `GeneratedText`, `TextOrigin` | `casacrew_domain/lib/domain/models/generated_text.dart` |
| `TaskGenerator<T>`, `CrewTaskRunner` | `casacrew_domain/lib/domain/generators/` |
| `CrewRepository` | `casacrew_domain/lib/domain/repositories/crew_repository.dart` |
| Generator, runner, squadra in memoria | `casacrew_data/lib/src/crew/`, `src/repositories/crew_repository_impl.dart` |
| Tab Team | `features/home/lib/src/presentation/tab_team/` |
| Attività, Modifica membro | `features/crew/lib/src/presentation/` |
| Argomenti di navigazione | `home/.../routing/team_args.dart`, `crew/.../routing/crew_args.dart` |

### Design pattern

- **Persona** (Parameter Object): `CrewMember` è un dato, arriva ai generator
  come parametro.
- **Command**: `CrewTask` sealed, un sottotipo per attività con tutti i dati
  per eseguirla; `ClientTask` aggiunge il nome del cliente.
- **Factory**: `CrewTask.of(kind, …)` crea il comando giusto con uno `switch`
  esaustivo: un tipo nuovo non compila finché non lo gestisci.
- **Strategy**: `TaskGenerator<T>`, come si produce il testo di un tipo di
  attività. Modello o AI, stesso contratto.
- **Decorator** (ripiego): `AiTaskGenerator` avvolge il generator da modello
  della stessa attività e lo usa quando l'AI non può rispondere.
- **Template Method**: `TemplateTaskGenerator.generate` è fisso, ogni attività
  scrive `compose`; `ClientMessageGenerator` fissa apertura e chiusura, ogni
  messaggio scrive `body`.
- **Registry**: `CrewTaskRunnerImpl`, due generator per `CrewTaskKind` (modello
  e AI), scelti in base alla fonte voluta dal consulente. Un test controlla che
  non ne manchi nessuno.
- **Coordinator** e **adapter degli argomenti**: la home apre le schermate di
  `crew` senza importarla (vedi sotto).

### Classi e legami tra i pattern

Il nucleo: chi crea cosa, chi esegue cosa, chi colora il testo.

```mermaid
classDiagram
    direction LR

    class CrewMember {
        <<Persona>>
        +CrewRole role
        +String name
        +Character character
        +bool active
        +copyWith()
    }
    class CrewTaskKind {
        <<enum · catalogo>>
        +CrewRole role
        +bool needsClient
        +of(CrewRole)$ List~CrewTaskKind~
    }
    class CrewTask {
        <<sealed · Command>>
        +PropertySubject property
        +Character tone
        +CrewTaskKind kind
        +of(kind, property, tone, clientName)$ CrewTask
    }
    class ClientTask {
        <<sealed>>
        +String clientName
    }
    class TaskGenerator~T~ {
        <<interface · Strategy>>
        +generate(T task, CrewMember persona) Result~GeneratedText~
    }
    class CrewTaskRunner {
        <<interface>>
        +run(CrewTask task, CrewMember persona, TextOrigin source) Result~GeneratedText~
    }
    class CrewTaskRunnerImpl {
        <<Registry>>
        -Map~CrewTaskKind, TaskGenerator~ templates
        -Map~CrewTaskKind, TaskGenerator~ ai
        +live(api, drafts)$
        +defaults()$
    }
    class TemplateTaskGenerator~T~ {
        <<abstract · Template Method>>
        +generate(task, persona)
        #compose(task, PropertyFacts, CrewVoice)*
    }
    class ClientMessageGenerator~T~ {
        <<abstract · Template Method>>
        +compose() apertura, body, chiusura
        #body(task, PropertyFacts)*
    }
    class GeneratedText {
        +String text
        +TextOrigin origin
    }
    class PropertyFacts {
        +title, place, facts, price
    }
    class CrewVoice {
        +Character tone
        +opening(clientName)
        +closing
        +tagline(PropertyFacts)
    }

    CrewTask <|-- ClientTask
    CrewTask --> CrewTaskKind : kind
    CrewTaskKind ..> CrewTask : of() crea
    CrewTaskRunner <|.. CrewTaskRunnerImpl
    CrewTaskRunnerImpl o-- TaskGenerator : uno per CrewTaskKind
    TaskGenerator <|.. TemplateTaskGenerator
    TemplateTaskGenerator <|-- ClientMessageGenerator
    TaskGenerator ..> CrewTask : esegue
    TaskGenerator ..> CrewMember : usa come parametro
    TaskGenerator ..> GeneratedText : restituisce
    TemplateTaskGenerator ..> PropertyFacts
    TemplateTaskGenerator ..> CrewVoice
```

I comandi concreti e il generator che li esegue (uno a uno, legati dalla riga
in `CrewTaskRunnerImpl.defaults()`):

```mermaid
classDiagram
    direction LR
    CrewTask <|-- ListingTask
    CrewTask <|-- SocialPostTask
    CrewTask <|-- ReelScriptTask
    CrewTask <|-- VisitSheetTask
    CrewTask <|-- PitchTask
    CrewTask <|-- ClientTask
    ClientTask <|-- FirstReplyTask
    ClientTask <|-- AfterVisitTask
    ClientTask <|-- PriceRequestTask
    ClientTask <|-- BuyerQuestionsTask

    TemplateTaskGenerator <|-- ListingTemplateGenerator
    TemplateTaskGenerator <|-- SocialPostTemplateGenerator
    TemplateTaskGenerator <|-- ReelScriptTemplateGenerator
    TemplateTaskGenerator <|-- VisitSheetTemplateGenerator
    TemplateTaskGenerator <|-- PitchTemplateGenerator
    TemplateTaskGenerator <|-- BuyerQuestionsTemplateGenerator
    TemplateTaskGenerator <|-- ClientMessageGenerator
    ClientMessageGenerator <|-- FirstReplyTemplateGenerator
    ClientMessageGenerator <|-- AfterVisitTemplateGenerator
    ClientMessageGenerator <|-- PriceRequestTemplateGenerator

    ListingTemplateGenerator ..> ListingTask
    SocialPostTemplateGenerator ..> SocialPostTask
    FirstReplyTemplateGenerator ..> FirstReplyTask
```

`BuyerQuestionsTask` è un `ClientTask` (serve il nome) ma non è un messaggio
al cliente: il suo generator estende `TemplateTaskGenerator`, non
`ClientMessageGenerator`.

Dalla UI al testo:

```mermaid
classDiagram
    direction LR
    class TeamViewModel {
        <<home>>
    }
    class HomeCoordinator {
        <<interface>>
        +getCrewTaskDestination()
        +getCrewMemberEditDestination()
    }
    class AppHomeCoordinator {
        <<shell>>
    }
    class NavigationArgsRegistry {
        TeamTaskArgs → CrewTaskArgs
        TeamMemberArgs → CrewMemberArgs
    }
    class CrewTaskViewModel {
        <<crew>>
    }
    class CrewMemberEditViewModel {
        <<crew>>
    }
    class CrewRepository {
        <<interface>>
        +watchAll() Stream of List~CrewMember~
        +save(CrewMember) Result~void~
    }
    class DraftRepository {
        <<interface>>
    }

    TeamViewModel --> CrewRepository : legge la squadra
    TeamViewModel --> HomeCoordinator : destinazioni
    HomeCoordinator <|.. AppHomeCoordinator
    TeamViewModel ..> NavigationArgsRegistry : TeamTaskArgs / TeamMemberArgs
    NavigationArgsRegistry ..> CrewTaskViewModel : CrewTaskArgs
    NavigationArgsRegistry ..> CrewMemberEditViewModel : CrewMemberArgs
    CrewTaskViewModel --> CrewRepository : membro e tono
    CrewTaskViewModel --> DraftRepository : immobili (PropertySubject)
    CrewTaskViewModel --> CrewTaskRunner : CrewTask.of(...) → run
    CrewMemberEditViewModel --> CrewRepository : save
```

| Classe | Pattern | Cosa fa | Con chi parla |
| --- | --- | --- | --- |
| `CrewMember` | Persona | Nome e carattere di un membro; il ruolo fa da chiave | Passato a `TaskGenerator.generate`, salvato da `CrewRepository` |
| `CrewTaskKind` | Catalogo | Attività di ogni ruolo e se serve il cliente; esiste prima dei dati | Card del tab Team, `CrewTask.of`, chiave del Registry |
| `CrewTask` / `ClientTask` | Command | Richiesta completa da eseguire | Creato da `CrewTask.of`, eseguito da `CrewTaskRunner` |
| `CrewTask.of` | Factory | Da `CrewTaskKind` al comando giusto (`switch` esaustivo) | `CrewTaskViewModel` |
| `TaskGenerator<T>` | Strategy | Come si produce il testo di un tipo di attività | Implementato dai generator in data |
| `TemplateTaskGenerator<T>` | Template Method | Scheletro fisso, ogni attività scrive `compose` | `PropertyFacts`, `CrewVoice` |
| `ClientMessageGenerator<T>` | Template Method | Apertura e chiusura dal tono, ogni messaggio scrive `body` | `CrewVoice.opening/closing` |
| `CrewTaskRunner` / `CrewTaskRunnerImpl` | Registry | Esegue un `CrewTask` qualsiasi col generator del suo tipo | Mappa `CrewTaskKind → TaskGenerator` |
| `PropertyFacts` | — | Dati dell'immobile pronti per il testo, vuoti esclusi | Letto dai generator |
| `CrewVoice` | — | Le frasi che cambiano col tono | Letto dai generator |
| `GeneratedText` | — | Testo + origine (modello o AI) | Mostrato da `CrewTaskResult` |
| `CrewRepository` | Repository | La squadra (oggi in memoria, poi Supabase) | `TeamViewModel`, `CrewTaskViewModel`, `CrewMemberEditViewModel` |
| `HomeCoordinator` | Coordinator | Destinazioni fuori dalla home | `TeamViewModel`, implementato da `AppHomeCoordinator` |
| `TeamTaskArgs` → `CrewTaskArgs` | Adapter (registry) | Argomenti tra due feature che non si importano | `NavigationArgsRegistry`, `AppRouter` |

### Navigazione tra home e crew

Il tab sta nella shell della home, le altre due schermate in `crew`. Le
feature non si importano:

- `TeamViewModel` chiede le destinazioni a `HomeCoordinator`
  (`getCrewTaskDestination`, `getCrewMemberEditDestination`); le implementa
  `AppHomeCoordinator` nello shell.
- Gli argomenti partono come `TeamTaskArgs` / `TeamMemberArgs` e arrivano come
  `CrewTaskArgs` / `CrewMemberArgs`: li converte `NavigationArgsRegistry`, con
  le registrazioni in `AppRouter.registerNavigationArgs()`. I nodi di `crew`
  usano `NavigationArgsRegistry.tryTransform`.

### Stringhe

Ruoli, caratteri e attività sono in tutte e due le feature, perché le
mostrano entrambe e non possono importarsi: `team*` in
`home/lib/l10n/app_*.arb`, `crew*` in `crew/lib/l10n/app_*.arb`. Dopo una
modifica: `dart run tool/generate_localizations.dart`. I testi generati per i
clienti sono in italiano, nei generator.

## Test

| File | Cosa prova |
| --- | --- |
| `casacrew_domain/test/models/crew_task_test.dart` | Catalogo per ruolo, tipo di ogni comando, `CrewTask.of`, `needsClient` = `ClientTask`, uguaglianza, `copyWith` |
| `casacrew_data/test/crew/crew_task_runner_test.dart` | Un generator per ogni tipo, testi non vuoti, apertura/chiusura dal tono, dati e prezzo, niente "Prezzo:" senza prezzo, tipo senza generator |
| `casacrew_data/test/crew/ai_task_generator_test.dart` | Testo AI, richiesta senza dati dell'immobile, nome del cliente, bozza in coda inviata prima, ripiego al modello (bozza non sincronizzata, errore, risposta vuota) |
| `casacrew_data/test/repositories/crew_repository_impl_test.dart` | Squadra di partenza, `save` per ruolo, nome vuoto rifiutato |
| `home/test/.../tab_team/viewmodel/team_viewmodel_test.dart` | Caricamento, solo membri attivi, errore, apertura di Attività e Modifica con gli argomenti |
| `crew/test/.../crew_task/viewmodel/crew_task_viewmodel_test.dart` | Membro e tono, solo immobili, stato vuoto, nome mancante, comando generato, rigenerazione al cambio tono, modifica a mano, copia, errore, fonte Modello/AI passata al runner, niente rigenerazione al cambio di fonte o di tono con l'AI, avviso di ripiego |
| `casacrew_data/test/crew/crew_task_runner_live_test.dart` | Ogni attività ha modello e AI |
| `crew/test/.../crew_member_edit/viewmodel/crew_member_edit_viewmodel_test.dart` | Init, salvataggio e ritorno, nome vuoto, salvataggio fallito |

## Da fare

- [ ] Collegare la squadra a Supabase (`crews.members`, una riga per utente)
- [x] Testi con l'AI: `AiTaskGenerator` + Edge Function `crew-generate`, con il
      modello come ripiego
- [x] Il consulente sceglie Modello o AI per ogni testo
- [ ] Ricordare l'ultima scelta Modello/AI del consulente
- [ ] **Budget AI da rivedere**: oggi `crew-generate` non ha limiti di spesa
      (tabelle e funzioni del budget tolte con
      `20261202000019_drop_unused_tables`), i token vanno solo nei log.
      Decidere tetto per agenzia o per utente e reintrodurre prenotazione e
      costo reale
- [ ] Salvare i testi nelle Bozze (nuovo caso di `DraftSubject`); poi
      "Materiali del team" in Recenti li legge da lì
- [ ] Mockup in `home/schermate/team/`: sono del vecchio flusso, da sostituire
