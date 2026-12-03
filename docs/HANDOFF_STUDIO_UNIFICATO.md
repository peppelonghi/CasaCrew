# Handoff — Studio unificato (immobile | argomento)

Stato al 2026-12-01 (aggiornato alle 12:10). Leggere prima `AGENTS.md`, `docs/MVI.md`, `docs/SYNC.md`,
`docs/DESIGN_SYSTEM.md`.

## Regole di lavoro con Giuseppe

- Prima di modificare codice: proposta breve, aspettare l'ok.
- Comandi CLI/git/supabase: darglieli, non eseguirli.
- Nelle schermate usare SEMPRE i componenti di `casacrew_design_system`.
- Restare sul task: ora è lo **Studio**. Non toccare Team/squadra, Recenti UI, ecc.
- Risposte brevi, in italiano. "home" = package `packages/features/home`
  (contiene tutti i tab, Studio compreso), NON la schermata Home.

## Obiettivo

Un solo tab Studio. In cima un selettore **Un immobile | Un argomento** che
cambia solo la prima parte della schermata; sotto resta uguale la parte comune
(template e formato, firma, anteprima, export, salva bozza).
Mockup: `packages/features/home/studio_unificato.html` (aprirlo nel browser).

- Ramo **Immobile**: import RE/MAX, foto, dati immobile, **tipo di post**
  (in vendita / open house / venduto) e switch mostra prezzo / mostra dati
  — questi ultimi vanno spostati qui dalla sezione "Template e post".
- Ramo **Argomento** (ex "Contenuti social" della vecchia app): argomento
  (curiosità / consigli per vendere / consigli per acquistare), titolo sulla
  grafica (≤90), testo breve (≤240), foto caricata o dalla galleria.
- La lista template è la stessa; ogni template però deve saper disegnare
  anche il caso argomento (titolo + testo, niente prezzo/dati).

## Fatto

### DB (Supabase staging — già applicato con `supabase db push --remote`)
- `supabase/migrations/20261201000016_social_drafts_kind.sql`: su
  `social_drafts` colonne `kind` ('property'|'topic', default 'property'),
  `topic` ('curiosita'|'consigli_vendita'|'consigli_acquisto'), `body` (≤240),
  vincolo `topic` obbligatorio se `kind='topic'`.
- `…000015_crews.sql` (squadra) esiste ma è FUORI SCOPE ora.

### Dominio — `packages/casacrew_domain/lib/domain/models/`
- `draft.dart`: `Draft { id, caption, format, channels, placement, image,
  subject, layout, signature, editedAt, syncState, syncIssueReason }`,
  getter `kind`, `title`, `issues`, `isValid`, metodo `switchTo(DraftKind)`
  (tiene titolo, layout, firma, didascalia, canali; scarta il resto del soggetto).
- `draft_subject.dart` (part): `sealed DraftSubject` →
  `PropertySubject` (dati immobile, `post`, `showPrice`, `showFacts`) |
  `TopicSubject` (`topic`, `title`, `body`); `sealed PropertyPost` →
  `NewListingPost` | `OpenHousePost(date,start,end)` | `SoldPost(inDays)`;
  `enum DraftTopic`. Ogni soggetto ha `validate() → List<DraftIssue>`.
- `draft_layout.dart`, `draft_signature.dart` (part): parte comune.
- `draft_issue.dart` (part): `enum DraftIssue`, `DraftLimits`.
- `repositories/draft_repository.dart`: `create(image, caption, format,
  subject, layout, signature, channels, placement)`.
- Test: `packages/casacrew_domain/test/models/draft_test.dart`
  (**da far girare**, scritti ma non ancora eseguiti).

### Dati
- Drift `casacrew_local`: `DraftTable`/`DraftEntity`/`DraftDao` con
  `kind`, `topic`, `body`; `schemaVersion` 4 con `addColumn`.
