# Casacrew — istruzioni per gli agenti

## Prima di toccare il codice

Scegli il ruolo dal tipo di lavoro e leggi il suo file e la sua memoria prima di
iniziare. Valgono anche se lavori senza subagent: in quel caso applichi tu le
regole del ruolo e chiudi con il suo blocco YAML.

| Lavoro | Leggi prima |
|---|---|
| Analisi di una richiesta, specifica | `docs/agents/analyst.md` + `docs/agents/memory/analyst.md` |
| Domain, data, DI, routing, stato, intent, ViewModel | `docs/agents/feature-builder.md` + `docs/agents/memory/feature-builder.md` |
| UI: schermate, componenti, token, tema, testi `.arb` | `docs/agents/designer.md` + `docs/agents/memory/designer.md` |
| Test dei ViewModel | `docs/agents/tester.md` + `docs/agents/memory/tester.md` |
| Revisione prima di commit o PR | `docs/agents/reviewer.md` + `docs/agents/memory/reviewer.md` |

Un lavoro che tocca più livelli segue i ruoli nell'ordine analista → feature
builder → designer → tester → reviewer. Prima di dire che hai finito lancia i
check della sezione *Comandi*. In Claude Code la catena intera si lancia con
`/feature <nome>: <descrizione>` (`.claude/skills/feature/SKILL.md`).

Progetto Flutter (pub workspace) generato da Stackloom. Architettura e package:
vedi `README.md`. Scaffolding: `./generate feature|screen|repository` (dagli agenti sempre con `--json`). Su Windows: `generate.bat`, stessi argomenti.

Valori che cambiano per ambiente (URL, chiavi, flag): in `env/<ambiente>.json`
e letti da `AppEnvironment`, mai scritti nel codice (vedi *Ambienti* in
`README.md`).

## Eccezione: modulo assistant

Di regola domain e data stanno in `casacrew_domain` / `casacrew_data`.
`packages/features/assistant/` è l'eccezione: Platinotto, il Team e l'AI sul
dispositivo hanno domain, data, presentation e plugin nativo (`native/`) nel
modulo, perché è autonomo e nessun'altra feature lo usa. In `casacrew_domain`
resta solo il contratto letto da altre feature (`CrewMember`, `CrewRole`,
`Character`, `CrewTaskKind`, `CrewRepository`). Nessuna feature importa il
modulo: lo collega la app tramite i coordinator. Dettagli nel suo README.

## Ruoli

Analista, feature builder, designer, tester e reviewer: ambiti e regole in
`docs/agents/`. Le specifiche delle feature stanno in `docs/specs/`.
Valgono per qualsiasi assistente AI (chi supporta agenti separati li trova anche
nel proprio formato) e per chi lavora senza AI. Le regole verificabili in
automatico sono test di architettura nel test-utils (vedi *Comandi*).

## Test

**Package `casacrew_test_utils`** — riesporta
`flutter_test`, `mocktail` e `fake_async` e contiene la base dei test. Ogni
package lo usa solo come dev_dependency:

```yaml
dev_dependencies:
  casacrew_test_utils:
    path: ../../casacrew_test_utils
```

e nei test importa solo
`package:casacrew_test_utils/casacrew_test_utils.dart`,
senza ridichiarare `mocktail` o altre librerie di test.

**`BaseTest`** — base di ogni test (repository, use case, mapper).
- La sottoclasse prepara mock e stub in `setUpEach()` e dichiara i test in
  `tests()`; il file termina con `void main() => MioTest().run();`.
- Dopo ogni test azzera lo stato di mocktail (`resetMocktailState`).
- `await pump()` fa girare la coda degli eventi: gli handler asincroni dei
  ViewModel arrivano in fondo.

**`ViewModelTest<VM>`** (estende `BaseTest`) — la sottoclasse implementa solo
`createViewModel()` e usa `vm`. `vm` è lazy: nasce al primo uso, dopo gli stub di
`setUpEach()`; `pump()` lo crea se serve e fa girare l'intent lanciato dal
costruttore. Ogni test ha un ViewModel nuovo, chiuso a fine test.

```dart
class MockBoatRepository extends Mock implements BoatRepository {}

class FleetViewModelTest extends ViewModelTest<FleetViewModel> {
  late MockBoatRepository repository;
  late MockConnectivityService connectivity;

  @override
  void setUpEach() {
    repository = MockBoatRepository();
    connectivity = MockConnectivityService();
    when(() => connectivity.hasConnection()).thenAnswer((_) async => true);
    when(() => repository.refreshBoats()).thenAnswer((_) async => const Success(null));
  }

  @override
  FleetViewModel createViewModel() => FleetViewModel(repository, connectivity);

  @override
  void tests() {
    test('InitFleet aggiorna la flotta', () async {
      await pump();
      verify(() => repository.refreshBoats()).called(1);
    });
  }
}

void main() => FleetViewModelTest().run();
```

Per i ritardi (`Future.delayed`) usa `fakeAsync((async) { ... async.elapse(...); })`
e chiudi il ViewModel nella zona: `vm.close(); async.flushMicrotasks();`
(esempio: `packages/features/splash/test/...`).

**Regole**
- Ogni intent nuovo ha il suo test nel `<nome>_viewmodel_test.dart` della
  schermata (`test/` della feature, stesso percorso di `lib/`).
  `./generate feature` e `./generate screen` creano il file con un caso
  d'esempio sull'intent iniziale.
- Mock (mocktail: `class MockX extends Mock implements X {}`) per i
  collaboratori semplici: repository, data source, reader. Niente classi fake
  scritte a mano per questi.
- I modelli di dominio sono sempre oggetti veri, mai mock. I use case si testano
  veri, con i repository mockati.
- Fake a stato solo quando il collaboratore ha logica propria (es. un server o
  un DB simulato nei test di `data`).
- `verify(...).called(n)` / `verifyNever(...)` solo quando la chiamata è il
  comportamento da provare (es. "con dati non validi non salva"). Per il resto si
  controlla lo stato finale (`vm.state`) o gli effetti (`vm.uiEvents`).
- Mai `resetMocktailState()` o chiusura del ViewModel a mano fuori da
  `fakeAsync`: li fa la base.

**Comandi**

```bash
cd packages/features/<nome> && flutter test   # una feature
cd packages/casacrew_test_utils && flutter test   # check di architettura
```
