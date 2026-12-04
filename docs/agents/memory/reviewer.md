# Memoria — Reviewer

Lezioni e convenzioni di casacrew imparate lavorando, valide per le prossime volte.
La aggiorna il ruolo stesso a fine lavoro; puoi correggerla o cancellarla a mano.
Non è un diario: cosa è stato fatto sta in git, nelle specifiche e nei blocchi di consegna.
Una voce per riga, generale. Massimo 50 righe: oltre, compatta le voci simili.


- Nelle schermate anche la scelta del testo in base allo stato (es. messaggio di vuoto/errore dentro uno `switch` su `status`) è traduzione di valori: va nei UI model in `uimodel/`, con test.
- Il check di architettura copre misure, vincoli e costanti `double` scritte a mano nelle feature; se un valore serve davvero, va aggiunto come token in `CasacrewSpacing`/`CrewBreakpoints` o come costante del componente nel design system.
- Per capire se issue di `flutter analyze` sono preesistenti senza toccare il working tree: `git archive HEAD | tar -x -C <scratchpad>`, `flutter pub get --offline` lì e confronta l'elenco file:riga.
- `architecture_test.dart` e i file dei ruoli sono generati da Stackloom: se il diff li modifica, segnala che le regole aggiunte vanno riportate anche nel generatore, o si perdono alla rigenerazione.
- Mockup HTML e cartelle di screenshot dentro `packages/features/*/` non sono codice: se compaiono nel diff, segnala che non vanno committati lì.
