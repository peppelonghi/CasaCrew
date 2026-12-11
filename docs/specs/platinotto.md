# Platinotto — specifica

> Stato: manager, interprete a regole e chat implementati; post su un
> argomento con Gemini (`write-topic-post`); nessun server per le frasi non
> capite (Platinotto lo dice e rimette le chip); voce da fare. Il README della
> feature (`packages/features/assistant/README.md`) dà la visione d'insieme.

## Obiettivo

Il consulente chiede un contenuto in linguaggio naturale, scritto o a voce.
Platinotto individua quale dei 9 task del Team serve, raccoglie i dati che
mancano e fa scrivere il testo ai generator esistenti (`CrewTaskRunner`).

**Fuori ambito (v1):** pubblicazione sui social, invio di messaggi ai clienti,
gestione degli immobili, navigazione web, lettura di documenti o calendario,
conversazione vocale continua in tempo reale.

## Decisioni

- Platinotto è l'unico interlocutore. Mia, Leo e Nico sono profili, non agenti:
  Platinotto non annuncia passaggi interni.
- Il catalogo delle azioni è `CrewTaskKind`: `listing`, `socialPost`,
  `reelScript`, `firstReply`, `afterVisit`, `priceRequest`, `visitSheet`,
  `pitch`, `buyerQuestions`.
- **Capire e scrivere sono separati.** Platinotto capisce; il testo lo scrive
  sempre `CrewTaskRunner`, come dal tab Team.
- L'interprete locale è sempre il primo tentativo. L'AI interviene solo se il
  locale non capisce.
- La logica sta nel **`PlatinottoManager`**, non nel ViewModel.
- Il manager **possiede lo stato** della conversazione e lo espone come stream;
  il ViewModel lo **osserva** e non ne tiene una copia.
- Un'istanza di manager per utente loggato: la conversazione sopravvive
  all'uscita dalla chat e si svuota al logout.
- **Voce inclusa.** Voce e tastiera arrivano al manager come testo, per lo
  stesso percorso.
- Senza connessione la chat è bloccata.
- Prima di generare compaiono sempre il riepilogo e «Prepara il testo».
- Provider AI: Gemini (Flash), sia per interpretare sia per generare.
- Fonte del testo: il toggle Modello/AI del Team; default = ultima scelta
  dell'utente, salvata in locale.
- Cronologia della chat: solo in memoria (nel manager) per la sessione. I
  testi utili si salvano come Bozze.

## Architettura

```mermaid
flowchart TD
  Mic["SpeechRecognizer"] -->|testo finale| VM
  Kbd["Tastiera"] -->|testo| VM
  VM["PlatinottoChatViewModel"] --> M["PlatinottoManager"]
  M --> I["PlatinottoInterpreter"]
  M -->|Unresolved| H["HelpAnswer(notUnderstood) + chip"]
  M -->|post su un argomento| T["TopicPostRepository"] --> F["write-topic-post → Gemini"]
  M --> Run["CrewTaskRunner"]
  Run --> G["Modello statico / write-property-text"]
  M -.->|"state (osservato)"| VM
  VM --> TTS["SpeechSynthesizer"]
```

### Dove sta ogni pezzo

Tutto Platinotto sta nel modulo `packages/features/assistant/`
(`casacrew_assistant`), con domain e data propri. Nel domain comune resta
solo il contratto letto anche dalla home.

```
packages/
├─ features/assistant/                    MODULO
│   ├─ domain/platinotto/                  PlatinottoManager, PlatinottoInterpreter,
│   │                                      PlatinottoState, PlatinottoStep, PlatinottoRequest,
│   │                                      TaskInterpretation
│   ├─ domain/team/                        CrewTask, CrewTaskRunner, TaskGenerator, GeneratedText
│   ├─ domain/on_device_ai/                OnDeviceAiRepository, PrepareOnDeviceAi
│   ├─ data/                               TopicPostRepositoryImpl (Gemini),
│   │                                      CrewTaskRunnerImpl, generatori, OnDeviceAiRepositoryImpl
│   ├─ presentation/platinotto_chat/       PlatinottoChatPanel, PlatinottoChatViewModel, …
│   ├─ routing/                            AssistantRoutingModule.openChat
│   └─ native/                             plugin casacrew_on_device_ai (Gemini Nano)
│
├─ features/home/                          solo il pulsante: HomeCoordinator.openPlatinotto
│
├─ casacrew_domain/                        CONTRATTO CONDIVISO
│   └─ CrewMember, CrewRole, Character, CrewTaskKind, CrewRepository
│
└─ casacrew_network/                       NETWORK
    └─ PropertyTextApiClient (poi PlatinottoApi)

supabase/functions/
├─ _shared/ai.ts                           auth, toni, Gemini, log dei consumi
├─ write-property-text/                          testi del Team su una bozza
└─ write-topic-post/                    post su un argomento (senza bozza)
```

