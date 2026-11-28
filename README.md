# Casacrew

Flutter app scaffolded from the clean-architecture brick. Multi-package monorepo
(thin app shell + layered packages), MVI presentation with Bloc ViewModels,
modular DI (injectable micro-packages over get_it), router-neutral navigation
graphs + per-feature coordinators (go_router adapter in the shell), and a design system.

## Database su Flutter Web

StackLoom prepara `web/sqlite3.wasm` e `web/drift_worker.js` quando generi
il target Web. Dopo un aggiornamento di Drift o SQLite, esegui
`flutter pub get` e `dart tool/setup_web_database.dart` dalla root.
In produzione, il server deve servire `sqlite3.wasm` con il tipo MIME
`application/wasm`.

## Come funziona una schermata MVI

La **View** traduce i gesti dell’utente in intenti e disegna lo stato che riceve.
Il **ViewModel** registra gli handler in `registerIntents()` tramite `onIntent`.
La UI invia gli intenti con `dispatch(intent)`, senza chiamare direttamente i
metodi che caricano o modificano i dati.

| Tipo | Direzione | Esempio |
| --- | --- | --- |
| `UiIntent` | View → ViewModel | `RefreshRequested` o `ItemSelected(id)`. Descrive cosa è successo, senza decidere come gestirlo. |
| `UiState<Data>` | ViewModel → View | Lista corrente, `isLoading`, errore. È una fotografia immutabile di ciò che va mostrato. |
| `UiEffect` | ViewModel → View, una volta | Aprire una schermata, mostrare uno snackbar o chiedere di riprovare. |
| `ScreenResumed` / `ScreenPaused` | BaseScreen → ViewModel | Notifiche di ciclo di vita tramite `onCommonEvent`, distinte dagli intenti della feature. |

Un filtro selezionato appartiene allo **stato**: deve essere ancora visibile
alla prossima ricomposizione. Aprire il dettaglio è un **effetto**: la
ricomposizione non deve aprirlo di nuovo. Il canale degli effetti
(`uiEvents`) è separato dallo stato e accoda quelli emessi prima che la
schermata si metta in ascolto.

```mermaid
flowchart LR
    View["View / BaseScreen"]
    VM["BaseViewModel"]
    Domain["Contratto repository in domain"]
    Data["Implementazione in data"]
    Router["NavigationExecutor nello shell"]
    View -->|"dispatch(UiIntent)"| VM
    VM -->|"UiState: data, loading, error"| View
    VM -->|"UiEffect: messaggio, errore, navigazione"| View
    VM --> Domain
    Data -.->|implementa| Domain
    View -->|"inoltra NavigationEffect"| Router
```

### Esempio: ricaricare una lista

`networkAction` gestisce il caricamento e l’esito della chiamata. Se
l’operazione fallisce, `handleFailure` aggiorna lo stato ed emette un
`FailureEffect`. `BaseScreen` decide come mostrarlo e, se il ViewModel ha
fornito un callback, consente di riprovare. Se la sorgente produce aggiornamenti
continui, si usa `streamAction` con uno stream o un flow di risultati.

```mermaid
sequenceDiagram
    actor U as Utente
    participant V as View / BaseScreen
    participant VM as ViewModel
    participant R as Repository
    U->>V: Tocca Aggiorna
    V->>VM: dispatch(RefreshRequested)
    VM-->>V: Stato con isLoading = true
    VM->>R: Carica la lista
    alt Successo
        R-->>VM: Dati
        VM-->>V: Nuovo stato con lista e loading spento
    else Errore
        R-->>VM: Errore
        VM-->>V: Stato di errore e FailureEffect
        V-->>U: Messaggio ed eventuale Riprova
    end
```

## Come funziona la navigazione

Una feature **dichiara** le schermate che offre; l’app **decide** come
collegarle; il router **esegue** lo spostamento.

| Pezzo | Cosa fa |
| --- | --- |
| `NavigationGraph` / `GraphNode` | La feature dichiara le sue route: percorso, contenuto, eventuale destinazione iniziale e sottorotte. |
| Coordinator | La feature espone una domanda come `getStartDestination()`. Lo shell implementa la risposta in `AppSplashCoordinator`, così Splash non importa la feature di destinazione. |
| `NavigationEffect` | Il ViewModel chiede un’azione come push, replace o pop. `BaseScreen` ascolta l’effetto e lo passa al `NavigationExecutor`. |
| Adapter | Nello shell (`lib/routing/go_router/`) converte i grafi in route di **go_router** e l’executor traduce gli effetti nelle operazioni sul back stack. |

