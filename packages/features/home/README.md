# Home

Feature `casacrew_home`: lo shell dopo il login con la navigazione principale
(bottom bar su mobile, sidebar su tablet/desktop) e le quattro tab.

| Tab     | Cartella                   | Stato                                                          |
| ------- | -------------------------- | -------------------------------------------------------------- |
| Recenti | `presentation/tab_recent/` | Bozze recenti collegate; Agenda, Team e Materiali da integrare |
| Team    | `presentation/tab_team/`   | Squadra e nove attività con scelta Modello / AI                |
| Studio  | `presentation/tab_studio/` | In corso, vedi sotto                                           |
| Bozze   | `presentation/tab_draft/`  | Fatto, vedi sotto                                              |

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
    ├── tab_team/          # Team: la squadra
    ├── tab_studio/        # Studio grafiche
    └── tab_draft/         # Bozze social local-first
```

## Recenti

TODO

## Team

La squadra del consulente: da uno a tre membri (Mia, Leo, Nico di default),
uno per ruolo. **Non sono agenti**: sono profili (nome, carattere) che danno
il tono ai testi. Non sono tre agenti AI separati: quando il
consulente sceglie AI, `crew-generate` usa ruolo, nome e carattere del membro
per produrre il testo. La chat libera di Platinotto è ancora da realizzare.

### Cosa vede il consulente

1. **Tab Team**: una card per ogni membro attivo, con le sue tre attività e la
   matita per modificarlo.
2. **Tap su un'attività** → schermata Attività (feature `crew`): sceglie
   l'immobile tra le sue bozze, scrive il nome del cliente se serve, il tono
   parte dal carattere del membro. Sceglie Modello o AI e preme
   "Prepara il testo" → testo modificabile, "Rigenera", "Copia". Cambiando
   tono un testo da modello si riscrive subito; con l'AI serve "Rigenera".
3. **Matita** → Modifica membro (feature `crew`): nome e carattere.

| Ruolo              | Attività                                                                            |
| ------------------ | ----------------------------------------------------------------------------------- |
| Marketing          | Annuncio immobiliare, Post social, Copione reel                                     |
| Assistente clienti | Prima risposta, Dopo la visita, Richiesta sul prezzo (nome cliente)                 |
| Assistente visite  | Scheda visita, Presentazione in 60 secondi, Domande per l'acquirente (nome cliente) |

### Dove sta il codice

| Cosa                                                                                         | Dove                                                            |
| -------------------------------------------------------------------------------------------- | --------------------------------------------------------------- |
| `CrewMember`, `CrewRole`, `Character`                                                        | `casacrew_domain/.../models/crew_member.dart`                   |
| `CrewTaskKind` (catalogo ruolo → attività, `needsClient`), `CrewTask` sealed + `CrewTask.of` | `casacrew_domain/.../models/crew_task.dart`                     |
| `TaskGenerator<T>`, `CrewTaskRunner`, `GeneratedText`                                        | `casacrew_domain/.../generators/`, `models/generated_text.dart` |
| `CrewRepository`                                                                             | contratto in domain, `CrewRepositoryImpl` in `casacrew_data`    |
| Generator da modello e AI, runner                                                            | `casacrew_data/lib/src/crew/`                                   |
| Tab Team (squadra)                                                                           | `home/.../tab_team/`                                            |
| Attività e Modifica membro                                                                   | `packages/features/crew/`                                       |

### Design pattern

- **Persona** (Parameter Object): `CrewMember` è un dato. Arriva ai generator
  come parametro; nome e carattere colorano il testo, non agiscono.
- **Command**: `CrewTask` sealed, un sottotipo per attività con tutti i dati
  per eseguirla (immobile come `PropertySubject`, tono, nome del cliente per i
  `ClientTask`). `CrewTask.of(kind, …)` è la Factory che crea quello giusto.
- **Strategy**: `TaskGenerator<T>` dice _come_ si produce il testo di un tipo
  di attività. Tutte le nove attività hanno un generator da modello e uno AI
  (`AiTaskGenerator`), con lo stesso contratto.
- **Template Method**: `TemplateTaskGenerator.generate` è fisso (dati
  dell'immobile in `PropertyFacts`, frasi del tono in `CrewVoice`), ogni
  attività scrive solo `compose`. I messaggi ai clienti
  (`ClientMessageGenerator`) fissano apertura e chiusura e scrivono il `body`.
- **Registry**: `CrewTaskRunnerImpl` tiene un generator da modello e uno AI
  per ogni `CrewTaskKind`. Se l'AI non risponde, usa il modello come ripiego.
  Un test controlla la copertura di tutte le attività.

### Navigazione tra home e crew

Il tab sta nella shell della home, le altre due schermate nella feature
`crew`. Le feature non si importano:

- `TeamViewModel` chiede le destinazioni a `HomeCoordinator`
  (`getCrewTaskDestination`, `getCrewMemberEditDestination`), implementato da
  `AppHomeCoordinator` nello shell.
- Gli argomenti partono come `TeamTaskArgs` / `TeamMemberArgs` (home) e
  arrivano come `CrewTaskArgs` / `CrewMemberArgs` (crew): li converte
  `NavigationArgsRegistry`, con le registrazioni in
  `AppRouter.registerNavigationArgs()`.

Le etichette di ruoli, caratmateri e attività stanno in tutte e due le feature
(`team*` in home, `crew*` in crew), perché le mostrano entrambe.

### Da fare

- [ ] Collegare la squadra alla tabella `crews` (`members` jsonb, una riga per
      utente): oggi `CrewRepositoryImpl` vive in memoria e riparte da Mia, Leo
      e Nico
- [x] AI per le nove attività del Team tramite `AiTaskGenerator` e
      `crew-generate`, con il modello come ripiego se l'AI non risponde
- [ ] Chat libera di Platinotto: la vecchia Edge Function `chat` dipende da
      tabelle eliminate e va riprogettata
- [ ] Salvare i testi nelle Bozze (nuovo caso di `DraftSubject`); poi
      "Materiali del team" in Recenti li legge da lì
- [ ] Mockup in `schermate/team/`: sono del vecchio flusso, da sostituire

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
