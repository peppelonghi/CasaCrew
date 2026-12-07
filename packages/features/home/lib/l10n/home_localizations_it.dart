// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'home_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class HomeLocalizationsIt extends HomeLocalizations {
  HomeLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get homeTitle => 'Recenti';

  @override
  String get tabRecenti => 'Recenti';

  @override
  String get tabTeam => 'Team';

  @override
  String get tabStudio => 'Studio Grafiche';

  @override
  String get tabStudioShort => 'Grafiche';

  @override
  String get tabPost => 'Contenuti social';

  @override
  String get postEyebrow => 'POST SOCIAL / CONTENUTI';

  @override
  String get tabBozze => 'Bozze';

  @override
  String get tabMore => 'Altro';

  @override
  String get platinottoTitle => 'Platinotto';

  @override
  String get platinottoInputHint => 'Chiedimi cosa vuoi preparare';

  @override
  String get platinottoSend => 'Invia';

  @override
  String get platinottoBusy => 'Sto preparando la risposta…';

  @override
  String get platinottoChooseTask => 'Quale attività vuoi preparare?';

  @override
  String get platinottoChooseProperty => 'A quale immobile ti riferisci?';

  @override
  String get platinottoNoProperty => 'Crea prima un immobile nello Studio.';

  @override
  String get platinottoAskClient => 'Come si chiama il cliente?';

  @override
  String platinottoRecognized(String task) {
    return 'Attività riconosciuta: $task';
  }

  @override
  String get platinottoError => 'Qualcosa non è andato. Riprova.';

  @override
  String get platinottoRegenerate => 'Rigenera';

  @override
  String get platinottoCopy => 'Copia';

  @override
  String get platinottoRestart => 'Ricomincia';

  @override
  String get platinottoCopied => 'Testo copiato';

  @override
  String get platinottoUseAsCaption => 'Usa come didascalia';

  @override
  String get platinottoOpenGraphic => 'Apri la grafica';

  @override
  String get platinottoOpenStudio => 'Apri lo Studio';

  @override
  String get platinottoReplaceCaptionTitle => 'Sostituire la didascalia?';

  @override
  String get platinottoReplaceCaptionMessage =>
      'La bozza ha già una didascalia: verrà sostituita con questo testo.';

  @override
  String get platinottoCancel => 'Annulla';

  @override
  String get platinottoReplace => 'Sostituisci';

  @override
  String platinottoGraphicReady(String title) {
    return 'Preparo la grafica di «$title» nello Studio.';
  }

  @override
  String platinottoCaptionSaved(String title) {
    return 'Didascalia salvata nella bozza «$title».';
  }

  @override
  String get platinottoAskTopicChange => 'Cosa vuoi cambiare?';
  @override
  String get platinottoTopicChangeHint => 'Es. più breve, tono più formale';
  @override
  String get platinottoGenerate => 'Prepara il testo';

  @override
  String get platinottoTone => 'Tono';

  @override
  String get platinottoSource => 'Chi scrive il testo';

  @override
  String get platinottoSourceTemplate => 'Modello';

  @override
  String get platinottoSourceAi => 'AI';

  @override
  String platinottoClient(String name) {
    return 'Cliente: $name';
  }

  @override
  String get moreAgenda => 'Agenda';

  @override
  String get moreMaterials => 'Materiali salvati';

  @override
  String get moreGallery => 'Galleria';

  @override
  String get moreAdmin => 'Amministrazione';

  @override
  String get moreLogout => 'Esci';

  @override
  String get studioEyebrow => 'AGENTE MARKETING / STUDIO GRAFICHE';

  @override
  String get studioHeading => 'Il prossimo post, pronto da qui.';

  @override
  String get studioSubtitle => 'Una foto, i dati giusti e il tuo stile.';

  @override
  String get studioDraftOnline => 'Bozza salvata online';

  @override
  String get studioImportTitle => 'Parti da un annuncio';

  @override
  String get studioImportBadge => 'RE/MAX · PROVA';

  @override
  String get studioImportUrlLabel => 'Link dell’annuncio RE/MAX';

  @override
  String get studioImportUrlHint => 'Incolla il link RE/MAX';

  @override
  String get studioImportAction => 'Importa';

  @override
  String get studioOpenListing => 'Apri annuncio';

  @override
  String get studioImportOr => 'Oppure carica foto e dati qui sotto.';

  @override
  String get studioTryDemoCarla => 'Prova con Carla';

  @override
  String get studioSyncTitle => 'Usa questo immobile anche negli altri servizi';

  @override
  String get studioSyncHelper =>
      'Se attivo, le correzioni vengono copiate nell’immobile del team per le prossime attività. Le bozze già create restano invariate.';

  @override
  String get studioSegProperty => 'Immobile';

  @override
  String get studioSegTemplate => 'Template e post';

  @override
  String get studioSegSignature => 'La tua firma';

  @override
  String get studioUploadTitle => 'Carica la foto dell’immobile';

  @override
  String get studioUploadHint => 'JPG, PNG o WebP · massimo 12 MB';

  @override
  String get studioRefreshPhotoFromLink => 'Aggiorna foto dal link';

  @override
  String get studioTitleLabel => 'Titolo *';

  @override
  String get studioTitleHint => 'Es. Villa indipendente';

  @override
  String get studioContractLabel => 'Contratto';

  @override
  String get studioContractSale => 'Vendita';

  @override
  String get studioContractRent => 'Affitto';

  @override
  String get studioCityLabel => 'Città *';

  @override
  String get studioCityHint => 'Es. Catania';

  @override
  String get studioAreaLabel => 'Zona o indirizzo';

  @override
  String get studioAreaHint => 'Es. Vaccarizzo';

  @override
  String get studioSqmLabel => 'Superficie · m²';

  @override
  String get studioRoomsLabel => 'Locali';

  @override
  String get studioBathsLabel => 'Bagni';

  @override
  String get studioPriceLabel => 'Prezzo · €';

  @override
  String get studioPricePeriodLabel => 'Periodo del prezzo';

  @override
  String get studioPricePeriodNone => 'Non indicato';

  @override
  String get studioPricePeriodMonth => 'Al mese';

  @override
  String get studioPricePeriodWeek => 'A settimana';

  @override
  String get studioPricePeriodDay => 'Al giorno';

  @override
  String get studioEnergyLabel => 'Classe energetica';

  @override
  String get studioEnergyHint => 'Es. G';

  @override
  String get studioRefLabel => 'Riferimento';

  @override
  String get studioRefHint => 'Codice immobile';

  @override
  String get studioEmptyFieldsNote =>
      'I campi vuoti non compaiono nella grafica. Locali e camere da letto sono dati diversi.';

  @override
  String get studioPreviewEyebrow => 'ANTEPRIMA';

  @override
  String get studioPreviewSize => '1080 × 1350 px';

  @override
  String get studioPreviewEmptyTitle => 'La tua prossima grafica';

  @override
  String get studioPreviewEmptySubtitle =>
      'Importa un annuncio o carica una foto per iniziare.';

  @override
  String get studioTryDemoAction => 'Prova con dati dimostrativi';

  @override
  String get studioDownloadPng => 'Scarica PNG';

  @override
  String get studioDownloadJpg => 'JPG';

  @override
  String get studioDownloadAction => 'Scarica';

  @override
  String get studioExportPngLabel => 'PNG';

  @override
  String get studioExportJpgLabel => 'JPG';

  @override
  String get studioExportSuccess => 'Grafica esportata.';

  @override
  String get studioExportError =>
      'Errore durante l’esportazione della grafica.';

  @override
  String get studioPreparePost => 'Salva e completa post';

  @override
  String get studioSaveDraft => 'Salva bozza';

  @override
  String get studioMyDraftsLink => 'Le mie bozze social →';

  @override
  String get studioPreviewFooter =>
      'Controlla foto, dati e contatti prima di usare la grafica. Completa titolo e città per scaricare.';

  @override
  String get studioCopyPostData => 'Copia i dati per il post';

  @override
  String get studioSectionComingSoon =>
      'Sezione configurabile nella versione completa.';

  @override
  String get studioWarnMissingTitle => 'Da completare: titolo.';

  @override
  String get studioWarnMissingCity => 'Da completare: città.';

  @override
  String get studioWarnMissingPrice => 'Da completare: prezzo.';

  @override
  String get studioWarnMissingSqm => 'Da completare: superficie.';

  @override
  String get studioWarnMissingCover => 'Foto di copertina non trovata.';

  @override
  String get studioTemplateSelected => 'Selezionato';

  @override
  String get studioTemplateComingSoon => 'In arrivo';

  @override
  String get studioTemplateHint =>
      'Font e colori sono definiti dal template scelto.';

  @override
  String get studioPostKindLabel => 'Tipo di grafica';

  @override
  String get studioPostKindNew => 'Appena messo in vendita';

  @override
  String get studioPostKindOpenHouse => 'Open House';

  @override
  String get studioPostKindSold => 'Venduto in XX giorni';

  @override
  String get studioOpenHouseDateLabel => 'Data Open House';

  @override
  String get studioOpenHouseDateHint => 'Seleziona data';

  @override
  String get studioOpenHouseStartLabel => 'Dalle';

  @override
  String get studioOpenHouseEndLabel => 'Alle';

  @override
  String get studioSoldDaysLabel => 'Giorni alla vendita';

  @override
  String get studioSoldDaysHint => 'Es. 14';

  @override
  String get studioFormatLabel => 'Formato della grafica';

  @override
  String get studioFormatVertical => 'Post verticale';

  @override
  String get studioFormatSquare => 'Post quadrato';

  @override
  String get studioFormatStory => 'Storia';

  @override
  String get studioCropHint =>
      'La foto riempie tutta la larghezza. Sposta l’inquadratura per scegliere la parte da mostrare.';

  @override
  String get studioCropXLabel => 'Inquadratura orizzontale';

  @override
  String get studioCropYLabel => 'Inquadratura verticale';

  @override
  String studioPercentValue(int value) {
    return '$value%';
  }

  @override
  String studioPreviewDimensions(int width, int height) {
    return '$width × $height px';
  }

  @override
  String get studioShowPriceLabel => 'Mostra il prezzo';

  @override
  String get studioShowFactsLabel => 'Mostra superficie, locali e bagni';

  @override
  String get studioSignatureRestoreDemo => 'Ripristina firma di esempio';

  @override
  String get studioSignaturePortraitNote =>
      'Carica un ritratto PNG già scontornato: la trasparenza viene mantenuta. In Platinum classico il consulente si sovrappone alla foto e alla fascia blu.';

  @override
  String get studioBrandNameLabel => 'Nome agente o agenzia';

  @override
  String get studioBrandContactLabel => 'Contatto da mostrare';

  @override
  String get studioBrandContactHint => 'Telefono, email o sito';

  @override
  String get studioBrandRoleLabel => 'Qualifica';

  @override
  String get studioBrandRoleHint => 'Es. Agente immobiliare';

  @override
  String get studioUploadPortrait => 'Carica il ritratto';

  @override
  String get studioReplacePortrait => 'Sostituisci il ritratto';

  @override
  String get studioPortraitHint => 'PNG scontornato · sfondo trasparente';

  @override
  String get studioPortraitLoaded => 'Ritratto caricato';

  @override
  String get studioRemovePortrait => 'Rimuovi ritratto';

  @override
  String get studioPortraitAdjustTitle => 'Regola il ritratto';

  @override
  String get studioPortraitScaleLabel => 'Altezza del ritratto';

  @override
  String get studioPortraitXLabel => 'Posizione laterale';

  @override
  String get studioPortraitYLabel => 'Posizione verticale';

  @override
  String get studioPortraitAdjustNote =>
      'Controlla l’anteprima e lascia liberi testi e logo.';

  @override
  String get studioResetPortraitPosition => 'Ripristina posizione';

  @override
  String get studioUploadLogo => 'Carica il tuo logo';

  @override
  String get studioReplaceLogo => 'Sostituisci il logo';

  @override
  String get studioLogoHint => 'JPG, PNG o WebP';

  @override
  String get studioLogoLoaded => 'Logo caricato';

  @override
  String get studioRemoveLogo => 'Rimuovi logo';

  @override
  String get studioLogoOnDarkLabel => 'Sfondo scuro per un logo chiaro';

  @override
  String get studioTryOtherPlatinumLogo =>
      'Prova l’altra versione del logo Platinum';

  @override
  String get studioSignatureFooter =>
      'Firma, foto e ultima bozza vengono salvate nel tuo archivio personale.';

  @override
  String get studioSocialTitle => 'Prepara il tuo post';

  @override
  String get studioSocialSubtitle =>
      'Controlla la grafica, scegli i canali e modifica il testo. Il salvataggio crea una bozza, senza pubblicarla.';

  @override
  String get studioSocialPreviewNote =>
      'Questa è una copia della grafica al momento della preparazione. Le modifiche successive nello Studio non aggiornano la bozza.';

  @override
  String get studioSocialChannelsTitle => '1. Dove vorrai pubblicare?';

  @override
  String get studioSocialInstagram => 'Instagram';

  @override
  String get studioSocialFacebook => 'Pagina Facebook';

  @override
  String get studioSocialPublishTypeLabel => 'Tipo di pubblicazione';

  @override
  String get studioSocialPublishFeed => 'Post nel feed';

  @override
  String get studioSocialPublishStory => 'Storia';

  @override
  String get studioSocialChannelHint =>
      'Formato adatto ai post su Instagram e Facebook.';

  @override
  String get studioSocialNoAccountWarning =>
      'Nessun account destinatario collegato. La pubblicazione resterà bloccata finché non potremo mostrare e verificare nome e profilo.';

  @override
  String get studioSocialTextTitle => '2. Controlla il testo';

  @override
  String get studioSocialCaptionLabel => 'Didascalia';

  @override
  String studioSocialCaptionHelper(int count) {
    return '$count/2.200 · Testo modificabile';
  }

  @override
  String get studioSocialPublishDisabled => 'Pubblicazione non ancora attiva';

  @override
  String get studioSocialOpenDrafts => 'Apri le mie bozze social →';

  @override
  String get studioSocialDraftSaved => 'Bozza salvata.';

  @override
  String get studioDemoDataNotSaved =>
      'I dati di prova non vengono salvati. Importa un annuncio o carica una tua foto per salvare la bozza.';

  @override
  String get studioErrPostNewRequiresSale =>
      '“Appena messo in vendita” richiede un immobile in vendita.';

  @override
  String get studioErrPostSoldRequiresDays =>
      'Indica in quanti giorni è stato venduto l’immobile (1–9999).';

  @override
  String get studioErrPostSoldRequiresSale =>
      'Per “Venduto” il contratto deve essere Vendita.';

  @override
  String get studioErrPostOpenHouseMissingDate =>
      'Indica la data dell’Open House.';

  @override
  String get studioErrPostOpenHouseInvalidTimeRange =>
      'Indica un orario di fine successivo a quello di inizio.';

  @override
  String get studioGoToTemplateAction => 'Vai a Template e post';

  @override
  String get studioGoToPropertyAction => 'Vai a Immobile';

  @override
  String get studioReplaceWorkOpenTitle => 'Aprire questo lavoro?';

  @override
  String get studioReplaceWorkNewTitle => 'Iniziare una nuova grafica?';

  @override
  String get studioReplaceWorkMessage =>
      'Perderai il lavoro corrente non salvato nello Studio.';

  @override
  String get studioReplaceWorkCancel => 'Annulla';

  @override
  String get studioReplaceWorkConfirm => 'Continua';

  @override
  String get studioCropTitle => 'INQUADRATURA';

  @override
  String get studioDownloadChooserTitle => 'Come vuoi scaricare?';

  @override
  String get studioDownloadPngSubtitle =>
      'Qualità massima. Mantiene la trasparenza del ritratto e del logo.';

  @override
  String get studioDownloadJpgSubtitle =>
      'File più leggero, adatto a WhatsApp e alle email.';

  @override
  String get studioDownloadRecommended => 'Consigliato';

  @override
  String get studioDownloadCancel => 'Annulla';

  @override
  String get studioRentLabel => 'Canone · €';

  @override
  String get studioImportOrManual => 'Oppure carica foto e dati qui sotto.';

  @override
  String get studioDemoNote =>
      'Esempio dimostrativo: immobile e consulente fittizi.';

  @override
  String get studioErrTextTooLong =>
      'Il testo è troppo lungo per questo template e formato. Accorcialo o sposta i dettagli nella didascalia.';

  @override
  String get studioErrFontUnavailable => 'Font del template non disponibile.';

  @override
  String get studioErrNumbersSummary =>
      'Usa numeri maggiori di zero. Locali e bagni devono essere interi.';

  @override
  String get studioErrPositiveNumber => 'Inserisci un numero > 0';

  @override
  String get studioErrPositiveInteger => 'Inserisci un intero > 0';

  @override
  String get studioTemplatesErrorTitle => 'Template non disponibili';

  @override
  String get studioTemplatesErrorMessage => 'Non riesco a caricare i template.';

  @override
  String get studioRetry => 'Riprova';

  @override
  String get studioGraphicHeadingNew => 'APPENA MESSO IN VENDITA';

  @override
  String get studioGraphicHeadingOpenHouse => 'OPEN HOUSE';

  @override
  String studioGraphicHeadingSoldDays(int days) {
    return 'VENDUTO IN $days GIORNI';
  }

  @override
  String get studioGraphicHeadingSoldPlaceholder => 'VENDUTO IN XX GIORNI';

  @override
  String get studioGraphicDatePending => 'Data';

  @override
  String get studioPriceSuffixMonth => '/mese';

  @override
  String get studioPriceSuffixWeek => '/settimana';

  @override
  String get studioPriceSuffixDay => '/giorno';

  @override
  String get studioFactSqmUnit => 'MQ';

  @override
  String get studioFactSqmUnitShort => 'mq';

  @override
  String studioFactRooms(int count) {
    return '$count locali';
  }

  @override
  String get studioFactBathsSingular => '1 bagno';

  @override
  String studioFactBathsPlural(int count) {
    return '$count bagni';
  }

  @override
  String get studioErrImageUnsupportedFormat =>
      'Formato non supportato. Usa JPG, PNG o WebP.';

  @override
  String studioErrImageTooLarge(int maxMb) {
    return 'File troppo grande (massimo $maxMb MB).';
  }

  @override
  String studioPhotoResolutionPx(int width, int height) {
    return 'Risoluzione foto: $width × $height px';
  }

  @override
  String studioPhotoUpscaleWarning(
    int width,
    int height,
    int formatWidth,
    int formatHeight,
  ) {
    return 'La foto ($width × $height px) verrà ingrandita nel formato $formatWidth × $formatHeight px e potrebbe perdere nitidezza.';
  }

  @override
  String get studioPostDataCopied => 'Dati del post copiati negli appunti';

  @override
  String get bozzeEyebrow => 'I TUOI SOCIAL';

  @override
  String get bozzeHeading => 'Dalla grafica al post.';

  @override
  String get bozzeSubtitle =>
      'Prepara il testo e conserva le bozze nel tuo account.';

  @override
  String get bozzeConnectTitle => 'Collega i tuoi account';

  @override
  String get bozzeConnectBody =>
      'La connessione ufficiale Meta deve ancora essere attivata. Quando sarà pronta, accederai direttamente su Instagram o Facebook e autorizzerai Casa Crew. Non inserire qui le password.';

  @override
  String get bozzeInstagramNotConnected => 'Instagram · Non collegato';

  @override
  String get bozzeFacebookNotConnected => 'Pagina Facebook · Non collegata';

  @override
  String get bozzeConnectHint =>
      'Per Instagram servirà un account professionale. Per Facebook collegheremo una Pagina. Nessun account è collegato in questa prova.';

  @override
  String get bozzeAccountsTitle => 'I tuoi account';

  @override
  String get bozzeInstagramRequirement => 'Serve un account professionale';

  @override
  String get bozzeFacebookRequirement => 'Serve una Pagina';

  @override
  String get bozzeConnected => 'Collegato';

  @override
  String get bozzeNotConnected => 'Non collegato';

  @override
  String get bozzeConnect => 'Collega';

  @override
  String get bozzeDisconnect => 'Scollega';

  @override
  String get bozzeAccountsHint =>
      'Controlla nome e profilo prima di pubblicare. Le bozze non vengono pubblicate da sole.';

  @override
  String get bozzeDraftsTitle => 'Bozze social';

  @override
  String get bozzeCreateGraphic => 'Crea una grafica';

  @override
  String get bozzeLoading => 'Recupero le bozze…';

  @override
  String get bozzeEmptyTitle => 'Nessuna bozza';

  @override
  String get bozzeEmptyMessage =>
      'Apri una grafica o un contenuto e premi “Salva bozza”.';

  @override
  String get bozzeErrorTitle => 'Bozze non disponibili';

  @override
  String get bozzeErrorMessage => 'Operazione non riuscita. Riprova.';

  @override
  String get draftDeleteTitle => 'Elimina bozza';

  @override
  String get draftDeleteMessage =>
      'Vuoi eliminare questa bozza? L\'operazione non può essere annullata.';

  @override
  String get draftDeleteConfirm => 'Elimina';

  @override
  String get draftDeleteCancel => 'Annulla';

  @override
  String get studioDemoDraftSaveWarning =>
      'I dati di prova non vengono salvati. Importa un annuncio o carica una tua foto per salvare la bozza.';

  @override
  String get studioErrMissingTitle => 'Inserisci un titolo.';

  @override
  String get studioErrTitleTooLong =>
      'Il titolo può contenere al massimo 90 caratteri.';

  @override
  String get studioErrMissingCity => 'Inserisci la città.';

  @override
  String get studioErrInvalidSqm =>
      'I m² devono essere un numero maggiore di zero.';

  @override
  String get studioErrInvalidRooms =>
      'I locali devono essere un numero intero maggiore di zero.';

  @override
  String get studioErrInvalidBaths =>
      'I bagni devono essere un numero intero maggiore di zero.';

  @override
  String get studioErrInvalidPrice =>
      'Il prezzo deve essere un numero maggiore di zero.';

  @override
  String get studioErrBodyTooLong =>
      'Il testo può contenere al massimo 240 caratteri.';

  @override
  String get studioKindProperty => 'Un immobile';

  @override
  String get studioKindTopic => 'Un argomento';

  @override
  String get studioSubtitleTopic => 'Un’idea, una foto e il tuo stile.';

  @override
  String get studioPostSectionEyebrow => 'TIPO DI POST';

  @override
  String get studioTopicEyebrow => 'L’ARGOMENTO';

  @override
  String get studioTopicPhotoEyebrow => 'LA FOTO';

  @override
  String get studioTopicCuriosita => 'Curiosità';

  @override
  String get studioTopicConsigliVendita => 'Consigli per vendere';

  @override
  String get studioTopicConsigliAcquisto => 'Consigli per acquistare';

  @override
  String get studioTopicTitleLabel => 'Titolo sulla grafica *';

  @override
  String get studioTopicTitleHint =>
      'Es. 5 consigli per preparare casa alle visite';

  @override
  String get studioTopicTitleHelper => 'Massimo 90 caratteri';

  @override
  String get studioTopicBodyLabel => 'Testo breve sulla grafica';

  @override
  String get studioTopicBodyHint => 'Una o due frasi che completano il titolo.';

  @override
  String get studioTopicBodyHelper => 'Massimo 240 caratteri';

  @override
  String get studioTopicUploadTitle => 'Carica una tua foto';

  @override
  String get studioPreviewEmptyTopicSubtitle =>
      'Scegli un argomento e scrivi il titolo per iniziare.';

  @override
  String get postSignatureTitle => 'La tua firma';

  @override
  String get postSignatureNote =>
      'Il ritratto compare grande sulla grafica. Con un PNG scontornato lo sfondo resta trasparente.';

  @override
  String get postLogoTitle => 'LOGO DELL’AGENZIA';

  @override
  String get postLogoUpload => 'Carica o sostituisci il logo';

  @override
  String get postLogoUploadHint =>
      'PNG consigliato: la trasparenza viene mantenuta.';

  @override
  String get postLogoPlatinum => 'Usa logo RE/MAX Platinum';

  @override
  String get postPortraitTitle => 'FOTO DEL CONSULENTE';

  @override
  String get postPortraitHint =>
      'PNG consigliato · JPG e WebP accettati · massimo 20 MB. Lo sfondo non viene rimosso automaticamente.';

  @override
  String get postSignatureTextLabel => 'Nome, qualifica e contatti';

  @override
  String get postSignatureTextHint =>
      'Nome e cognome\nConsulente immobiliare\nTelefono o sito';

  @override
  String get postRemovePhoto => 'Rimuovi foto del contenuto';

  @override
  String get postErrSignatureTooLong =>
      'Accorcia firma e contatti per mantenerli leggibili nella grafica.';

  @override
  String get bozzeFilterAll => 'Tutte';

  @override
  String get bozzeFilterProperty => 'Grafiche immobile';

  @override
  String get bozzeFilterTopic => 'Contenuti social';

  @override
  String get bozzeKindProperty => 'Grafica immobile';

  @override
  String get bozzeKindTopic => 'Contenuto social';

  @override
  String get draftDetailEyebrowProperty => 'BOZZA · GRAFICA IMMOBILE';

  @override
  String get draftDetailEyebrowTopic => 'BOZZA · CONTENUTO SOCIAL';

  @override
  String draftDetailDateBadge(String date) {
    return 'Bozza · $date';
  }

  @override
  String get draftDetailCopyNote =>
      'Questa è una copia della grafica al momento della preparazione. Le modifiche successive nello Studio non aggiornano la bozza.';

  @override
  String get draftDetailDownload => 'Scarica';

  @override
  String get draftDetailStep1 => '1. Dove vorrai pubblicare?';

  @override
  String get draftDetailStep2 => '2. Controlla il testo';

  @override
  String get draftDetailStep3 => '3. Conserva la bozza';

  @override
  String get draftDetailSave => 'Salva bozza';

  @override
  String get draftDetailDelete => 'Elimina bozza';

  @override
  String get draftDetailStoryWarning =>
      'Questa grafica non riempie lo schermo della storia. Crea la versione verticale nello Studio. Puoi comunque salvare la bozza così com’è.';

  @override
  String get bozzeEmptyPropertyTitle => 'Nessuna grafica immobile';

  @override
  String get bozzeEmptyPropertyMessage =>
      'Le bozze create nello Studio immobile appariranno qui.';

  @override
  String get bozzeEmptyTopicTitle => 'Nessun contenuto social';

  @override
  String get bozzeEmptyTopicMessage =>
      'Le bozze create per gli argomenti social appariranno qui.';

  @override
  String get sidebarPrivateSpace => 'SPAZIO PRIVATO';

  @override
  String get sidebarPersonalSpaceSubtitle => 'Il tuo spazio personale';

  @override
  String get studioMissingSignatureTitle => 'Nessuna firma configurata';

  @override
  String get studioMissingSignatureMessage =>
      'Crea la tua firma nel profilo per usarla automaticamente in Studio e nei Contenuti social.';

  @override
  String get studioCreateSignatureButton => 'Crea la tua firma';

  @override
  String get recentEyebrow => 'IL TUO SPAZIO, IL TUO RITMO';

  @override
  String get recentHeading => 'Riprendiamo da qui.';

  @override
  String get recentNewWork => 'Nuovo lavoro';

  @override
  String get recentResume => 'Riprendi';

  @override
  String get recentWorkSection => 'I tuoi lavori recenti';

  @override
  String get recentLoading => 'Recupero i tuoi lavori…';

  @override
  String get recentErrorMessage => 'Non riesco a recuperare i lavori.';

  @override
  String get recentEmptyMessage =>
      'Nessun lavoro recente. Salva una bozza dallo Studio o dai Contenuti social e la ritrovi qui.';

  @override
  String get recentShowAll => 'Tutte le bozze';

  @override
  String get recentPropertyFallback => 'La tua prossima grafica immobiliare';

  @override
  String get recentTopicFallback => 'Il tuo prossimo contenuto social';

  @override
  String get studioSignatureMediaNote =>
      'La firma predefinita si gestisce dal Profilo. Le modifiche qui valgono solo per questa grafica.';

  @override
  String get studioEditMediaInProfileButton => 'Gestisci firma nel Profilo';

  @override
  String get studioShowPortraitLabel => 'Mostra ritratto';

  @override
  String get studioShowLogoLabel => 'Mostra logo agenzia';

  @override
  String get studioPreviewExpandAction => 'Espandi anteprima';

  @override
  String get moreDebug => 'Debug';

  @override
  String get draftDetailEditGraphic => 'Modifica grafica';

  @override
  String get draftDetailEditTopic => 'Modifica contenuto';

  @override
  String get recentNewWorkModalTitle => 'Cosa creiamo?';

  @override
  String get recentNewWorkModalSubtitle => 'Scegli il punto di partenza.';

  @override
  String get recentNewWorkProperty => 'Una grafica immobiliare';

  @override
  String get recentNewWorkTopic => 'Un contenuto social';

  @override
  String get recentNewWorkTeamActivity => 'Un’attività con il team';

  @override
  String get recentAgendaLabelToday => 'LA TUA GIORNATA';

  @override
  String get recentAgendaLabelNext => 'IL PROSSIMO IMPEGNO';

  @override
  String get recentAgendaLoading => 'Controllo il tuo prossimo impegno…';

  @override
  String get recentAgendaDisconnectedTitle =>
      'La tua agenda, a colpo d’occhio.';

  @override
  String get recentAgendaDisconnectedBody =>
      'Collega Google Calendar per vedere qui il prossimo appuntamento.';

  @override
  String get recentAgendaConnectCta => 'Collega calendario';

  @override
  String get recentAgendaOpenCta => 'Apri agenda';

  @override
  String get recentAgendaErrorTitle => 'Agenda da aggiornare';

  @override
  String get recentAgendaErrorBody =>
      'Il calendario non risponde. Riprova tra poco.';

  @override
  String get recentAgendaNoEventsTitle => 'Nessun impegno in programma';

  @override
  String get recentAgendaNoEventsBody =>
      'Google Calendar è collegato: qui vedrai il prossimo appuntamento.';

  @override
  String get recentEmptyFeaturedTag => 'Inizia da qui';

  @override
  String get recentEmptyFeaturedEyebrow =>
      'Una foto, il tuo prossimo risultato';

  @override
  String get recentEmptyFeaturedTitle => 'La tua prossima casa da raccontare.';

  @override
  String get recentEmptyFeaturedBody =>
      'Importa un annuncio o carica una foto.';

  @override
  String get recentEmptyFeaturedCta => 'Crea';

  @override
  String get recentTeamSection => 'La tua squadra';

  @override
  String get recentTeamManage => 'Gestisci il team';

  @override
  String get recentTeamLoading => 'Recupero il tuo team…';

  @override
  String get recentTeamError => 'Non riesco a recuperare il team.';

  @override
  String get recentMaterialsSection => 'Materiali del team';

  @override
  String get recentMaterialsShowAll => 'Vedi tutti';

  @override
  String get recentGuideTitle => 'Un passo alla volta.';

  @override
  String get recentGuideBody =>
      'Tutorial e percorsi per usare al meglio Casa Crew.';

  @override
  String get recentGuideCta => 'Guide e Lab';

  @override
  String get studioPostKindRentNew => 'In affitto';

  @override
  String get studioPostKindRented => 'Affittato';

  @override
  String get studioGraphicHeadingRentNew => 'APPENA MESSO IN AFFITTO';

  @override
  String studioGraphicHeadingRentedDays(int days) {
    return 'AFFITTATO IN $days GIORNI';
  }

  @override
  String get studioGraphicHeadingRentedPlaceholder => 'AFFITTATO IN XX GIORNI';

  @override
  String get recentOfflineNote =>
      'Le bozze salvate restano accessibili anche senza rete. Studio e contenuti recuperano i lavori in corso.';

  @override
  String get teamEyebrow => 'LA TUA SQUADRA';

  @override
  String get teamHeading => 'Cosa prepariamo?';

  @override
  String get teamSubtitle =>
      'Scegli un’attività. Rivedi tu ogni testo prima di usarlo.';

  @override
  String get teamLoadError => 'Non riesco a caricare la squadra.';

  @override
  String get teamLoading => 'Carico la squadra…';

  @override
  String get teamRetry => 'Riprova';

  @override
  String teamEditMember(String name) {
    return 'Modifica $name';
  }

  @override
  String teamMemberSubtitle(String role, String character) {
    return '$role · $character';
  }

  @override
  String get teamRoleMarketing => 'Marketing';

  @override
  String get teamRoleClients => 'Assistente clienti';

  @override
  String get teamRoleVisits => 'Assistente visite';

  @override
  String get teamCharacterPrecise => 'Preciso';

  @override
  String get teamCharacterEmpathetic => 'Empatico';

  @override
  String get teamCharacterBrilliant => 'Brillante';

  @override
  String get teamTaskListing => 'Annuncio immobiliare';

  @override
  String get teamTaskSocialPost => 'Post social';

  @override
  String get teamTaskReelScript => 'Copione reel';

  @override
  String get teamTaskFirstReply => 'Prima risposta';

  @override
  String get teamTaskAfterVisit => 'Dopo la visita';

  @override
  String get teamTaskPriceRequest => 'Richiesta sul prezzo';

  @override
  String get teamTaskVisitSheet => 'Scheda visita';

  @override
  String get teamTaskPitch => 'Presentazione in 60 secondi';

  @override
  String get teamTaskBuyerQuestions => 'Domande per l’acquirente';

  @override
  String get agendaEyebrow => 'AGENDA';

  @override
  String get agendaHeading => 'I tuoi prossimi impegni';

  @override
  String get agendaSubtitle =>
      'Appuntamenti e scadenze sincronizzati dal tuo calendario Google.';

  @override
  String get agendaLoading => 'Carico i prossimi impegni…';

  @override
  String get agendaEmptyTitle => 'Nessun impegno in programma';

  @override
  String get agendaEmptyBody =>
      'Google Calendar è collegato: i prossimi appuntamenti appariranno qui.';

  @override
  String get agendaDisconnectedTitle => 'Collega il tuo calendario';

  @override
  String get agendaDisconnectedBody =>
      'Collega Google Calendar per vedere qui la lista dei tuoi appuntamenti.';

  @override
  String get agendaErrorBody =>
      'Non riesco a caricare gli impegni dal calendario.';

  @override
  String get agendaToday => 'Oggi';

  @override
  String get agendaTomorrow => 'Domani';

  @override
  String get agendaAllDay => 'Tutto il giorno';

  @override
  String get agendaDisconnectCta => 'Scollega calendario';
}
