# Casa Crew

App per consulenti immobiliari: ogni agente dell'agenzia lavora con il suo
assistente (Platinotto), il calendario e lo studio grafiche per gli annunci.
Rifacimento in Flutter della vecchia web app Casa Crew Platinum.

Nel Team, Mia, Leo e Nico sono profili configurabili (ruolo, nome e carattere),
non agenti AI separati. Le nove attività del Team possono già produrre testi
con un modello di frasi oppure con Gemini tramite `write-property-text`, usando i dati
di una bozza social. La chat libera di Platinotto è ancora da realizzare; la
vecchia Edge Function `chat` non funziona con lo schema attuale.

- **Client:** Flutter — iOS, Android e Web dallo stesso codice
- **Backend:** Supabase (Auth, database, storage), progetti separati per staging e prod
- **Accesso:** registrazione solo su invito, login con Google
- **Ruoli:** `owner`, `manager`, `agent`

Architettura: monorepo multi-package (shell sottile + package a strati),
presentation MVI con ViewModel Bloc, DI modulare (injectable sopra get_it),
grafi di navigazione indipendenti dal router + coordinator per feature
(adapter go_router nello shell) e design system proprio.

## Platinotto (da realizzare)

Platinotto sarà l'interfaccia conversazionale alle attività già disponibili
nel Team. Il consulente scrive una richiesta o la detta; Platinotto non chiede
di scegliere o nominare un membro del Team e non annuncia affidamenti interni.
La funzione è bloccata senza connessione. La voce, se abilitata, viene prima
trascritta: testo scritto e trascrizione seguono lo stesso flusso.

1. Un piccolo interprete locale confronta la richiesta con il catalogo
   `CrewTaskKind`. Riconosce solo i casi inequivocabili e tiene conto di
   negazioni, richieste multiple e contesto della conversazione.
2. Se emergono più attività plausibili, Platinotto mostra quelle pertinenti
   come opzioni: il consulente sceglie senza una chiamata AI. I dati già chiari
   nella richiesta restano disponibili per il passo successivo.
3. Se l'interprete non trova un'attività attendibile, l'AI è il fallback per
   interpretare la richiesta libera o chiedere un chiarimento. La sua proposta
   viene verificata rispetto ai task e ai dati effettivamente disponibili;
   non esegue azioni solo perché le ha suggerite il modello.
4. Una volta scelti attività, immobile ed eventuali dati richiesti (per
   esempio il nome del cliente), Platinotto riusa `CrewTask.of` e
   `CrewTaskRunner`. La generazione del testo resta distinta
   dall'interpretazione e usa i generator da modello o AI già presenti.

L'app non invia richieste a ogni parola digitata, evita invii duplicati e
applica sul server limiti d'uso prima delle chiamate a pagamento. L'interprete
locale non sostituisce la chat libera: evita la chiamata AI per scegliere
un'attività quando la richiesta è già chiara. Questa sezione descrive il
comportamento previsto; la chat di Platinotto non è ancora implementata.

## Documentazione

| Argomento | Dove |
| --- | --- |
| Schermate: View, ViewModel, stato ed effetti (MVI) | [`docs/MVI.md`](docs/MVI.md) |
| Navigazione: grafi, coordinator, go_router | [`docs/NAVIGAZIONE.md`](docs/NAVIGAZIONE.md) |
| Local-first: dati sul dispositivo, sync con Supabase, quando parte, un database per utente | [`docs/SYNC.md`](docs/SYNC.md) |
| Backend: tabelle, regole, migration | [`supabase/README.md`](supabase/README.md) |
| Design system: componenti, colori, tipografia | [`packages/casacrew_design_system/docs/design-system.md`](packages/casacrew_design_system/docs/design-system.md) |
| Login con Google e inviti | [`packages/features/sign_in/README.md`](packages/features/sign_in/README.md) |
| Home e Studio grafiche (stato rispetto alla vecchia app) | [`packages/features/home/README.md`](packages/features/home/README.md) |
| Platinotto e Team: assistente, attività, testi, Gemini Nano | [`packages/features/assistant/README.md`](packages/features/assistant/README.md) |
| Grafiche: template, anteprima, export | [`packages/casacrew_graphics/README.md`](packages/casacrew_graphics/README.md) |
| Agenti AI, ruoli, test | [`AGENTS.md`](AGENTS.md), [`docs/agents/`](docs/agents/) |
| Specifiche delle feature | [`docs/specs/`](docs/specs/) |

## Struttura

