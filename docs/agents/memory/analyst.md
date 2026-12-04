# Memoria — Analista

Lezioni e convenzioni di casacrew imparate lavorando, valide per le prossime volte.
La aggiorna il ruolo stesso a fine lavoro; puoi correggerla o cancellarla a mano.
Non è un diario: cosa è stato fatto sta in git, nelle specifiche e nei blocchi di consegna.
Una voce per riga, generale. Massimo 50 righe: oltre, compatta le voci simili.

- Mockup HTML della home: `packages/features/home/*.html` e `schermate/<tab>/{mobile,desktop}/NN_<stato>.html`; senza Bash estrai i testi con Grep `>\s*[^<>\s][^<>]{1,200}<` (-o) e la struttura con `class="..."`, mai lettura intera (immagini inline).
- Il domain non ha use case: i ViewModel chiamano i repository direttamente; proponi un use case solo se c'è logica da condividere.
- Una bozza salvata si apre sempre in `draftDetailNode`, mai nello Studio, anche se il mockup punta allo Studio.
- Sezioni con dati non ancora disponibili (correzione utente): prima UI completa in tutti gli stati + contratti di repository con stub e DI, integrazione reale in una fase successiva; non ordinare le fasi per "dati esistenti prima".
- Destinazioni senza schermata (menu Altro: Agenda, Materiali, ecc.): non inventarle, proponi placeholder `MessageEvent` e segnala la scelta all'utente.
- Un handler con `emit.forEach` resta bloccato finché lo stream vive: i caricamenti paralleli vanno in un intent separato.

