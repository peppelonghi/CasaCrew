# Casa Crew Glass · Design system

Canvas di riferimento: https://claude.ai/artifact/BpA4uWLZA8sdjdJ1vyy1tL
Tavole: Componenti (`project/Main.dc.html`) e Tipografia (`project/Tipografia.dc.html`).
In caso di differenze con questo documento vale il canvas.

Ambito: rifacimento di Casa Crew in Flutter, stile glass derivato da `glass.css` dell'app attuale. Solo tema scuro. I widget `Crew*` sono nomi proposti: il codice non esiste ancora.

## Regole
- Le schermate compongono i widget del design system, senza ridisegnarli.
- Testo solo tramite i ruoli `CrewText`, senza stili scritti a mano.
- Una sola azione primaria per area, pulsanti a pillola.
- Il colore da solo non comunica uno stato: serve sempre il testo.
- Aree toccabili di almeno 44.
- Non usare il logo RE/MAX.

## Colori
- Fondo pagina `#101217`, fondo dietro il vetro `#14161B` con aloni blu `rgba(0,102,255,.34)` e rosso `rgba(179,43,69,.26)`
- Testo primario `#F5F6F9`, secondario `#AEB3C1`
- Azione primaria `#0066FF` (testo bianco)
- Link e voce attiva `#8AB4FF`
- Errore `#FF9C9C`; successo `#9BE3B8`; attenzione `#FFD48A`

## Superfici (`CrewGlass`)
- panel: blur 24, saturazione 165%, fondo `rgba(24,29,39,.42)`, bordo bianco 18%
- overlay: blur 28, saturazione 170%, fondo al 76%, bordo bianco 22% (dialog, menu, sheet)
- solid: `#272D37`, senza blur (riduci trasparenza, device lenti)

Raggi: pannelli 22, dialog/menu/sidebar 28, campi 14, pulsanti e navigazione a pillola.

## Tipografia (Inter, dimensioni in sp: size/line, peso, tracking)
| Ruolo | Large | Medium | Small |
|---|---|---|---|
| display | 57/64, 700, -1.5 | 45/52, 700, -1.2 | 36/44, 700, -0.9 |
| headline | 32/40, 700, -0.8 | 28/36, 700, -0.6 | 24/32, 700, -0.4 |
| title | 22/28, 600, -0.3 | 16/24, 600, 0 | 14/20, 600, 0 |
| body | 16/24, 400, 0 | 14/20, 400, 0 | 12/16, 400, 0.2 |
| label | 14/20, 600, 0 | 12/16, 600, 0.2 | 11/16, 500, 0.2 |

`CrewText.brand`: 12/16, 700, tracking 2.9, testo passato in maiuscolo.

## Widget
- Superfici e testate: CrewGlass, CrewHomeHeader, CrewAppBar (anche `.flow`)
- Azioni: CrewButton, CrewIconButton, CrewAssistantLauncher
- Filtri e stato: CrewSegmentedControl, CrewFilterChips, CrewStatusChip, CrewRoleBadge
- Righe e card: CrewListRow, CrewKeyValueRow, CrewMediaCard, CrewHighlightCard, CrewInlineNotice, CrewActionCard
- Campi: CrewTextField, CrewDropdownField, CrewTextArea, CrewCheckbox, CrewSwitchRow, CrewSwitchCard, CrewUploadTile
- Feedback: CrewLoading, CrewEmptyState, CrewErrorState, CrewDialog, CrewToast
- Platinotto: CrewChatBubble, CrewSuggestionChips, CrewChatComposer, CrewVoiceBar, CrewAssistantContentCard
- Navigazione: CrewBottomNav (sotto 600 dp), CrewSidebar (largo 232), CrewMoreMenu