Voce (da fare): contratti `SpeechRecognizer` / `SpeechSynthesizer` nel domain
del modulo, implementazioni nel suo data.

### Responsabilità

| Pezzo | Fa | Non fa |
| --- | --- | --- |
| `PlatinottoChatViewModel` | Riceve gli intent, gestisce microfono e lettura, chiama i metodi del manager, osserva `manager.state` con `streamAction` e lo mappa in `PlatinottoChatData`. | Logica di Platinotto, copia della conversazione, HTTP, `BuildContext`. |
| `PlatinottoManager` | Possiede la conversazione; interpreta, decide se serve il server, verifica i dati mancanti, crea `CrewTask.of`, chiama il runner; garantisce un solo invio alla volta. | Parlare con la UI o con il microfono. |
| `PlatinottoInterpreter` | Frase → `Match`, `Choices` o `Unresolved`. | Rete, AI, scrittura del testo. |
| `TopicPostRepository` | Scrive il post su un argomento (`write-topic-post`, Gemini, via `TopicPostApiClient`). Contratto in `casacrew_domain`. | Scegliere l'argomento. |
| `SpeechRecognizer` | Trascrive: eventi parziali, finale, errori. | Interpretare. |
| `SpeechSynthesizer` | Legge un testo e si ferma a comando. | Generare testo. |
| Funzione `platinotto` | Chiama Gemini con uno schema di risposta, valida, applica la quota. | Generare il testo finale. |

## PlatinottoManager

```dart
class PlatinottoManager {
  PlatinottoManager(this._interpreter, this._repository, this._runner);

  Stream<PlatinottoState> get state;
  PlatinottoState get current;

  Future<void> send(String text);
  void selectTask(CrewTaskKind kind);
  void selectProperty(PropertySubject property);
  void setClient(String name);
  void setTone(Tone tone);
  void setSource(TextSource source);
  Future<void> generate();
  void reset();                      // al logout
}
```

```dart
class PlatinottoState {
  List<ChatMessage> messages;        // cronologia della sessione
  PlatinottoRequest request;         // dati raccolti finora
  PlatinottoStep? step;              // cosa chiede ora Platinotto
  bool isBusy;                       // interpretazione o generazione in corso
  CasacrewError? error;
}
```

```dart
sealed class PlatinottoStep {}

class ChooseTask       extends PlatinottoStep { List<CrewTaskKind> options; }
class ChooseProperty   extends PlatinottoStep { List<PropertySubject> options; }
class AskClientName    extends PlatinottoStep {}
class ReadyToGenerate  extends PlatinottoStep { PlatinottoRequest request; }
class Generated        extends PlatinottoStep { GeneratedText text; }
```

`PlatinottoRequest` contiene: `requestId`, task scelto, opzioni candidate,
immobile, nome cliente, tono e fonte (Modello/AI).

Ogni metodo aggiorna `current` ed emette un nuovo `PlatinottoState`
(immutabile, con `copyWith`). Se `isBusy` è vero, `send` e `generate` vengono
ignorati: nessun doppio invio, da qualunque punto arrivi la chiamata.

Ciclo di vita: singleton nella DI per l'utente loggato; `reset()` al logout
svuota la conversazione.

### Flusso di `send`

1. `PlatinottoInterpreter.interpret(text, current)`.
2. `Match` → unisce gli slot alla richiesta e verifica i dati mancanti:
   immobile → `ChooseProperty`; cliente per `needsClient` → `AskClientName`;
   tutto presente → `ReadyToGenerate`.
3. `Choices` → `ChooseTask`, senza chiamare l'AI.
4. `Unresolved` → `HelpAnswer(HelpTopic.notUnderstood)`: «Non ho capito cosa
   preparare…» e sotto le chip veloci. Nessun server.

`generate` crea `CrewTask.of(...)` e chiama `CrewTaskRunner` **una volta**.

