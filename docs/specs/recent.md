# Recenti (tab home) — specifica

> Scritta dall'analista (vedi `docs/agents/analyst.md`). È il punto di partenza di feature builder, designer, tester e reviewer.
> Riferimenti di design: `packages/features/home/recenti.html`, `recenti_desktop.html`, `schermate/recenti/{mobile,desktop}/01_lavori … 05_nuovo-lavoro.html`.

## Obiettivo

La tab Recenti diventa la "plancia" del design: prossimo impegno in agenda, lavori per tipo con filtro, la squadra, i materiali del team e l'ingresso a Guide e Lab, su mobile e desktop.
In questa fase ogni sezione nuova è completa nei suoi stati (vuoto, caricamento, errore, con dati) ma collegata a repository **stub**: il collegamento reale dopo sarà solo implementazione del repository.

**Fuori ambito:**
- integrazione reale con Google Calendar (OAuth, lettura eventi) e qualsiasi dato vero di agenda, squadra, materiali, guide;
- schermate di destinazione che non esistono: Agenda, Materiali, Guide e Lab (oggi placeholder "In arrivo");
- riga brand "CASA CREW · Platinum" e pulsante "Personalizza aspetto" in cima al design (appartengono allo shell, vedi domande);
- tab Team (`tab_team/`) vera e propria: qui si riusa solo il contratto della squadra.

## Stato attuale nel codice (verificato)

| Sezione del design | Nel codice | Dati |
|---|---|---|
| Testata "Riprendiamo da qui." + Nuovo lavoro | `tab_recent/screen/sections/recent_header_section.dart`, chooser in `widgets/recent_content.dart` | ok; manca la terza opzione "Un'attività con il team" |
| IL PROSSIMO IMPEGNO / LA TUA GIORNATA | assente. Solo voce "Agenda" nel menu Altro (`home_shell/event/home_shell_event.dart` `HomeMoreDestination.agenda`, nessuna destinazione in `home_shell_viewmodel.dart`) e demo statiche in `features/debug/.../debug_screen.dart` (`CrewHighlightCard`, `CrewErrorState`) | nessun repository; `supabase/README.md`: Google Calendar si legge dall'app, niente token nel DB |
| Filtri Tutti/Grafiche/Contenuti + card per tipo | assente: oggi griglia featured + 4 tile (`recent_works_section.dart`, `CrewRecentWorkTile`) | **esistono**: `DraftRepository.watchAll()`, `Draft.kind` (`property`/`topic`), `PropertySubject` (zona, città, m², locali, prezzo) |
| La tua squadra (Mia, Leo, Nico) + Gestisci il team | assente; `tab_team/` è un TODO (solo `CrewHomeHeader`) | nessun modello né repository; i tre collaboratori compaiono anche nel design di `team.html` (ruoli AI: Marketing, Assistente clienti, Assistente visite) |
| Materiali del team + Vedi tutti | assente; voce "Materiali" nel menu Altro senza destinazione | nessun modello né repository |
| Un passo alla volta → Guide e Lab | assente ovunque | nessun dato: card statica |

Componenti DS già disponibili per il designer: `CrewGlass`, `CrewHighlightCard`, `CrewSegmentedControl`, `CrewListPanel`, `CrewListRow`, `CrewAvatar`, `CrewStatusChip`, `CrewActionCard`, `CrewStateView`, `CrewLoading`, `CrewErrorState`, `CrewInlineNotice`, `CrewButton`, `CrewRecentWorkTile`.

## Feature e schermate

- Feature: `home` (esistente, package `casacrew_home`)
- Schermata: `tab_recent` (esistente, `packages/features/home/lib/src/presentation/tab_recent/`). Nessuna schermata nuova.
- Layout: `recent_compact_layout.dart` (mobile) e `recent_expanded_layout.dart` (web/tablet), composizione condivisa in `widgets/recent_content.dart`.

### Composizione e layout

Ordine delle sezioni (uguale su mobile e desktop): testata → agenda → lavori recenti (titolo + filtro + card) → la tua squadra → materiali del team → guide e lab.

