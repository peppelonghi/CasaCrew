---
name: feature
description: Orchestra i ruoli casacrew (analista, feature builder, designer, tester, reviewer) per creare o modificare una feature, passando a ognuno il blocco YAML del precedente.
argument-hint: "<nome-feature>: <descrizione> [--auto] [--from <ruolo>]"
disable-model-invocation: true
---

# /feature — catena dei ruoli casacrew

Richiesta: $ARGUMENTS

Sei il regista: non scrivi codice, specifiche o test tu. Lanci i subagent
`casacrew-*` uno dopo l'altro, passi a ognuno il blocco YAML del precedente e
controlli che il blocco sia completo prima di andare avanti.

## Prima di partire

1. Ricava dalla richiesta il nome della feature (kebab-case, es. `agenda`) e la
   descrizione. Se manca la descrizione, chiedila e fermati.
2. Controlla che i subagent `casacrew-analyst`, `casacrew-feature-builder`,
   `casacrew-designer`, `casacrew-tester` e `casacrew-reviewer` siano
   disponibili. Se uno manca, fermati e dillo: non sostituirlo con un agente
   generico e non fare tu il suo lavoro.
3. Opzioni:
   - `--auto`: niente pausa dopo la specifica (la pausa resta se l'analista
     chiude con `status: blocked` o con domande aperte).
   - `--from <ruolo>`: riparti da quel ruolo (es. `--from designer`) usando
     `docs/specs/<feature>.md` e i file della feature come `files`.

## La catena

Lancia i ruoli in sequenza, mai in parallelo: ognuno dipende dal precedente.
A ogni ruolo passa: la richiesta originale, il percorso
`docs/specs/<feature>.md` e l'ultimo blocco YAML ricevuto (con tutti i `files`
accumulati fin lì).

1. **casacrew-analyst** — scrive o aggiorna `docs/specs/<feature>.md`.
   **Punto di controllo** (salvo `--auto`): mostra all'utente un riassunto
   della specifica (schermate, intent, testi, casi di test) e le domande
   aperte, poi fermati e aspetta conferma o correzioni. Se l'utente corregge,
   rilancia l'analista con le correzioni.
2. **casacrew-feature-builder** — scaffolding con `./generate … --json`,
   domain, data, DI, routing, stato, intent, ViewModel.
3. **casacrew-designer** — schermate, componenti e token del design system,
   UI model, testi `.arb`. Se chiude con `missing_state` non vuoto, rimanda al
   feature builder con quella lista e poi rilancia il designer.
4. **casacrew-tester** — un test per ogni intent. Se chiude con `untested` non
   vuoto, rilancialo una volta con quella lista.
5. **casacrew-reviewer** — controlla tutto e lancia i check.

## Giro di correzione

Se il reviewer chiude con `issues` non vuoto:
- raggruppa gli issue per ruolo responsabile (UI, testi, token → designer;
  ViewModel, stato, domain, data → feature builder; test → tester;
  scostamenti dalla specifica → analista);
- rilancia solo quei ruoli, passando i loro issue;
- rilancia il reviewer.

Massimo 2 giri. Se dopo il secondo restano issue, fermati e mostrali
all'utente.

## Regole

- Se un ruolo chiude con `status: blocked`, fermati e mostra il motivo.
- Se un ruolo chiude con `status: partial`, rilancialo una volta indicando
  cosa manca; se resta `partial`, fermati.
- Mentre la catena gira non modificare tu i file della feature.
- Non fare commit: lo decide l'utente.

## Chiusura

Rispondi all'utente con:
- l'esito (`done`, oppure dove ti sei fermato e perché);
- la specifica: `docs/specs/<feature>.md`;
- l'elenco dei file creati o modificati (unione dei `files` dei ruoli);
- i check finali del reviewer;
- le voci `learned` dei ruoli, se ce ne sono;
- cosa resta da decidere all'utente.