## Interprete locale

- **Input:** testo normalizzato, richiesta corrente, catalogo dei task.
- **Output:**
  - `Match(kind, slots, evidence)`: un solo task con evidenza sufficiente;
    gli slot contengono solo dati presenti nel messaggio o già selezionati.
  - `Choices(kinds, slots)`: più task plausibili.
  - `Unresolved(reason)`: fuori catalogo, insufficiente o troppo complesso.
- Le regole sono una tabella testabile di intenzioni e frasi equivalenti per i
  9 task. Richiedono indizi positivi, gestiscono negazioni circoscritte («non
  fare un post, voglio un reel» → `reelScript`), non prendono mai il primo
  match a caso.
- Si attiva solo sul messaggio inviato, mai durante la digitazione o sui
  risultati parziali della voce.

## Fallback AI (funzione `platinotto`)

- **Richiesta:** `requestId`, testo, catalogo dei 9 task, titolo
  dell'immobile selezionato se c'è.
- **Risposta** (schema JSON imposto a Gemini e rivalidato dal server):
  `task` (uno dei 9) con slot, oppure `clarification`, oppure `generalAnswer`.
- Un valore fuori catalogo non diventa mai un task: lo rifiutano sia il server
  sia il mapper DTO→dominio.
- `generalAnswer`: al massimo 2–3 frasi, spiega solo Platinotto e i task del
  Team partendo da una descrizione statica nel prompt.
- Chiave e modello stanno nei secret della funzione. Il client conosce solo
  l'URL (in `env/<ambiente>.json` tramite `AppEnvironment`).

### Costi e protezioni

- Nessuna chiamata AI durante la digitazione, per i match locali o per la
  scelta tra opzioni già mostrate.
- Un solo invio in corso per conversazione. Retry con lo stesso `requestId`
  restituisce lo stesso esito senza una seconda chiamata a pagamento.
- Quota v1: tabella `ai_usage(user_id, day, count)`, contatore unico per
  utente al giorno condiviso da `platinotto` e `write-property-text` (es. 20,
  configurabile), più un kill-switch globale nei secret. Il budget per costo
  resta un TODO.
- Log per chiamata: `userId`, operazione, esito, token. Mai prompt o dati dei
  clienti.

## Log

Il manager scrive con `casacrewPrint` righe `Casacrew --> [Platinotto] …`:
`load`, ogni `send`, il risultato dell'interprete locale, richiesta e
risposta del server (con `requestId`), ogni scelta, ogni `step` mostrato,
`generate` (task, immobile, tono, fonte, esito) e `reset`. Del testo
generato si logga solo tipo e lunghezza.

## Voce

```
🎤 → SpeechRecognizer → testo finale → ViewModel → manager.send(testo)
risposta → ViewModel → SpeechSynthesizer → 🔊
```

- Il **ViewModel ascolta**: chiede il permesso, avvia e ferma il microfono,
  lo ferma quando si esce dalla schermata.
- I risultati parziali compaiono nel campo di testo ma non vengono interpretati.
- La lettura parte solo in modalità voce attiva e si interrompe a comando.
- Package: `speech_to_text` e `flutter_tts`, da verificare in italiano su
  Android, iOS e Web.
- Se il microfono non è disponibile si può sempre scrivere.

## Schermata `platinotto_chat`

