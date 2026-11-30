# Casacrew Graphics

Package `casacrew_graphics`: modelli, tema, layout di rendering, anteprima ed
esportazione PNG/JPG delle grafiche dello Studio.

Sta fuori dalle feature perché i template usano colori, font (`google_fonts`) e
misure in pixel proprie dell'immagine esportata, indipendenti dal tema
dell'interfaccia (vietati nelle feature dal test di architettura).

## Struttura

```
lib/src/
├── data/
│   ├── export/          # GraphicExporter (PNG/JPG a piena risoluzione)
│   └── image/           # Caricamento immagini (network, asset demo, data URI, file)
├── domain/
│   └── models/          # GraphicSpec, ListingData, AgentBrand, PostSettings, GraphicFormat, GraphicCopy
└── presentation/
    ├── canvas/          # GraphicCanvas, GraphicPreview
    ├── templates/       # SignatureGraphic, BandGraphic, PlatinumClassicGraphic
    └── theme/           # GraphicTheme (token colore e tipografia derivati da TemplateStyle)
```

## Come funziona

1. **Dalla feature al `GraphicSpec`**:
   - Il tab Studio carica i `GraphicTemplate` (`layout`, `paper`, `ink`, `accent`, `fontPreset`, `titleSize`) e converte quello selezionato in `TemplateStyle`.
   - `studioGraphicSpec` assembla un `GraphicSpec` con i dati dell'immobile (`ListingData`), la firma (`AgentBrand`), le opzioni di formato/crop (`GraphicSettings`), lo stato del post (`PostSettings`) e i testi già localizzati (`GraphicCopy`).
2. **Tema e rendering del layout**:
   - `GraphicCanvas` seleziona il widget corrispondente a `TemplateStyle.layout` (`SignatureGraphic`, `BandGraphic`, `PlatinumClassicGraphic`).
   - Ogni layout istanzia `GraphicTheme.fromStyle(template)`, che ricava i token derivati (`onAccent` in contrasto con `accent`, `inkMuted`, `divider`, `logoPaper`) e gli stili `GoogleFonts` tramite `textStyle(...)`.
3. **Anteprima ed export a piena risoluzione**:
   - `GraphicPreview` scala `GraphicCanvas` con un `FittedBox` mantenendo l'aspect ratio reale del formato (`1080×1350`, `1080×1080` o `1080×1920`).
   - `GraphicExporter` (`exportPng` / `exportJpg`) pre-carica tutte le immagini di `spec.images`, attende `GoogleFonts.pendingFonts()` e cattura il widget off-screen a `pixelRatio: 1`.
   - `graphicImage(ref)` risolve asset demo (`demo:property`), `data:` URI, URL `http(s)`/`blob` e file locali (con implementazione separata `io`/`stub` per web).

### Esempio (da `StudioViewModel` all'export)

1. **`InitStudio`**: `StudioViewModel` carica i `GraphicTemplate` da `GraphicTemplateRepository`, seleziona il primo disegnabile (`isTemplateRenderable`) e lo salva in `StudioData`.
2. **Scelta template e campi**: `StudioTemplateSelected` / `StudioFieldChanged` / `StudioPostOptionsChanged` / `StudioSignatureChanged` aggiornano `StudioData` nel `ViewModel`.
3. **Anteprima**: `StudioPreviewSection` chiama `studioGraphicSpec(data, l10n: l10n)`, che converte il `GraphicTemplate` scelto in `TemplateStyle` (`templateStyle`), genera `GraphicCopy` localizzato (`toGraphicCopy(l10n, post)`) e passa il `GraphicSpec` a `GraphicPreview`.
4. **Rendering**: `GraphicCanvas` legge `TemplateStyle.layout` (es. `TemplateLayout.signature`) e istanzia `SignatureGraphic`, che deriva i colori e font da `GraphicTheme.fromStyle(template)`.
5. **Export**: `StudioExportRequested(copy: spec.copy)` valida numeri e post in `StudioViewModel._onExportRequested`, ricostruisce `GraphicSpec` e invoca `GraphicExporter` (`exportPng` / `exportJpg`), emettendo `ShowExportFeedbackEffect` a fine operazione.

## Stato

### Fatto

- [x] Formati reali di export: verticale `1080×1350`, quadrato `1080×1080`, storia `1080×1920` (`GraphicFormat`)
- [x] Layout `SignatureGraphic`, `BandGraphic`, `PlatinumClassicGraphic`
- [x] Tema grafico dedicato (`GraphicTheme`) con calcolo automatico dei token (`onAccent`, `inkMuted`, `divider`, `logoPaper`, tipografia)
- [x] Testi localizzati iniettati tramite `GraphicCopy` (nessuna stringa UI hardcodata nei template)
- [x] Anteprima ridimensionata (`GraphicPreview`) ed export PNG/JPG (`GraphicExporter`)

### Da fare

- [ ] **Template da API (varianti di stile)**: collegare `GraphicTemplateRemoteClient` a Supabase/REST (`templates`) con DTO dedicato e fallback `unknown` per layout non ancora supportati dall'app (mostrati come "In arrivo")
- [ ] **Definizione layout da API (JSON Layout DSL)**: definire uno schema dichiarativo server-driven (blocchi `stack`/`row`/`column`/`positioned`/`image`/`text`, token di `GraphicTheme`, binding dati/immagini e regole per formato) con interprete `DynamicTemplateGraphic` in `presentation/templates/` per aggiungere nuovi layout senza aggiornare l'app

## Verifica

```bash
cd packages/casacrew_graphics && dart analyze
```
