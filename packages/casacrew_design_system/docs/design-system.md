# Casa Crew Glass · Design system

Canvas di riferimento: https://claude.ai/artifact/BpA4uWLZA8sdjdJ1vyy1tL
Tavole: Componenti (`project/Main.dc.html`) e Tipografia (`project/Tipografia.dc.html`).
Mockup locali: [casa_crew_glass_design_system.html](casa_crew_glass_design_system.html), [studio_template_mockup.html](studio_template_mockup.html), [studio_firma_mockup.html](studio_firma_mockup.html), [studio_social_post_desktop_mockup.html](studio_social_post_desktop_mockup.html), [studio_social_post_mobile_mockup.html](studio_social_post_mobile_mockup.html).
Per il tema scuro, in caso di differenze con questo documento vale il canvas.

Ambito: rifacimento di Casa Crew in Flutter, stile glass derivato da `glass.css` dell'app attuale. Temi scuro e chiaro, definiti in `claude/design-system/app_theme.dart`. Il tema chiaro esiste solo in quel file: il canvas mostra solo lo scuro. I widget `Crew*` di base sono in `packages/casacrew_design_system` del progetto Flutter (non ancora compilati da Claude). `CrewImportCard`, `CrewListingFormCard` e `CrewPreviewCard` servono solo allo Studio: secondo le regole del progetto vanno nella feature `home`, composte con il design system.

## Regole

- **Sempre, in ogni schermata (mockup e codice): usare i componenti del design system, senza ridisegnarli. Se ne manca uno, si aggiunge prima al design system.**
- Nel canvas: importare i componenti con `dc-import` e collegare `project/crew.css`.
- Testo solo tramite i ruoli del `TextTheme` (nelle tavole `CrewText`), senza stili scritti a mano.
- Colori solo da `ColorScheme` o `CrewColors`, mai valori fissi nelle schermate.
- Una sola azione primaria per area, pulsanti a pillola.
- Il colore da solo non comunica uno stato: serve sempre il testo.
- Aree toccabili di almeno 44.
- Non usare il logo RE/MAX.

## Componenti condivisi nel canvas

`CrewButton`, `CrewTextField`, `CrewCheckbox`, `CrewAuthHeader`, `CrewFormCard`, `CrewHomeHeader`, `CrewDropdownField`, `CrewSwitchRow`, `CrewSwitchCard`, `CrewSegmentedControl`, `CrewUploadTile`, `CrewImportCard`, `CrewListingFormCard`, `CrewPreviewCard`, `CrewBottomNav`, `CrewSlider`, `CrewGraphicThumb`, `CrewTemplateCarousel`, `CrewPostOptionsCard`, `CrewSignatureCard`, `CrewPortraitControlsCard`, `CrewLogoCard` sono file `project/<Nome>.dc.html`. Gli stili (compreso `CrewGlass`, classe `glass`) stanno in `project/crew.css`. Schermate dello Studio: `Studio` (Immobile), `StudioTemplate` (Template e post), `StudioFirma` (La tua firma). Le miniature di `CrewGraphicThumb` sono schematiche. Per le card dei form si usa `CrewFormCard`: `dc-import` non accetta un contenuto interno. Gli altri componenti esistono solo come esempi nella tavola Componenti: vanno estratti in file propri prima di usarli in una schermata. Anche gli esempi di pulsanti e campi nella tavola Componenti condividono gli stili, ma non importano questi file.

## Colori

| Token                          | Scuro     | Chiaro    |
| ------------------------------ | --------- | --------- |
| Fondo pagina                   | `#101217` | `#E9ECF3` |
| Fondo dietro il vetro          | `#14161B` | `#F1F3F8` |
| Alone blu / rosso (alpha)      | 34% / 26% | 18% / 12% |
| Testo primario                 | `#F5F6F9` | `#14161B` |
| Testo secondario               | `#AEB3C1` | `#4A5061` |
| Azione primaria (testo bianco) | `#0066FF` | `#0066FF` |
| Link e voce attiva             | `#8AB4FF` | `#0050C8` |
| Errore                         | `#FF9C9C` | `#B3261E` |

## Superfici (`CrewGlass`)

| Superficie | Blur          | Scuro (fondo / bordo)             | Chiaro (fondo / bordo)            |
| ---------- | ------------- | --------------------------------- | --------------------------------- |
| panel      | 24, sat. 165% | `rgba(24,29,39,.42)` / bianco 18% | bianco 62% / `rgba(20,30,50,.12)` |
| overlay    | 28, sat. 170% | stesso fondo al 76% / bianco 22%  | bianco 86% / `rgba(20,30,50,.14)` |
| solid      | nessuno       | `#272D37`                         | `#FFFFFF`                         |

Raggi: pannelli 22, dialog/menu/sidebar 28, campi 14, pulsanti e navigazione a pillola.

## Tipografia (Inter, dimensioni in sp: size/line, peso, tracking)

| Ruolo    | Large            | Medium           | Small            |
| -------- | ---------------- | ---------------- | ---------------- |
| display  | 57/64, 700, -1.5 | 45/52, 700, -1.2 | 36/44, 700, -0.9 |
| headline | 32/40, 700, -0.8 | 28/36, 700, -0.6 | 24/32, 700, -0.4 |
| title    | 22/28, 600, -0.3 | 16/24, 600, 0    | 14/20, 600, 0    |
| body     | 16/24, 400, 0    | 14/20, 400, 0    | 12/16, 400, 0.2  |
| label    | 14/20, 600, 0    | 12/16, 600, 0.2  | 11/16, 500, 0.2  |

`CrewText.brand`: 12/16, 700, tracking 2.9, testo passato in maiuscolo (non è ancora in `app_theme.dart`).

## Widget

- Superfici e testate: CrewGlass, CrewHomeHeader, CrewAppBar (anche `.flow`), CrewAuthHeader, CrewFormCard
- Studio grafiche: CrewSwitchRow, CrewSwitchCard, CrewUploadTile, CrewImportCard, CrewListingFormCard, CrewPreviewCard, CrewSlider, CrewGraphicThumb, CrewTemplateCarousel, CrewPostOptionsCard, CrewSignatureCard, CrewPortraitControlsCard, CrewLogoCard (le ultime sette per ora solo nel canvas)
- Azioni: CrewButton, CrewIconButton, CrewAssistantLauncher
- Filtri e stato: CrewSegmentedControl, CrewFilterChips, CrewStatusChip, CrewRoleBadge
- Righe e card: CrewListRow, CrewKeyValueRow, CrewMediaCard, CrewDraftCard, CrewRecentWorkTile (lavori recenti: in evidenza o tile, `wide` per web), CrewHighlightCard, CrewInlineNotice, CrewActionCard
- Campi: CrewTextField (anche password), CrewCheckbox, CrewDropdownField, CrewTextArea
- Feedback: CrewLoading, CrewEmptyState, CrewErrorState, CrewStateView (riquadro tratteggiato per caricamento, vuoto ed errore dentro una sezione), CrewDialog, CrewPanelDialog (contenuto libero: dialog sugli schermi larghi, al posto di un bottom sheet), CrewToast
- Platinotto: CrewChatBubble, CrewSuggestionChips, CrewChatComposer, CrewVoiceBar, CrewAssistantContentCard
- Navigazione: CrewBottomNav (sotto 600 dp), CrewSidebar (largo 232), CrewMoreMenu