**Perché c’è l’adapter?** Il grafo descrive una destinazione senza tipi del
router. Il ViewModel non usa un controller né un contesto di navigazione.
Così puoi testare che il ViewModel emetta la richiesta giusta senza avviare
il router, e cambiare la libreria di navigazione intervenendo nello shell.
Restano responsabilità dell’adapter la traduzione delle route, il back stack
e il modo in cui il router trasporta gli argomenti.

### Esempio: dalla Splash alla schermata iniziale

Il ViewModel chiede al coordinator la destinazione e chiama
`emitNavigation(NavigationEffect.go(destination))`.
Lo shell può rispondere con il segnaposto. L’effetto viene consumato una
volta: ridisegnare la Splash non ripete la navigazione.

```mermaid
sequenceDiagram
    participant VM as SplashViewModel
    participant C as AppSplashCoordinator
    participant B as BaseScreen
    participant E as NavigationExecutor
    participant R as go_router
    VM->>C: getStartDestination()
    C-->>VM: GraphNode della destinazione
    VM-->>B: NavigationEffect
    B->>E: execute(effect)
    E->>R: Aggiorna il back stack
```

Se due feature usano tipi diversi per gli argomenti della stessa transizione,
registra nello shell una conversione in `NavigationArgsRegistry`. Non serve
che la feature di partenza importi la feature di arrivo.

## Structure

```
casacrew/
├── lib/                       # app shell
│   ├── app/                   # CasacrewApp, providers, app_state/ (ThemeBloc, LanguageBloc)
│   ├── di/                    # app_injection.dart (composition root)
│   ├── l10n/                  # app_localizations.g.dart (generated delegate list)
│   └── routing/               # AppRouter, coordinators/, go_router/ adapter
├── tool/                      # generate_localizations.dart
└── packages/
    ├── casacrew_common/        # pure primitives (Result, Failure)
    ├── casacrew_core/          # MVI/Bloc base classes, DI, UI models
    ├── casacrew_domain/        # models + repository contracts  (RepoExample)
    ├── casacrew_data/          # repository implementations     (RepoExampleImpl)
    ├── casacrew_network/       # Dio + Retrofit clients         (ExampleApiClient)
    ├── casacrew_local/         # drift / SQLite persistence
    ├── casacrew_navigation/    # navigation contracts
    ├── casacrew_design_system/ # Casacrew* widgets + theme
    └── features/
        └── splash/                             # example feature (MVI/Bloc)
```

A screen sends an intent to its ViewModel, which updates the state observed by
the UI. When the ViewModel needs data, it calls a repository contract in
`domain`. Dependency injection provides the implementation from `data`, which
coordinates the API client in `network` and storage in `local`. The app shell
connects the feature graphs to go_router.

Start with [`packages/features/splash`](packages/features/splash/) to see the
structure of a feature. The example repository in `domain` and its implementation
in `data` show how to add application data.

## Commands

Dart pub workspace configured under `workspace:` in the root `pubspec.yaml`.

```bash
flutter pub get                              # resolve the whole workspace
dart run tool/generate_localizations.dart    # after adding/changing a package l10n
dart run build_runner build --workspace      # injectable / retrofit / json / drift
flutter analyze
flutter test                                 # inside a package that has test/
```

## Ambienti

`env/dev.json`, `env/staging.json` e `env/prod.json` contengono la
configurazione di ogni ambiente (`APP_ENV`, `API_BASE_URL`, …). Si sceglie alla
build, e nel codice si legge da `AppEnvironment` (package network):

```bash
flutter run --dart-define-from-file=env/dev.json
flutter build apk --dart-define-from-file=env/prod.json
```

In VS Code ci sono già le configurazioni dev, staging e prod. Per un nuovo
valore aggiungi la chiave nei tre file e una costante in `AppEnvironment`.

## Conventions

- Each screen = `Screen` (View) + `ViewModel` (`BaseViewModel`) + `State`
  (`UiState`) + `Intent` (`UiIntent`). The View only feeds input via `dispatch`;
  handlers are registered in `registerIntents()`.
- No `BuildContext` in ViewModels; UI text via `TextUiModel`.
- No exceptions in upper layers: return `Result<T>`; errors are `CasacrewError`.
- Side effects (navigation/dialogs/snackbars) as `UiEffect`s (`emitNavigation`, `FailureEffect`) on the `uiEvents` channel.
- Features never import `network`/`local` directly — always go through domain
  repositories.
# casa_crew
# casa_crew