- DTO `casacrew_network/.../draft_dto.dart`: `kind`, `topic`, `body`.
- `casacrew_data/lib/src/mappers/draft_mapper.dart`:
  `DraftEntity.toDomain()`, `Draft.toEntity(...)` (appiattisce, il ramo non
  scelto resta null), `Draft.toDto()`, `DraftDto.toDomain()`.
  `DraftSyncMapper` (entity↔dto, campi piatti) invariato + campi nuovi.
  Codici `post_kind`: 'newListing' | 'openHouse' | 'sold'.
- `draft_repository_impl.dart`: create/update via `toEntity`.
- Test `casacrew_data`: **verdi**.

### features/home (solo adeguamento, nessuna UI nuova)
- `tab_studio/uimodel/studio_state.dart`: `StudioData` lavora sul nuovo
  `Draft`; getter e parametri di `copyWith` hanno gli stessi nomi di prima.
  `_nextPost()` gestisce il cambio di tipo di post.
- `tab_studio/viewmodel/studio_viewmodel.dart`: create con subject/layout/signature.
- `tab_draft/screen/draft_screen.dart`: miniatura da `draft.layout.coverImageUrl`.
- Test adeguati; ultimo giro: `flutter analyze` pulito, 1 test corretto
  (soldInDays ora richiede `postKind: sold`) → **da rilanciare**.
- Fuori scope ma presente: viewmodel Recenti (`tab_recent/`) con test.

## Prossimi passi (in ordine)

1. Far girare `flutter test` in `casacrew_domain` e `features/home`.
2. `StudioData`: sostituire `hasInvalidNumbers`, `canDownload`,
   `postValidationError` con `draft.issues`; mappare `DraftIssue` → testi l10n.
3. Studio viewmodel: evento `StudioKindChanged(DraftKind)` → `draft.switchTo`;
   tenere in memoria il soggetto precedente per ripristinarlo se si torna
   indietro nella stessa sessione. Eventi per argomento: topic, title, body.
4. Studio UI (componenti design system, l10n IT): selettore in cima; sezione
   Immobile con tipo di post spostato qui; nuova sezione Argomento;
   parte comune = Template e formato | La tua firma; anteprima/export.
   Riaprendo una bozza, lo Studio parte sul ramo del suo `kind`.
5. `casacrew_graphics`: allineare `PostKind`/`PostSettings` a `PropertyPost`
   (oggi duplicati) e far disegnare ai template il caso argomento.
6. Opzionale: `supportedKinds` su `GraphicTemplate`; galleria agenzia per la
   foto dell'argomento.


## Aggiornamento 12:10 — fatto dopo il primo handoff

- Studio unificato implementato (selettore, `StudioTopicSection`, validazione
  con `draft.issues`, cache del soggetto in `StudioViewModel`).
- `casacrew_graphics`:
  - `GraphicSpec.kind` esplicito: i template scelgono il ramo da `kind`
    (prima deducevano l'argomento da `copy.body.isNotEmpty`, sbagliato).
  - Font come nella vecchia app ma uguali ovunque: asset in
    `assets/fonts/` (Liberation Sans = Arial, Gelasio = Georgia,
    Liberation Mono = Courier New), pesi 400/700, `enum GraphicFont`.
    Tolto `google_fonts`. `GraphicFonts.ensureLoaded` = `resolveFont`
    della vecchia app (errore "Font del template non disponibile.").
  - Testo troppo lungo: `templates/graphic_text_fit.dart`
    (`graphicTextBoxes` unica fonte delle misure, `fitGraphicText`: titolo
    che scende fino a 36 px, poi errore; testo breve max 4 righe).
    Anteprima con avviso + download disattivato; viewmodel `_textFits`
    blocca export/salvataggio.

## Prossimo punto (da fare)

1. **Foto facoltativa per l'argomento** (vecchia app: senza foto il riquadro
   foto è riempito con `accent` del template). Oggi `studioGraphicSpec`
   restituisce null senza `coverImageUrl`.
   - `GraphicSpec.photo` → `ImageProvider?`; i tre template: se null,
     `ColoredBox(color: template.accent)` al posto dell'immagine.
   - `studioGraphicSpec`: per `kind == topic` niente foto non blocca.
   - `GraphicSpec.images` senza la foto se null.
   - Test: spec argomento senza foto non è null.