| Sezione | Mobile (compact) | Desktop (expanded) |
|---|---|---|
| Testata | colonna, pulsante a tutta larghezza | riga, pulsante largo `CrewBreakpoints.headerActionWidth` (180 nel design) |
| Agenda | card vetro: icona tonda, testo, azioni sotto il testo rientrate | card vetro su una riga, azioni a destra |
| Lavori | titolo sopra al filtro; card in colonna: grande "Grafica immobiliare" (h 360), poi le due mini | titolo e filtro (larghezza ~320) sulla stessa riga; griglia 1.55fr / 1fr: grande a sinistra, due mini impilate a destra |
| Squadra | elenco verticale di righe persona | griglia di 3 colonne |
| Materiali | pannello con righe separate da divisore | idem, a piena larghezza |
| Guide e Lab | card vetro, azione sotto il testo | card vetro su una riga, azione a destra |

Valori di spaziatura e raggio: token `CasacrewSpacing` / `CasacrewRadius`; eventuali larghezze nuove (filtro 320) in `CrewBreakpoints`, non letterali.

### `tab_recent`

| | |
|---|---|
| Stato | `RecentData` (esteso), vedi sotto |
| Intent | `InitRecent` (iniziale) + elenco sotto |
| UiEffect | `NavigationEffect` (esistente), `MessageEvent` (esistente, `casacrew_core`) per "In arrivo" e per il collegamento calendario non riuscito |
| Navigazione | vedi tabella *Navigazione* |

**Campi dello stato** (`uimodel/recent_state.dart`, `RecentData`):

