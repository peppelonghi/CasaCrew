# Memoria — Designer

Lezioni e convenzioni di casacrew imparate lavorando, valide per le prossime volte.
La aggiorna il ruolo stesso a fine lavoro; puoi correggerla o cancellarla a mano.
Non è un diario: cosa è stato fatto sta in git, nelle specifiche e nei blocchi di consegna.
Una voce per riga, generale. Massimo 50 righe: oltre, compatta le voci simili.


- Misure di layout (gap, larghezze, maxWidth, size) vanno in token: `CasacrewSpacing`, `CrewBreakpoints` o costante del componente (es. `CrewIconButton.compactSize`). Il check di architettura le blocca, anche come `static const double` locali.
- I file dei ruoli (`docs/agents/*.md`, `.claude/`, `.gemini/`, `.codex/` agents) e `architecture_test.dart` sono generati da Stackloom: le modifiche locali si perdono se si rigenera. La memoria resta.
- Il riferimento visivo è il canvas pubblicato "Casa Crew Glass · Design system" (`project/*.dc.html`, `project/crew.css`); i mockup HTML locali in `packages/features/*/` possono essere versioni vecchie.
- Componente nuovo nel design system: aggiungilo anche alla lista Widget di `packages/casacrew_design_system/docs/design-system.md`.
- Testi/kind scelti in base allo status (loading, empty, error, lista): mappali in `uimodel/` in una sealed class di UI model (stato con `CrewStateKind`, messaggio e retry opzionale; lista con notice opzionale); il widget fa solo lo switch sul tipo per scegliere il widget.
- Opzioni da un enum (es. scelta del tipo di lavoro): etichetta e icona come estensione sull'enum in `uimodel/` e ciclo su `Enum.values` nel widget, niente righe scritte a mano per ogni valore.
- Layout responsive in `BaseScreen`: mai flag booleani (`wide: true` / `isWide`); usa layout dedicati in `screen/layouts/` (`<nome>_compact_layout.dart` e `<nome>_expanded_layout.dart`) con struttura condivisa in `screen/widgets/` (come `tab_recent` e `tab_draft`) e verifica sempre con widget test tutti i breakpoint (`compact`, `compactLandscape`, `medium`, `expanded`).