| Parte | Contratto |
| --- | --- |
| Stato (`PlatinottoChatData`) | `platinotto` (`PlatinottoState`, osservato dal manager) più i soli campi di UI: `draftText`, `isRecording`, `isSpeaking`, `voiceMode`, `isOffline`. Solo dati di dominio. |
| Intent | `InitPlatinottoChat`, `PlatinottoSendRequested`, `PlatinottoTaskSelected`, `PlatinottoPropertySelected`, `PlatinottoToneChanged`, `PlatinottoSourceChanged`, `PlatinottoGenerateRequested`, `PlatinottoRegenerateRequested`, `PlatinottoCopyRequested`, `PlatinottoRestartRequested`. Voce (da fare): `PlatinottoRecordRequested`, `PlatinottoRecordStopped`, `PlatinottoSpeakRequested`, `PlatinottoStopSpeakingRequested`. Il nome del cliente si scrive nel campo quando Platinotto lo chiede. |
| UiEffect | `FailureEffect`, richiesta permesso microfono, `NavigationEffect.pop()`. |
| Apertura | Il pulsante Platinotto della home shell (`PlatinottoRequested`) emette `ShowPlatinottoEffect`; la shell chiede `HomeCoordinator.openPlatinotto`, che apre `PlatinottoChatPanel`: bottom sheet (85% dell'altezza) sotto `CrewBreakpoints.compactMax`, `CrewPanelDialog` sopra (tablet, desktop, web). Nessuna route. |

Un messaggio può contenere: testo, opzioni di task, scelta dell'immobile,
richiesta di un campo, `GeneratedText`. Lo stato non dice «generato» prima del
risultato reale del runner.

## Testi (it / en)

| Chiave | Italiano | Inglese |
| --- | --- | --- |
| `platinottoTitle` | Platinotto | Platinotto |
| `platinottoInputHint` | Chiedimi cosa vuoi preparare | Tell me what you want to prepare |
| `platinottoSend` | Invia | Send |
| `platinottoOffline` | Collegati a Internet per usare Platinotto. | Connect to the Internet to use Platinotto. |
| `platinottoChooseTask` | Cosa vuoi preparare? | What would you like to prepare? |
| `platinottoChooseProperty` | A quale immobile ti riferisci? | Which property do you mean? |
| `platinottoAskClient` | Come si chiama il cliente? | What is the client's name? |
| `platinottoGenerate` | Prepara il testo | Prepare the text |
| `platinottoBusy` | Sto preparando la risposta… | Preparing your response… |
| `platinottoUnclear` | Mi dai qualche dettaglio in più? | Could you give me a little more detail? |
| `platinottoQuotaReached` | Hai raggiunto il limite per oggi. Riprova domani. | You've reached today's limit. Try again tomorrow. |
| `platinottoMicUnavailable` | Il microfono non è disponibile. Puoi scrivere la richiesta. | The microphone is unavailable. You can type your request. |
| `platinottoListening` | Ti ascolto… | Listening… |

Le etichette dei 9 task riusano i testi già localizzati del Team.

## Test

**Interprete (unit, modulo `assistant`):** tutti i 9 task, sinonimi italiani,
negazioni, richieste multiple, frasi non imperative.

**Manager (unit, interprete vero, repository e runner mockati):**

Si chiamano i metodi e si controlla `current` (o gli stati emessi).

| Dato | Quando | Allora |
| --- | --- | --- |
| «Scrivi un post Instagram», immobile selezionato | `send` | `ReadyToGenerate(socialPost)`; repository mai chiamato. |
| Invio già in corso | `send` di nuovo | Ignorato: una sola chiamata. |
| Conversazione avviata | `reset` | Stato vuoto. |
| «Prepara un contenuto per la visita» | `send` | `ChooseTask` con task pertinenti; repository mai chiamato. |
| «Non fare un post, voglio un reel» | `send` | Mai `socialPost`; `reelScript` se univoco. |
| Testo senza match | `send` | Una sola chiamata al repository. |
| Repository restituisce un task fuori catalogo | `send` | Errore, nessun task. |
| Task `needsClient` senza nome | `send` / `generate` | `AskClientName`; runner mai chiamato. |
| Due immobili simili | `selectProperty` | La richiesta usa solo l'immobile scelto. |
| Richiesta completa | `generate` | `CrewTask.of` e runner chiamato una volta. |

**ViewModel (`ViewModelTest`, manager mockato con uno stream di stati):** un
caso per intent. In particolare: nuovo `PlatinottoState` emesso → lo stato UI
si aggiorna; rientro nella chat → mostra la conversazione già presente;
offline → input bloccato e nessuna chiamata;
testo finale della voce → `manager.send` come per il testo scritto; risultato
parziale → nessuna chiamata al manager.

**Server:** quota esaurita → risposta di limite; retry con lo stesso
`requestId` → stesso esito, nessuna seconda chiamata a Gemini.

## Fasi

1. Modelli di dominio, `PlatinottoInterpreter` e la sua tabella di regole, con i test.
2. `PlatinottoManager` con i test (repository finto).
3. Feature e schermata chat con il flusso scritto; repository stub.
4. (Forse) una funzione per le frasi non capite: oggi non c'è e non serve.
5. Voce: contratti, implementazioni, intent; prova su dispositivi reali.

Scaffolding:

```sh
./generate feature platinotto --json
./generate screen platinotto_chat -o packages/features/assistant/lib/src/presentation --json
./generate repository platinotto --no-local --json
```

## Grafica e post su un argomento

- **Grafica immobile** (`GraphicMatch`: grafica, locandina, volantino, cartello,
  immagine; o la chip): stesso percorso del vecchio task «Post social»
  (`CrewTaskKind.socialPost`, che non è più nel Team: `inTeam: false`).
  Immobile → tono e fonte → didascalia scritta dall'AI (`Generated`) →
  «Usa e apri lo Studio»: salva la didascalia nella bozza (`SaveCaption`, con
  conferma se ce n'è già una) e apre lo Studio sulla bozza (`CaptionSaved` →
  `PlatinottoOpenDraftEffect`).
- **Post su un argomento** (`TopicPostMatch`: consigli, curiosità, mutuo,
  detrazioni…, «post su X» con X non immobile):
  1. «Che tipo di post vuoi preparare?» (`ChooseTopic`) con le 3 chip di
     Contenuti social: Curiosità, Consigli per vendere, Consigli per
     acquistare (`DraftTopic`). L'argomento lo sceglie il consulente, non l'AI.
  2. «Di cosa vuoi parlare?» (`AskTopic(topic)`): la risposta è il brief.
  3. `TopicPostRepository.write` → `write-topic-post`
     (Gemini): titolo (90), testo breve (240), didascalia (2200). Tono: quello
     scelto in chat, altrimenti quello del Marketing.
  4. «Apri in Contenuti social» apre il tab Post con una bozza nuova (id
     vuoto) già compilata: si salva lì, dove si genera l'immagine.
- **Stessa cosa a mano:** nel dettaglio della bozza immobile, sotto la
  didascalia, «Crea con l'AI» (tono) → `CaptionWriter` (contratto in
  `casacrew_domain`, implementato nel modulo `assistant` come
  `CaptionWriterImpl` sul `CrewTaskRunner`). Per i post su un argomento c'è
  «Crea con l'AI» in Contenuti social (`TopicPostRepository`).
