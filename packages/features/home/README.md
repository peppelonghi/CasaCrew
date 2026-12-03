# Home

Feature `casacrew_home`: lo shell dopo il login con la navigazione principale
(bottom bar su mobile, sidebar su tablet/desktop) e le quattro tab.

| Tab | Cartella | Stato |
| --- | --- | --- |
| Recenti | `presentation/tab_recent/` | Bozze recenti collegate; Agenda, Team e Materiali da integrare |
| Team | `presentation/tab_team/` | TODO |
| Studio | `presentation/tab_studio/` | In corso, vedi sotto |
| Bozze | `presentation/tab_draft/` | Fatto, vedi sotto |

Il menu **Altro** (`home_shell/`) apre Agenda, Materiali, Galleria, Admin ed
esegue il logout. TODO: le destinazioni.

## Struttura

```
lib/src/
├── di/                    # injection della feature
├── routing/               # HomeCoordinator, rami della bottom bar
└── presentation/
    ├── home_shell/        # shell, navigazione, menu Altro
    ├── tab_recent/         # tab Recenti
    ├── tab_team/
    ├── tab_studio/        # Studio grafiche
    └── tab_draft/         # Bozze social local-first
```

## Recenti

TODO

## Team

TODO

## Studio

Crea la grafica di un immobile: dati dell'annuncio, template e firma
dell'agente, anteprima ed export. Il disegno sta in `casacrew_graphics`
(template come widget Flutter renderizzati fuori schermo); i template
arrivano da `GraphicTemplateRepository`, l'import da `ListingImportRepository`.

Tre sezioni (`StudioSection`):

- **Immobile**: link RE/MAX da importare oppure foto e dati a mano.
- **Template e post**: modello grafico, tipo di post, formato e inquadratura.
- **La tua firma**: nome, qualifica, contatto, ritratto e logo.

### Fatto

- [x] Import da link RE/MAX con avvisi sui dati mancanti, "Apri annuncio" e
      "Aggiorna foto dal link"; le risposte vecchie vengono scartate
      (`importRequestId`)
- [x] Dati di prova ("Prova con Carla", "Prova con dati dimostrativi")
- [x] Campi immobile: titolo, contratto, città, zona, m², locali, bagni, prezzo
      con periodo, classe energetica, riferimento
- [x] Foto di copertina dal file picker
- [x] Template dal repository, con "Riprova" se il caricamento fallisce; i
      layout non ancora disegnabili compaiono come "In arrivo"
- [x] Tipo di post: Appena messo in vendita, Open House (data e orari),
      Venduto in XX giorni
- [x] Formati verticale 1080×1350, quadrato 1080×1080, storia 1080×1920
- [x] Inquadratura X/Y, mostra prezzo, mostra superficie/locali/bagni
- [x] Prezzo nascosto nella grafica per i post "Venduto"
- [x] Firma: nome, qualifica, contatto, ritratto con scala e posizione, logo,
      sfondo scuro per logo chiaro, ripristino firma di esempio
- [x] Anteprima ed export PNG/JPG (`GraphicExporter`)
- [x] Foglio "Prepara post social" con didascalia generata
- [x] Validazione del post (`PostSettings.validate`) con blocco export e rimando a "Template e post"
- [x] Validazione dei numeri (m², prezzo > 0; locali e bagni interi > 0) nei campi e al blocco export
- [x] Lunghezze massime sui campi Studio (zona 110, m² 10, locali/bagni 3, prezzo 16, classe energetica 20, riferimento 50, nome/qualifica firma 55, contatto 80, giorni venduto 4)
- [x] Limiti sui file nel picker (solo JPG, PNG e WebP; foto immobile e logo max 12 MB, ritratto max 20 MB)
- [x] Avviso risoluzione foto (mostra i px e avvisa se viene ingrandita nel formato scelto)
- [x] Copia i dati per il post negli appunti (`StudioCopyPostDataRequested`) con snackbar di conferma
- [x] Didascalia completa (data/orari Open House, firma con nome e contatto, prezzo omesso per "Venduto")
- [x] Salva in bozze (`DraftRepository.create` / `update`) sia dall'anteprima che dal foglio "Prepara post social"

### Da fare rispetto alla vecchia app

- [ ] **Le mie bozze social**: il link non porta alla tab Bozze
- [ ] **Salvataggio firma e ultima bozza** nell'archivio personale
      (lo dice il testo in fondo alla firma, ma oggi resta tutto in memoria)
- [ ] **"Usa questo immobile anche negli altri servizi"**: lo switch cambia
      solo lo stato, non sincronizza l'immobile del team

## Bozze

Pagina "Social e bozze" (`tab_draft/`), collegata a `DraftRepository` (local-first su Drift + Supabase):

- [x] Testata, card account (nessuno, uno solo o entrambi collegati)
- [x] Elenco bozze da `DraftRepository.watchAll()` (caricamento, vuoto, errore, lista mobile e griglia desktop a 2 colonne)
- [x] Pull-to-refresh, "Riprova" e "Crea una grafica" verso Studio
- [x] Azioni su `CrewDraftCard`: Modifica (riapre la bozza in Studio via `InitStudio(draft: ...)` e salva in `update`) ed Elimina (`CrewDialog` di conferma → `DraftRepository.delete`)
- [ ] Collegamento account social Meta (Instagram / Facebook)

## Test

```bash
cd packages/features/home && flutter test
```