2. ~~Foto demo che blocca l'argomento~~ — FATTO: dati di prova per
   entrambi i rami (`demoPropertySubject`, `demoTopicSubject` in
   `studio_state.dart`, testi di `editorialDefault` della vecchia app).
   Bottone demo in anteprima in entrambi i rami; primo passaggio di ramo
   da dati di prova intatti → dati di prova dell'altro ramo. Con la foto demo
   non si salva in nessuno dei due rami (voluto).
3. Galleria agenzia per la foto dell'argomento (dopo).

## Aggiornamento 12:20

- Foto per ramo: `coverImageUrl` spostata da `DraftLayout` a
  `PropertySubject`/`TopicSubject` (`Draft.coverImageUrl` getter). Sul DB
  resta la colonna `cover_image_url` (si salva un solo soggetto). Il primo
  `switchTo` porta titolo e foto; poi ogni ramo ha la sua.
- Ancora da fare (decisi con Giuseppe, in quest'ordine dopo il punto 1):
  - ~~Lo Studio perde il lavoro cambiando tab~~: falso, i tab conservano lo
    stato. Il caso reale era aprire una bozza (o "Crea grafica") da Bozze:
    FATTO — `StudioOpenRequested`: se lo Studio non ha i dati di prova e la
    bozza è diversa, `ConfirmReplaceWorkEffect` → `CrewDialog` "Perderai il
    lavoro corrente non salvato"; confermando `StudioOpenConfirmed`.
  - Cambiare ramo su una bozza già salvata e salvare oggi converte la bozza
    (stesso id). Proposta: in quel caso "Salva bozza" crea una bozza nuova.

## Aperti

- Bozze social: oggi soft delete (`deleted_at` + pg_cron). Giuseppe ha
  accennato a passare all'hard delete: NON deciso, non toccare.

## Comandi utili (li lancia Giuseppe)

```
cd packages/casacrew_local && dart run build_runner build --delete-conflicting-outputs
cd packages/casacrew_network && dart run build_runner build --delete-conflicting-outputs
cd packages/<pkg> && flutter analyze && flutter test
supabase db push --remote   # dalla root; senza --remote punta al DB locale
```


## Aggiornamento 13:58 — CAMBIO DI DIREZIONE: due tab separati

Giuseppe ha bocciato lo Studio unificato nell'interfaccia. Il dominio resta
(sealed `DraftSubject`, `kind` sul DB, mapper, validazione, font, testo
troppo lungo). Nell'interfaccia:

- **Grafiche** (ramo `studioNode`, `/home/studio`, `StudioViewModel`
  con `kind = property`) e **Post** (ramo `postNode`, `/home/post`,
  `PostViewModel extends StudioViewModel` con `kind = topic`). Stessa
  `StudioScreen`, che disegna in base a `data.kind`; nessun selettore.
- Tolti `StudioKindChanged`, la cache dei soggetti e i test relativi.
- `StudioData.initial(kind)`: dati di prova per tipo.
- Shell (`home_shell_screen.dart`, `HomeBranch`):
  - compact (barra in basso, `< CrewBreakpoints.compactMax`): Recenti ·
    Team · Grafiche · Bozze; **Post nel menu Altro**;
  - altrimenti (navigation rail): Recenti · Team · Grafiche · Post · Bozze.
- Bozze e Recenti aprono `HomeRoutingModule.studioNodeFor(draft.kind)`.
  Un tab ignora bozze dell'altro tipo.
- Test: `post_viewmodel_test.dart`, test in `draft_viewmodel_test.dart`.
- Il punto "cambiare ramo converte la bozza" non esiste più.

## Divisione dei due tab (2026-12-01)

- `presentation/tab_studio/` = **Studio Grafiche**, solo immobile. Niente più `kind` né rami argomento.
- `presentation/tab_post/` = **Contenuti social**, solo argomento: `PostIntent`, `PostData`, `PostViewModel` (indipendente, non estende più Studio), `PostScreen`, sezioni `post_*`.
- `presentation/studio_shared/` = comune ai due tab:
  - `graphic_draft_saver.dart`: controllo testo/font, export, salvataggio bozza (update, poi create se `NotFoundError`); `draftFormatOf`/`graphicFormatOf`.
  - `signature_edit.dart`: `SignatureEdit`, `SignatureLimits`, `demoSignature`, estensioni su `DraftSignature` (applying, withoutPortrait/Logo, withPortraitReset, withOtherPlatinumLogo, toAgentBrand, captionLine), `graphicBadgeFor`.
  - widget: `StudioPreviewPanel`, `StudioTemplateGallery`, `StudioSignatureEditor`, `showReplaceWorkDialog`, `showStudioSocialPostComposer` (ora prende una `GraphicSpec?`), `showStudioDownloadChooser`, `StudioPhotoResolutionBadge`, picker immagini.
  - `graphic_l10n.dart`: testi comuni (DraftTopic, DraftIssue, GraphicFormat, SocialPublishType, errori immagine).
- Contenuti social usa ancora l'editor firma di Grafiche: la firma editoriale (punto 12) arriva dopo.
- Test: `test/.../tab_post/` (viewmodel, spec) e `test/.../studio_shared/`.
- File vecchi spostati in `_to_delete/` alla radice del repo: da cancellare.

## Punto 17: grafiche editoriali di Contenuti social (2026-12-01)

- Due famiglie di grafiche, un solo catalogo template:
  - immobile (`kind = property`): `PlatinumClassicGraphic`, `BandGraphic`, `SignatureGraphic`, senza più rami argomento;
  - post (`kind = topic`): `EditorialGraphic`, porting di `drawEditorial` + riquadro logo di `drawBrandedEditorial` (vecchia app).
- `editorial_layout.dart`: `measureEditorial(spec)` con le regole della vecchia app (titolo maiuscolo ≤4 righe da titleSize a 36 px, testo ≤8 righe a 24–31 px, firma 30→22 px ≤4 righe con linea d'accento). Usata sia per disegnare sia da `graphicTextFit` (export bloccato se non sta). Nuovo `GraphicOverflow.signature`.
- `GraphicSpec.photo` ora è facoltativa: senza foto il post ha il riquadro nel colore d'accento. Niente mongolfiera nei post.
- Firma per ora = righe nome / ruolo / contatto (testo libero col punto 12).
- Mockup: `packages/features/home/contenuti_social_editoriale.html`.
- Test: `casacrew_graphics/test/editorial_layout_test.dart`.

## Punto 12: firma editoriale di Contenuti social (2026-12-01)

- Migration `20261201000017_social_drafts_signature_text.sql`: `signature_text` (≤ 220).
- Dominio: `DraftSignature.text`, `DraftLimits.signatureText = 220`, `signatureTextRows = 4`.
- Dati: DTO (`signature_text`, `.g` aggiornato a mano), entity + DAO, Drift schema 5 (`addColumn signatureText`: **rigenerare `app_database.g.dart` con build_runner**), mapper + SyncField.
- Grafiche: `AgentBrand.signatureText`; l'editoriale disegna quello. Nuovo `GraphicLogoPreview`.
- Contenuti social: firma di partenza `defaultPostSignature` (testo e ritratto vuoti, logo chiaro su scuro); `PostSignatureSection` (logo con anteprima/switch/“Usa logo RE/MAX Platinum”/rimuovi, ritratto, testo libero). Firma separata da quella di Studio Grafiche: tolto per scelta “Usa foto, logo e firma di Studio grafiche”. Tolti firma di esempio e “altra versione del logo”.
- Comuni nuovi: `StudioUploadTile`, `StudioPortraitControls` (usati anche dall'editor di Grafiche).
- Mockup: `packages/features/home/contenuti_social_firma.html`.
- Coerenza firma post con la vecchia app: ritratto posizionato con `legacyPortraitRect` (= `portraitBox` di `lib/portrait-layout.ts`, widget `LegacyPortrait`, test `legacy_portrait_test.dart`); firma troppo lunga → messaggio dedicato (`GraphicCheck.signatureTooLong`, “Accorcia firma e contatti…”); hint ritratto con “massimo 20 MB”; niente testo d'aiuto sotto il campo firma. Le grafiche immobile usano ancora `PortraitBox` (approssimato).