```
casacrew/
├── lib/                          # shell dell'app
│   ├── app/                      # CasacrewApp, providers, app_state/ (ThemeBloc, LanguageBloc)
│   ├── di/                       # app_injection.dart (composition root)
│   ├── l10n/                     # app_localizations.g.dart (delegate generati)
│   └── routing/                  # AppRouter, coordinators/, adapter go_router/
├── env/                          # dev.json, staging.json, prod.json
├── tool/                         # localizzazioni, DB web, generatore
└── packages/
    ├── casacrew_common/          # primitive pure (Result, Failure)
    ├── casacrew_core/            # base MVI/Bloc, DI, UI model
    ├── casacrew_domain/          # modelli + contratti dei repository
    ├── casacrew_data/            # implementazioni dei repository
    ├── casacrew_network/         # accesso remoto (Supabase), AppEnvironment
    ├── casacrew_local/           # persistenza Drift / SQLite (un database per utente)
    ├── casacrew_navigation/      # contratti di navigazione
    ├── casacrew_design_system/   # widget Casacrew* + tema (stile glass)
    ├── casacrew_graphics/        # template grafici renderizzati per l'export
    ├── casacrew_test_utils/      # base dei test e check di architettura
    └── features/
        ├── splash/
        ├── sign_in/              # invito + Google
        ├── home/
        ├── platinotto/           # Platinotto + Team + AI sul dispositivo (modulo con domain/data propri)
        └── debug/
```

Una schermata invia un intent al suo ViewModel, che aggiorna lo stato
osservato dalla UI. Quando servono dati, il ViewModel chiama un contratto
repository in `domain`. La DI fornisce l’implementazione da `data`, che
coordina l’accesso remoto in `network` e lo storage in `local`. Lo shell
collega i grafi delle feature a go_router.

I dati sono **local-first**: l'app legge e scrive sul database del
dispositivo (Drift, un file per utente) e `SyncScheduler` li allinea con
Supabase da solo: quando l'accesso è verificato (login o controllo
dell'invito all'avvio), quando l'app torna in primo piano e quando torna la
rete. `main.dart` lo avvia con `SyncRepository.start()`. Dettagli e
diagrammi: [`docs/SYNC.md`](docs/SYNC.md).

## Comandi

Pub workspace configurato sotto `workspace:` nel `pubspec.yaml` di root.

```bash
flutter pub get                              # risolve tutto il workspace
dart run tool/generate_localizations.dart    # dopo aver aggiunto/modificato le l10n di un package
dart run build_runner build --workspace      # injectable / json / drift
flutter analyze
flutter test                                 # dentro un package che ha test/
```

Scaffolding: `./generate feature|screen|repository <nome>` (su Windows
`generate.bat`).

## Ambienti

`env/dev.json`, `env/staging.json` e `env/prod.json` contengono la
configurazione di ogni ambiente (`APP_ENV`, URL e chiavi Supabase, …). Si
sceglie alla build, e nel codice si legge da `AppEnvironment` (package network):

```bash
flutter run --dart-define-from-file=env/dev.json
flutter build apk --dart-define-from-file=env/prod.json
```

In VS Code ci sono già le configurazioni dev, staging e prod. Per un nuovo
valore aggiungi la chiave nei tre file e una costante in `AppEnvironment`.

## Convenzioni

- Ogni schermata = `Screen` (View) + `ViewModel` (`BaseViewModel`) + `State`
  (`UiState`) + `Intent` (`UiIntent`). La View passa l’input solo con
  `dispatch`; gli handler si registrano in `registerIntents()`.
- Nelle schermate si usano sempre i componenti del design system.
- Niente `BuildContext` nei ViewModel; testi UI tramite `TextUiModel`.
- Niente eccezioni negli strati alti: si ritorna `Result<T>`; gli errori sono
  `CasacrewError`.
- Side effect (navigazione/dialog/snackbar) come `UiEffect` (`emitNavigation`,
  `FailureEffect`) sul canale `uiEvents`.
- Le feature non importano mai `network`/`local` direttamente: passano sempre
  dai repository di `domain`.

## Database su Flutter Web

Ogni utente ha il suo database sul dispositivo: `casacrew_<userId>`. Il
target Web usa `web/sqlite3.wasm` e `web/drift_worker.js`. Dopo un
aggiornamento di Drift o SQLite, esegui `flutter pub get` e
`dart tool/setup_web_database.dart` dalla root.
In produzione, il server deve servire `sqlite3.wasm` con il tipo MIME
`application/wasm`.