| Campo | Tipo | Significato |
|---|---|---|
| `status` | `RecentStatus` (esistente: loading, empty, list, error) | stato dei lavori |
| `drafts` | `List<Draft>` | tutte le bozze da `watchAll()`, dalla più recente. **Sostituisce** `featured` / `others` (le card per tipo servono l'ultima bozza di ciascun tipo, che può stare oltre le prime 5) |
| `filter` | `RecentWorkFilter` (nuovo enum: `all`, `graphics`, `contents`) | filtro selezionato, default `all` |
| `agenda` | `RecentAgendaStatus` (nuovo enum: `loading`, `notConnected`, `upcoming`, `noUpcoming`, `error`) | stato della card agenda, default `loading` |
| `nextEvent` | `CalendarEvent?` | presente solo con `upcoming` |
| `crewStatus` | `RecentSectionStatus` (nuovo enum: `loading`, `empty`, `list`, `error`) | stato della squadra |
| `crew` | `List<CrewMember>` | collaboratori nell'ordine del repository |
| `materialsStatus` | `RecentSectionStatus` | stato dei materiali |
| `materials` | `List<Draft>` | ultimi testi del team (bozze di tipo testo del team), max `RecentViewModel.materialsLimit` = 3 |

Getter derivati (in `RecentData`, testabili senza UI): `latestProperty` (prima bozza `DraftKind.property`), `latestTopic` (prima `DraftKind.topic`), `latestOther` (prima bozza non già usata nelle due card precedenti), `filteredDrafts` (per `graphics`/`contents`).

**UiModel** (`uimodel/recent_ui_models.dart`, a cura del designer, tutti gli stati):
- `RecentAgendaUiModel` sealed: `Loading`, `NotConnected`, `Upcoming` (giorno: "Oggi"/"Domani"/data, ora inizio · titolo, "Fino alle …" · luogo, origine "Google Calendar · <calendario>"), `NoUpcoming`, `Error` (con Riprova). Il mapper riceve `DateTime now` come parametro (testabile, niente `DateTime.now()` nel mapper).
- `RecentWorksUiModel`: esistente, esteso con `RecentTypedCardsUiModel` (filtro `all`: tre card, ciascuna piena o vuota) e lista per tipo (filtri `graphics`/`contents`, riusa featured + tile esistenti). Loading ed errore restano `RecentWorksStateUiModel` (un solo messaggio al posto delle tre card, come nel design).
- Card piene: "Grafica immobiliare" (badge tipo + chip "In lavorazione", zona, città, titolo, fatti "m² · vani · prezzo", "Riprendi"); "Contenuti che contano" (anteprima, "CONTENUTO SOCIAL", titolo, "Bozza salvata · Post", "Continua a lavorare"); "Social e bozze" (anteprima, titolo, canali, "Apri le bozze").
- Card vuote: testi di `02_vuoto` (vedi *Testi*).
- `RecentCrewMemberUiModel` (iniziali, nome, ruolo localizzato da `CrewRole`), `RecentMaterialUiModel` (titolo, "Attività guidata · gg/mm/aaaa").
- Visibilità: squadra visibile in ogni stato tranne `empty`; materiali visibili **solo** con `list` (nel design spariscono con lavori vuoti, in caricamento ed errore); Guide e Lab sempre.

**Intent** (`event/recent_event.dart`):

| Intent | Nuovo / esistente | Cosa fa |
|---|---|---|
| `InitRecent` | esistente, **modificato** | lancia `RecentSectionsLoadRequested`, poi ascolta `watchAll()` e riempie `drafts`/`status` |
| `RecentSectionsLoadRequested` | nuovo (interno) | carica in parallelo agenda, squadra, materiali; ogni sezione passa a `loading` e poi al proprio esito, indipendente dalle altre |
| `RecentRefreshRequested` | esistente, **modificato** | come oggi + rilancia `RecentSectionsLoadRequested` |
| `RecentWorkFilterChanged(filter)` | nuovo | aggiorna `filter`; nessuna chiamata al repository |
| `RecentNewWorkRequested(kind)` | esistente | invariato (Studio o Post) |
| `RecentTeamActivityRequested` | nuovo | terza opzione del chooser "Un'attività con il team" |
| `RecentDraftResumeRequested(draft)` | esistente | invariato (dettaglio bozza) |
| `RecentShowAllDraftsRequested` | esistente | invariato (tab Bozze); usato da "Apri le bozze" e "Organizza i contenuti" |
| `RecentAgendaRetryRequested` | nuovo | ricarica solo l'agenda |
| `RecentCalendarConnectRequested` | nuovo | `CalendarRepository.connect()`; successo → ricarica agenda; fallimento → `MessageEvent` |
| `RecentAgendaOpenRequested` | nuovo | placeholder: `MessageEvent` "In arrivo" |
| `RecentTeamManageRequested` | nuovo | tab Team |
| `RecentCrewMemberSelected(member)` | nuovo | tab Team (in futuro col collaboratore preselezionato) |
| `RecentMaterialsShowAllRequested` | nuovo | placeholder: `MessageEvent` "In arrivo" |
| `RecentMaterialSelected(material)` | nuovo | placeholder: `MessageEvent` "In arrivo" |
| `RecentGuidesRequested` | nuovo | placeholder: `MessageEvent` "In arrivo" |

Nota per il feature builder: `InitRecent` resta bloccato su `emit.forEach`; per questo agenda, squadra e materiali partono da un intent separato invece che dentro `_onInit`.

**Navigazione**

| Azione UI | Intent | Destinazione |
|---|---|---|
| Crea (card grafica vuota), chooser "Una grafica immobiliare" | `RecentNewWorkRequested(property)` | `HomeRoutingModule.studioNode` (go) |
| Crea un contenuto, chooser "Un contenuto social" | `RecentNewWorkRequested(topic)` | `HomeRoutingModule.postNode` (go) |
| Riprendi, Continua a lavorare, tile lista filtrata | `RecentDraftResumeRequested` | `draftDetailNode` (push) — il design punta allo Studio, ma la regola del codice è "una bozza salvata si apre nel dettaglio" |
| Apri le bozze, Organizza i contenuti | `RecentShowAllDraftsRequested` | `draftNode` (go) |
| Gestisci il team, tap su un collaboratore, chooser "Un'attività con il team" | `RecentTeamManageRequested` / `RecentCrewMemberSelected` / `RecentTeamActivityRequested` | `HomeRoutingModule.teamNode` (go) |
| Apri agenda, Vedi tutti, tap su un materiale, Guide e Lab | vedi intent | nessuna: `MessageEvent` "In arrivo" (decisione utente, vedi domande) |

## Domain e dati

Nessun use case: come il resto della feature, il ViewModel usa direttamente i repository (non c'è logica da condividere).

| Elemento | Tipo | Nuovo / esistente | Note |
|---|---|---|---|
| `Draft`, `DraftKind`, `PropertySubject`, `TopicSubject`, `DraftChannel` | modello | esistente | card per tipo e filtri |
| `DraftRepository` | repository | esistente | `watchAll()`, `refresh()` |
| `CalendarEvent` | modello | nuovo | `id`, `title`, `start`, `end`, `location?`, `calendarName?` |
| `NextAppointment` | modello sealed | nuovo | `CalendarNotConnected`, `NoUpcomingEvent`, `UpcomingEvent(CalendarEvent)` |
| `CalendarRepository` | repository | nuovo | `Future<Result<NextAppointment>> nextAppointment()`, `Future<Result<void>> connect()` |
| calendar data source | network (stub) | nuovo | stub: `nextAppointment` → `Success(CalendarNotConnected())`; `connect` → `Failure(GenericError(...))`. Dopo: client Google Calendar lato app |
| `CrewMember` | modello | **esiste** (dominio crew) | `role: CrewRole`, `name`, `character: Character`, `active`; il ruolo fa da chiave (uno per ruolo) |
| `CrewRole` | enum | **esiste** | `marketing`, `clients`, `visits` (etichette localizzate nella UI) |
| `CrewRepository` | repository | **esiste** | `Stream<Result<List<CrewMember>>> watchAll()`, `Future<Result<void>> save(CrewMember)`; condiviso con `tab_team`. Recenti mostra solo i membri `active` |
| crew data source | local (stub) | nuovo | catalogo fisso Mia/marketing, Leo/clients, Nico/visits (vedi domanda 2) |
| Materiali del team | — | nessun repository nuovo | sono **bozze**: un nuovo caso di `DraftSubject` per i testi delle attività guidate, che arriva con la feature crew. Si leggono dalla stessa `DraftRepository.watchAll()` di `InitRecent`, filtrate per quel tipo. Finché il tipo non esiste la lista è vuota e la sezione resta nascosta |
| Guide e Lab | — | — | nessun dato: card statica |

Contratti esportati dal barrel `packages/casacrew_domain/lib/casacrew_domain.dart`; implementazioni stub in `casacrew_data` registrate in DI (injectable), così il `RecentViewModel` le riceve nel costruttore come oggi `DraftRepository`.

## Testi (it / en)

Esistenti e riusati: `recentEyebrow`, `recentHeading`, `recentNewWork`, `recentResume`, `recentWorkSection`, `recentLoading`, `recentErrorMessage`, `studioRetry`, `recentNewWorkModalTitle`, `recentNewWorkModalSubtitle`, `recentNewWorkProperty`, `recentNewWorkTopic`. Da valutare la rimozione di `recentShowAll` e `recentEmptyMessage` (non più nel design).

| Chiave | Italiano | Inglese |
|---|---|---|
| `recentNewWorkTeam` | Un'attività con il team | An activity with the team |
| `recentAgendaSemantics` | Riepilogo della tua agenda | Your calendar summary |
| `recentAgendaNextLabel` | IL PROSSIMO IMPEGNO | NEXT UP |
| `recentAgendaDayLabel` | LA TUA GIORNATA | YOUR DAY |
| `recentAgendaToday` | Oggi · {date} | Today · {date} |
| `recentAgendaTomorrow` | Domani · {date} | Tomorrow · {date} |
| `recentAgendaEventTitle` | {time} · {title} | {time} · {title} |
| `recentAgendaUntil` | Fino alle {time} | Until {time} |
| `recentAgendaUntilAt` | Fino alle {time} · {place} | Until {time} · {place} |
| `recentAgendaSource` | Google Calendar · {calendar} | Google Calendar · {calendar} |
| `recentAgendaOpen` | Apri agenda | Open calendar |
| `recentAgendaNotConnectedTitle` | La tua agenda, a colpo d'occhio. | Your calendar at a glance. |
| `recentAgendaNotConnectedMessage` | Collega Google Calendar per vedere qui il prossimo appuntamento. | Connect Google Calendar to see your next appointment here. |
| `recentAgendaConnect` | Collega calendario | Connect calendar |
| `recentAgendaLoading` | Controllo il tuo prossimo impegno… | Checking your next appointment… |
| `recentAgendaErrorTitle` | Agenda da aggiornare | Calendar needs a refresh |
| `recentAgendaErrorMessage` | Il calendario non risponde. Riprova tra poco. | Your calendar isn't responding. Try again shortly. |
| `recentAgendaNoUpcoming` (non nel design) | Nessun impegno in arrivo. | Nothing coming up. |
| `recentAgendaConnectUnavailable` | Il collegamento a Google Calendar arriva presto. | Google Calendar connection is coming soon. |
| `recentFilterSemantics` | Filtra lavori | Filter works |
| `recentFilterAll` | Tutti | All |
| `recentFilterGraphics` | Grafiche | Graphics |
| `recentFilterContents` | Contenuti | Content |
| `recentPropertyCardLabel` | Grafica immobiliare | Property graphic |
| `recentInProgress` | In lavorazione | In progress |
| `recentPhotoPlaceholder` | Foto immobile | Property photo |
| `recentFactSqm` | {value} m² | {value} m² |
| `recentFactRooms` | {value} vani | {value} rooms |
| `recentPropertyEmptyBadge` | Inizia da qui | Start here |
| `recentPropertyEmptyKicker` | Una foto, il tuo prossimo risultato | One photo, your next result |
| `recentPropertyEmptyTitle` | La tua prossima casa da raccontare. | Your next home to showcase. |
| `recentPropertyEmptyMessage` | Importa un annuncio o carica una foto. | Import a listing or upload a photo. |
| `recentCreate` | Crea | Create |
| `recentTopicCardEyebrow` | CONTENUTI CHE CONTANO | CONTENT THAT COUNTS |
| `recentTopicKicker` | CONTENUTO SOCIAL | SOCIAL CONTENT |
| `recentTopicSaved` | Bozza salvata · Post | Saved draft · Post |
| `recentTopicContinue` | Continua a lavorare | Keep working |
| `recentTopicEmptyPreview` | Il prossimo post comincia da un'idea. | Your next post starts with an idea. |
| `recentTopicEmptyTitle` | Condividi il tuo punto di vista | Share your point of view |
| `recentTopicEmptyMessage` | Titolo, immagine e firma | Title, image and signature |
| `recentTopicEmptyAction` | Crea un contenuto | Create content |
| `recentDraftsCardEyebrow` | SOCIAL E BOZZE | SOCIAL & DRAFTS |
| `recentDraftsOpen` | Apri le bozze | Open drafts |
| `recentDraftsEmptyTitle` | Il tuo prossimo post | Your next post |
| `recentDraftsEmptyMessage` | Prepara oggi, pubblica quando vuoi | Prepare today, publish when you like |
| `recentDraftsEmptyAction` | Organizza i contenuti | Organize your content |
| `recentFilteredEmpty` (non nel design) | Nessun lavoro di questo tipo, per ora. | No work of this type yet. |
| `recentCrewSection` | La tua squadra | Your crew |
| `recentCrewManage` | Gestisci il team | Manage the team |
| `recentCrewError` (non nel design) | Non riesco a recuperare la squadra. | Couldn't load your crew. |
| `crewRoleMarketing` | Marketing | Marketing |
| `crewRoleClients` | Clienti | Clients |
| `crewRoleVisits` | Visite | Viewings |
| `recentMaterialsSection` | Materiali del team | Team materials |
| `recentMaterialsShowAll` | Vedi tutti | See all |
| `recentMaterialGuided` | Attività guidata · {date} | Guided activity · {date} |
| `recentGuidesTitle` | Un passo alla volta. | One step at a time. |
| `recentGuidesMessage` | Tutorial e percorsi per usare al meglio Casa Crew. | Tutorials and paths to get the most out of Casa Crew. |
| `recentGuidesAction` | Guide e Lab | Guides & Lab |
| `recentComingSoon` | In arrivo: ci stiamo lavorando. | Coming soon: we're working on it. |

Nomi dei collaboratori (Mia, Leo, Nico) arrivano dal repository, non dall'`.arb`.

## Casi di test

ViewModel (`test/src/presentation/tab_recent/viewmodel/recent_viewmodel_test.dart`, mock di `DraftRepository`, `CalendarRepository`, `CrewRepository`; modelli veri):

| Intent | Dato | Quando | Allora |
|---|---|---|---|
| `InitRecent` | repository senza risposta | parte il VM | `status` loading, `agenda` loading, `crewStatus` e `materialsStatus` loading, nessun loader a schermo |
| `InitRecent` | `watchAll` emette 2 property + 1 topic | parte il VM | `status` list, `drafts` nell'ordine ricevuto, `latestProperty`/`latestTopic`/`latestOther` corretti |
| `InitRecent` | `watchAll` emette lista vuota | parte il VM | `status` empty |
| `InitRecent` | `watchAll` emette `Failure` | parte il VM | `status` error |
| `RecentSectionsLoadRequested` | calendar → `CalendarNotConnected` | init | `agenda` notConnected, `nextEvent` null |
| `RecentSectionsLoadRequested` | calendar → `UpcomingEvent(e)` | init | `agenda` upcoming, `nextEvent` = e |
| `RecentSectionsLoadRequested` | calendar → `NoUpcomingEvent` | init | `agenda` noUpcoming |
| `RecentSectionsLoadRequested` | calendar → `Failure` | init | `agenda` error, squadra e materiali non toccati |
| `RecentSectionsLoadRequested` | crew → 3 membri / `[]` / `Failure` | init | `crewStatus` list con 3 / empty / error |
| `InitRecent` | `watchAll` emette bozze con 4 testi del team | parte il VM | `materials` = i 3 più recenti, `materialsStatus` list; senza testi del team `materialsStatus` empty |
| `RecentRefreshRequested` | VM avviato | dispatch | `DraftRepository.refresh()` chiamato una volta e agenda/squadra/materiali ricaricati (verify) |
| `RecentRefreshRequested` | refresh fallisce senza bozze | dispatch | `status` error (test esistente) |
| `RecentWorkFilterChanged` | stato con bozze | dispatch `contents` | `filter` contents, `filteredDrafts` solo topic, nessuna chiamata ai repository |
| `RecentNewWorkRequested` | — | dispatch property / topic | `NavigationEffect.go` su `studioNode` / `postNode`, bozza null (esistente + topic) |
| `RecentTeamActivityRequested` | — | dispatch | `NavigationEffect` su `teamNode` |
| `RecentDraftResumeRequested` | bozza property o topic | dispatch | push su `draftDetailNode` con la stessa bozza (esistenti) |
| `RecentShowAllDraftsRequested` | — | dispatch | go su `draftNode` (esistente) |
| `RecentAgendaRetryRequested` | agenda in error, poi il repo risponde `UpcomingEvent` | dispatch | `agenda` upcoming; crew e materiali non richiamati (verifyNever dopo init) |
| `RecentCalendarConnectRequested` | `connect` → `Success`, poi `UpcomingEvent` | dispatch | `nextAppointment` richiamato, `agenda` upcoming |
| `RecentCalendarConnectRequested` | `connect` → `Failure` | dispatch | un `MessageEvent`, `agenda` resta notConnected |
| `RecentAgendaOpenRequested` | — | dispatch | un `MessageEvent` "In arrivo", nessuna navigazione |
| `RecentTeamManageRequested` | — | dispatch | `NavigationEffect` su `teamNode` |
| `RecentCrewMemberSelected` | membro vero | dispatch | `NavigationEffect` su `teamNode` |
| `RecentMaterialsShowAllRequested` | — | dispatch | un `MessageEvent` |
| `RecentMaterialSelected` | materiale vero | dispatch | un `MessageEvent` |
| `RecentGuidesRequested` | — | dispatch | un `MessageEvent` |

UiModel (`test/src/presentation/tab_recent/uimodel/recent_ui_models_test.dart`, esistente da estendere):
- dato `upcoming` con inizio oggi alle 15:30, quando si mappa con `now` = stesso giorno, allora giorno "Oggi · …" e titolo "15:30 · …"; con `now` = giorno prima, allora "Domani · …";
- dato `status` empty, allora tre card vuote; dato solo bozze topic, allora card grafica vuota e card contenuti piena;
- dato `materialsStatus` diverso da list, allora sezione materiali nascosta; dato `crewStatus` loading, allora squadra visibile.

Data (stub in `casacrew_data`): un test per stub che fissa il valore restituito (not connected, catalogo di 3, lista vuota).

## Scaffolding (in ordine)

Dalla radice del repo, sempre con `--json`. Feature e schermata esistono già: niente `./generate feature` né `./generate screen`.

```sh
./generate repository calendar --simple --no-local --no-dto --model CalendarEvent --json
./generate repository crew --simple --no-remote --no-entity --model CrewMember --json
```

Dopo lo scaffolding il feature builder sostituisce il corpo dei data source generati con gli stub descritti sopra (nessuna chiamata di rete) e verifica che i contratti siano esportati dal barrel di domain.

## Fasi di implementazione

1. **Feature builder** — modelli e contratti di domain (tabella *Domain e dati*), stub in data + DI, `RecentData` esteso, nuovi intent, `RecentViewModel` con i nuovi repository nel costruttore, aggiornamento dei test esistenti rotti dal passaggio `featured/others` → `drafts`.
2. **Designer** — uimodel di tutti gli stati, sezioni nuove in `tab_recent/screen/sections/` (agenda, filtro + card per tipo, squadra, materiali, guide), layout compact ed expanded, terza opzione del chooser, testi `.arb` it/en. Prima tutte le sezioni nello stato vuoto/non collegato (quello che gli stub producono), poi gli stati con dati e di errore verificati con dati di test.
3. **Tester** — un test per intent (tabella sopra), test dei mapper uimodel e degli stub.
4. **Reviewer** — check di architettura e test della feature.
5. **Dopo (fuori da questa specifica)** — implementazioni reali: Google Calendar lato app, squadra e materiali da Supabase, destinazioni Agenda/Materiali/Guide e Lab.

Check: `cd packages/features/home && flutter test`, `cd packages/casacrew_data && flutter test`, `cd packages/casacrew_test_utils && flutter test`.

## Rischi e domande aperte

**Decisioni che spettano all'utente**
1. Google Calendar: confermi stub "non collegato" ora e integrazione reale dopo? Per l'integrazione: quale calendario (solo principale o scelta), e "Apri agenda" deve aprire Google Calendar esterno o una schermata Agenda interna (oggi voce del menu Altro senza destinazione)?
2. Squadra: Mia/Leo/Nico sono un catalogo fisso del prodotto (stub locale che li restituisce sempre, come nel design anche a lavori vuoti) o una squadra per agenzia/utente da Supabase che può essere vuota? Con catalogo fisso lo stato `empty` non si vede mai.
3. Destinazioni senza schermata (Apri agenda, Vedi tutti, tap su un materiale, Guide e Lab): va bene `MessageEvent` "In arrivo" o preferisci nascondere i pulsanti finché non esistono?
4. Filtri Grafiche/Contenuti: proposta = lista delle bozze di quel tipo (featured + tile esistenti, max 5) con stato vuoto dedicato; il design mostra solo "Tutti". Confermi?
5. Card "Social e bozze": quale bozza mostra? Proposta = la più recente non già nelle altre due card; se non c'è, card vuota.
6. Chip "In lavorazione": sempre su ogni bozza o legato a `DraftSyncState` (es. diverso per `pending`/`rejected`)?
7. "Collega calendario" in questa fase: messaggio "arriva presto" (proposta) o pulsante disabilitato?

**Domande di prodotto minori**
- Testi non presenti nel design (`recentAgendaNoUpcoming`, `recentFilteredEmpty`, `recentCrewError`): confermare o fornire copy.
- Il pulsante "Tutte le bozze" (`recentShowAll`) non c'è nel design: lo togliamo (resta "Apri le bozze")?
- Riga brand "CASA CREW · Platinum" + "Personalizza aspetto": va nello shell o nella testata di Recenti?
- Materiali: i testi del team sono bozze (decisione del 3 dicembre); resta da definire il caso di `DraftSubject` insieme alla feature crew.

**Rischi**
- Passare da `featured/others` a `drafts` rompe `recent_ui_models_test.dart`, `recent_works_section_test.dart` e alcuni test del VM: vanno aggiornati nella fase 1–2.
- `InitRecent` è bloccato su `emit.forEach`: caricare le sezioni dentro lo stesso handler le farebbe partire solo dopo la chiusura dello stream (per questo l'intent separato).
- Data relativa "Oggi/Domani" dipende dall'orologio e dal fuso: il mapper deve ricevere `now`; l'integrazione reale deve convertire gli orari in ora locale.
- Il generatore `repository` con data source remoto potrebbe agganciare il client Supabase: lo stub non deve fare chiamate né richiedere autenticazione nei test.
- Futuro Google Calendar lato app (vedi `supabase/README.md`): servirà OAuth Google su iOS/Android/web e chiavi in `env/<ambiente>.json` via `AppEnvironment`, mai nel codice.