- Team: la Marketing (Mia) fa solo Annuncio e Copione reel; i post si fanno
  negli editor o da Platinotto.
- Come la vecchia app, Platinotto non salva da solo un post su un argomento.

## Chat vuota

All'apertura (e dopo «Ricomincia») Platinotto saluta con «Ciao, come posso
aiutarti?» e sotto mostra le chip veloci: Grafica immobile, Post su un
argomento e i 9 testi del Team. Una chip compare come messaggio dell'utente e
fa partire lo stesso flusso dello scritto, senza interprete
(`PlatinottoManager.quickStart`). «Post su un argomento» mostra le 3 chip
dell'argomento (`ChooseTopic`), poi chiede di cosa parlare.

## Saluti e domande sull'app

L'interprete li riconosce per primi (`HelpMatch(topic)`) e il manager
risponde con un testo fisso (`HelpAnswer`), senza server né AI: saluti,
grazie, «chi sei / cosa sai fare», «come funziona / a cosa serve» il Team, lo
Studio, i Post, le Bozze. Dopo il saluto e «chi sei» ricompaiono le chip.
Un saluto con una richiesta («ciao, fammi un post») resta la richiesta.

## Rigenera

«Rigenera» torna allo step precedente, non genera subito:
- testo del Team → riepilogo (`ReadyToGenerate`) con task, immobile, cliente,
  tono e fonte di prima; si cambia tono o fonte e si preme «Prepara il testo»;
- post su un argomento → «Cosa vuoi cambiare?» (`AskTopicChange`); la
  risposta va a `write-topic-post` con il post di prima e la modifica
  (`TopicPostRepository.write(previous:, change:)`), stesso argomento.

## Aperti

- **Salva** per gli altri 8 testi del Team (risposte, scheda visita…): Bozza
  con un tipo nuovo; servono modello `Draft`, DB locale e schema Supabase.
- Frasi non capite: oggi Platinotto risponde da solo e rimette le chip. Se un
  giorno servirà l'AI anche lì (Gemini o Gemini Nano), il manager avrà un
  repository apposta.
- Soglia definitiva della quota giornaliera.
- Immobile solo locale con fonte AI: proposta = tentare la sync; se fallisce,
  disattivare AI con un messaggio e proporre Modello (nessun ripiego silenzioso).
- Qualità di `speech_to_text` in italiano sul Web: se insufficiente, voce solo su mobile.
