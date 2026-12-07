// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'home_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class HomeLocalizationsEn extends HomeLocalizations {
  HomeLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get homeTitle => 'Recent';

  @override
  String get tabRecenti => 'Recent';

  @override
  String get tabTeam => 'Team';

  @override
  String get tabStudio => 'Graphics Studio';

  @override
  String get tabStudioShort => 'Graphics';

  @override
  String get tabPost => 'Social content';

  @override
  String get postEyebrow => 'SOCIAL POST / CONTENT';

  @override
  String get tabBozze => 'Drafts';

  @override
  String get tabMore => 'More';

  @override
  String get platinottoTitle => 'Platinotto';

  @override
  String get platinottoInputHint => 'Tell me what you want to prepare';

  @override
  String get platinottoSend => 'Send';

  @override
  String get platinottoBusy => 'Preparing your response…';

  @override
  String get platinottoChooseTask => 'Which task would you like to prepare?';

  @override
  String get platinottoChooseProperty => 'Which property do you mean?';

  @override
  String get platinottoNoProperty => 'Create a property in Studio first.';

  @override
  String get platinottoAskClient => 'What is the client\'s name?';

  @override
  String platinottoRecognized(String task) {
    return 'Task recognized: $task';
  }

  @override
  String get platinottoError => 'Something went wrong. Try again.';

  @override
  String get platinottoRegenerate => 'Regenerate';

  @override
  String get platinottoCopy => 'Copy';

  @override
  String get platinottoRestart => 'Start over';

  @override
  String get platinottoCopied => 'Text copied';

  @override
  String get platinottoUseAsCaption => 'Use as caption';

  @override
  String get platinottoOpenGraphic => 'Open the graphic';

  @override
  String get platinottoOpenStudio => 'Open Studio';

  @override
  String get platinottoReplaceCaptionTitle => 'Replace the caption?';

  @override
  String get platinottoReplaceCaptionMessage =>
      'The draft already has a caption: it will be replaced with this text.';

  @override
  String get platinottoCancel => 'Cancel';

  @override
  String get platinottoReplace => 'Replace';

  @override
  String platinottoGraphicReady(String title) {
    return 'I\'ll prepare the graphic for “$title” in Studio.';
  }

  @override
  String platinottoCaptionSaved(String title) {
    return 'Caption saved in the “$title” draft.';
  }

  @override
  String get platinottoAskTopicChange => 'What would you like to change?';
  @override
  String get platinottoTopicChangeHint => 'E.g. shorter, more formal tone';
  @override
  String get platinottoGenerate => 'Prepare the text';

  @override
  String get platinottoTone => 'Tone';

  @override
  String get platinottoSource => 'Who writes the text';

  @override
  String get platinottoSourceTemplate => 'Template';

  @override
  String get platinottoSourceAi => 'AI';

  @override
  String platinottoClient(String name) {
    return 'Client: $name';
  }

  @override
  String get moreAgenda => 'Calendar';

  @override
  String get moreMaterials => 'Saved materials';

  @override
  String get moreGallery => 'Gallery';

  @override
  String get moreAdmin => 'Admin';

  @override
  String get moreLogout => 'Log out';

  @override
  String get studioEyebrow => 'MARKETING AGENT / GRAPHICS STUDIO';

  @override
  String get studioHeading => 'Your next post, ready from here.';

  @override
  String get studioSubtitle => 'One photo, the right details, and your style.';

  @override
  String get studioDraftOnline => 'Draft saved online';

  @override
  String get studioImportTitle => 'Start from a listing';

  @override
  String get studioImportBadge => 'RE/MAX · TRIAL';

  @override
  String get studioImportUrlLabel => 'RE/MAX listing link';

  @override
  String get studioImportUrlHint => 'Paste RE/MAX link';

  @override
  String get studioImportAction => 'Import';

  @override
  String get studioOpenListing => 'Open listing';

  @override
  String get studioImportOr => 'Or upload photo and details below.';

  @override
  String get studioTryDemoCarla => 'Try with Carla';

  @override
  String get studioSyncTitle => 'Use this property in other services too';

  @override
  String get studioSyncHelper =>
      'When enabled, edits are synced to the team property for upcoming activities. Existing drafts stay unchanged.';

  @override
  String get studioSegProperty => 'Property';

  @override
  String get studioSegTemplate => 'Template & post';

  @override
  String get studioSegSignature => 'Your signature';

  @override
  String get studioUploadTitle => 'Upload property photo';

  @override
  String get studioUploadHint => 'JPG, PNG or WebP · max 12 MB';

  @override
  String get studioRefreshPhotoFromLink => 'Refresh photo from link';

  @override
  String get studioTitleLabel => 'Title *';

  @override
  String get studioTitleHint => 'E.g. Detached villa';

  @override
  String get studioContractLabel => 'Contract';

  @override
  String get studioContractSale => 'Sale';

  @override
  String get studioContractRent => 'Rent';

  @override
  String get studioCityLabel => 'City *';

  @override
  String get studioCityHint => 'E.g. Catania';

  @override
  String get studioAreaLabel => 'Area or address';

  @override
  String get studioAreaHint => 'E.g. Vaccarizzo';

  @override
  String get studioSqmLabel => 'Area · m²';

  @override
  String get studioRoomsLabel => 'Rooms';

  @override
  String get studioBathsLabel => 'Bathrooms';

  @override
  String get studioPriceLabel => 'Price · €';

  @override
  String get studioPricePeriodLabel => 'Price period';

  @override
  String get studioPricePeriodNone => 'Not specified';

  @override
  String get studioPricePeriodMonth => 'Per month';

  @override
  String get studioPricePeriodWeek => 'Per week';

  @override
  String get studioPricePeriodDay => 'Per day';

  @override
  String get studioEnergyLabel => 'Energy class';

  @override
  String get studioEnergyHint => 'E.g. G';

  @override
  String get studioRefLabel => 'Reference';

  @override
  String get studioRefHint => 'Property code';

  @override
  String get studioEmptyFieldsNote =>
      'Empty fields are omitted from the graphic. Total rooms and bedrooms are separate.';

  @override
  String get studioPreviewEyebrow => 'PREVIEW';

  @override
  String get studioPreviewSize => '1080 × 1350 px';

  @override
  String get studioPreviewEmptyTitle => 'Your next graphic';

  @override
  String get studioPreviewEmptySubtitle =>
      'Import a listing or upload a photo to get started.';

  @override
  String get studioTryDemoAction => 'Try with sample data';

  @override
  String get studioDownloadPng => 'Download PNG';

  @override
  String get studioDownloadJpg => 'JPG';

  @override
  String get studioDownloadAction => 'Download';

  @override
  String get studioExportPngLabel => 'PNG';

  @override
  String get studioExportJpgLabel => 'JPG';

  @override
  String get studioExportSuccess => 'Graphic exported.';

  @override
  String get studioExportError => 'Failed to export graphic.';

  @override
  String get studioPreparePost => 'Save & finish post';

  @override
  String get studioSaveDraft => 'Save draft';

  @override
  String get studioMyDraftsLink => 'My social drafts →';

  @override
  String get studioPreviewFooter =>
      'Review photo, details, and contacts before using the graphic. Complete title and city to download.';

  @override
  String get studioCopyPostData => 'Copy post details';

  @override
  String get studioSectionComingSoon =>
      'Section configurable in the full version.';

  @override
  String get studioWarnMissingTitle => 'To complete: title.';

  @override
  String get studioWarnMissingCity => 'To complete: city.';

  @override
  String get studioWarnMissingPrice => 'To complete: price.';

  @override
  String get studioWarnMissingSqm => 'To complete: area.';

  @override
  String get studioWarnMissingCover => 'Cover photo not found.';

  @override
  String get studioTemplateSelected => 'Selected';

  @override
  String get studioTemplateComingSoon => 'Coming soon';

  @override
  String get studioTemplateHint =>
      'Fonts and colours come from the chosen template.';

  @override
  String get studioPostKindLabel => 'Graphic type';

  @override
  String get studioPostKindNew => 'Just listed';

  @override
  String get studioPostKindOpenHouse => 'Open House';

  @override
  String get studioPostKindSold => 'Sold in XX days';

  @override
  String get studioOpenHouseDateLabel => 'Open House date';

  @override
  String get studioOpenHouseDateHint => 'Select date';

  @override
  String get studioOpenHouseStartLabel => 'From';

  @override
  String get studioOpenHouseEndLabel => 'To';

  @override
  String get studioSoldDaysLabel => 'Days to sell';

  @override
  String get studioSoldDaysHint => 'E.g. 14';

  @override
  String get studioFormatLabel => 'Graphic format';

  @override
  String get studioFormatVertical => 'Vertical post';

  @override
  String get studioFormatSquare => 'Square post';

  @override
  String get studioFormatStory => 'Story';

  @override
  String get studioCropHint =>
      'The photo fills the full width. Adjust framing to choose what to show.';

  @override
  String get studioCropXLabel => 'Horizontal framing';

  @override
  String get studioCropYLabel => 'Vertical framing';

  @override
  String studioPercentValue(int value) {
    return '$value%';
  }

  @override
  String studioPreviewDimensions(int width, int height) {
    return '$width × $height px';
  }

  @override
  String get studioShowPriceLabel => 'Show price';

  @override
  String get studioShowFactsLabel => 'Show area, rooms, and bathrooms';

  @override
  String get studioSignatureRestoreDemo => 'Restore sample signature';

  @override
  String get studioSignaturePortraitNote =>
      'Upload a cut-out PNG portrait: transparency is preserved. In Classic Platinum the agent overlaps the photo and blue band.';

  @override
  String get studioBrandNameLabel => 'Agent or agency name';

  @override
  String get studioBrandContactLabel => 'Contact to display';

  @override
  String get studioBrandContactHint => 'Phone, email, or website';

  @override
  String get studioBrandRoleLabel => 'Role';

  @override
  String get studioBrandRoleHint => 'E.g. Real estate agent';

  @override
  String get studioUploadPortrait => 'Upload portrait';

  @override
  String get studioReplacePortrait => 'Replace portrait';

  @override
  String get studioPortraitHint => 'Cut-out PNG · transparent background';

  @override
  String get studioPortraitLoaded => 'Portrait uploaded';

  @override
  String get studioRemovePortrait => 'Remove portrait';

  @override
  String get studioPortraitAdjustTitle => 'Adjust portrait';

  @override
  String get studioPortraitScaleLabel => 'Portrait height';

  @override
  String get studioPortraitXLabel => 'Horizontal position';

  @override
  String get studioPortraitYLabel => 'Vertical position';

  @override
  String get studioPortraitAdjustNote =>
      'Check the preview and keep text and logo clear.';

  @override
  String get studioResetPortraitPosition => 'Reset position';

  @override
  String get studioUploadLogo => 'Upload your logo';

  @override
  String get studioReplaceLogo => 'Replace logo';

  @override
  String get studioLogoHint => 'JPG, PNG, or WebP';

  @override
  String get studioLogoLoaded => 'Logo uploaded';

  @override
  String get studioRemoveLogo => 'Remove logo';

  @override
  String get studioLogoOnDarkLabel => 'Dark background for a light logo';

  @override
  String get studioTryOtherPlatinumLogo =>
      'Try the other Platinum logo version';

  @override
  String get studioSignatureFooter =>
      'Signature, photo, and latest draft are saved in your personal archive.';

  @override
  String get studioSocialTitle => 'Prepare your post';

  @override
  String get studioSocialSubtitle =>
      'Review the graphic, choose your channels, and edit the text. Saving creates a draft without publishing.';

  @override
  String get studioSocialPreviewNote =>
      'This is a snapshot of the graphic at preparation time. Later edits in Studio won\'t update the draft.';

  @override
  String get studioSocialChannelsTitle => '1. Where will you publish?';

  @override
  String get studioSocialInstagram => 'Instagram';

  @override
  String get studioSocialFacebook => 'Facebook Page';

  @override
  String get studioSocialPublishTypeLabel => 'Post type';

  @override
  String get studioSocialPublishFeed => 'Feed post';

  @override
  String get studioSocialPublishStory => 'Story';

  @override
  String get studioSocialChannelHint =>
      'Format suited for Instagram and Facebook posts.';

  @override
  String get studioSocialNoAccountWarning =>
      'No destination account connected. Publishing stays locked until we can display and verify name and profile.';

  @override
  String get studioSocialTextTitle => '2. Review the text';

  @override
  String get studioSocialCaptionLabel => 'Caption';

  @override
  String studioSocialCaptionHelper(int count) {
    return '$count/2,200 · Editable text';
  }

  @override
  String get studioSocialPublishDisabled => 'Publishing not active yet';

  @override
  String get studioSocialOpenDrafts => 'Open my social drafts →';

  @override
  String get studioSocialDraftSaved => 'Draft saved.';

  @override
  String get studioDemoDataNotSaved =>
      'Demo data is not saved. Import a listing or upload your own photo to save the draft.';

  @override
  String get studioErrPostNewRequiresSale =>
      '“Just listed” requires a property for sale.';

  @override
  String get studioErrPostSoldRequiresDays =>
      'Enter how many days it took to sell the property (1–9999).';

  @override
  String get studioErrPostSoldRequiresSale =>
      'For “Sold”, the contract must be Sale.';

  @override
  String get studioErrPostOpenHouseMissingDate => 'Select the Open House date.';

  @override
  String get studioErrPostOpenHouseInvalidTimeRange =>
      'Select an end time after the start time.';

  @override
  String get studioGoToTemplateAction => 'Go to Template & post';

  @override
  String get studioGoToPropertyAction => 'Go to Property';

  @override
  String get studioReplaceWorkOpenTitle => 'Open this work?';

  @override
  String get studioReplaceWorkNewTitle => 'Start a new graphic?';

  @override
  String get studioReplaceWorkMessage =>
      'You will lose the unsaved work currently in the Studio.';

  @override
  String get studioReplaceWorkCancel => 'Cancel';

  @override
  String get studioReplaceWorkConfirm => 'Continue';

  @override
  String get studioCropTitle => 'FRAMING';

  @override
  String get studioDownloadChooserTitle => 'How do you want to download?';

  @override
  String get studioDownloadPngSubtitle =>
      'Best quality. Keeps portrait and logo transparency.';

  @override
  String get studioDownloadJpgSubtitle =>
      'Smaller file, good for WhatsApp and email.';

  @override
  String get studioDownloadRecommended => 'Recommended';

  @override
  String get studioDownloadCancel => 'Cancel';

  @override
  String get studioRentLabel => 'Rent · €';

  @override
  String get studioImportOrManual => 'Or upload photo and details below.';

  @override
  String get studioDemoNote =>
      'Demo example: property and consultant are fictitious.';

  @override
  String get studioErrTextTooLong =>
      'The text is too long for this template and format. Shorten it or move the details to the caption.';

  @override
  String get studioErrFontUnavailable => 'Template font unavailable.';

  @override
  String get studioErrNumbersSummary =>
      'Use numbers greater than zero. Rooms and bathrooms must be whole numbers.';

  @override
  String get studioErrPositiveNumber => 'Enter a number > 0';

  @override
  String get studioErrPositiveInteger => 'Enter a whole number > 0';

  @override
  String get studioTemplatesErrorTitle => 'Templates unavailable';

  @override
  String get studioTemplatesErrorMessage => 'I can\'t load the templates.';

  @override
  String get studioRetry => 'Try again';

  @override
  String get studioGraphicHeadingNew => 'JUST LISTED';

  @override
  String get studioGraphicHeadingOpenHouse => 'OPEN HOUSE';

  @override
  String studioGraphicHeadingSoldDays(int days) {
    return 'SOLD IN $days DAYS';
  }

  @override
  String get studioGraphicHeadingSoldPlaceholder => 'SOLD IN XX DAYS';

  @override
  String get studioGraphicDatePending => 'Date';

  @override
  String get studioPriceSuffixMonth => '/mo';

  @override
  String get studioPriceSuffixWeek => '/wk';

  @override
  String get studioPriceSuffixDay => '/day';

  @override
  String get studioFactSqmUnit => 'SQM';

  @override
  String get studioFactSqmUnitShort => 'sqm';

  @override
  String studioFactRooms(int count) {
    return '$count rooms';
  }

  @override
  String get studioFactBathsSingular => '1 bath';

  @override
  String studioFactBathsPlural(int count) {
    return '$count baths';
  }

  @override
  String get studioErrImageUnsupportedFormat =>
      'Unsupported format. Use JPG, PNG or WebP.';

  @override
  String studioErrImageTooLarge(int maxMb) {
    return 'File too large (max $maxMb MB).';
  }

  @override
  String studioPhotoResolutionPx(int width, int height) {
    return 'Photo resolution: $width × $height px';
  }

  @override
  String studioPhotoUpscaleWarning(
    int width,
    int height,
    int formatWidth,
    int formatHeight,
  ) {
    return 'The photo ($width × $height px) will be upscaled for $formatWidth × $formatHeight px and may lose sharpness.';
  }

  @override
  String get studioPostDataCopied => 'Post data copied to clipboard';

  @override
  String get bozzeEyebrow => 'YOUR SOCIALS';

  @override
  String get bozzeHeading => 'From graphic to post.';

  @override
  String get bozzeSubtitle =>
      'Write the text and keep your drafts in your account.';

  @override
  String get bozzeConnectTitle => 'Connect your accounts';

  @override
  String get bozzeConnectBody =>
      'The official Meta connection is not active yet. When it is ready, you will sign in on Instagram or Facebook and authorize Casa Crew. Do not enter passwords here.';

  @override
  String get bozzeInstagramNotConnected => 'Instagram · Not connected';

  @override
  String get bozzeFacebookNotConnected => 'Facebook Page · Not connected';

  @override
  String get bozzeConnectHint =>
      'Instagram will require a professional account. For Facebook we will connect a Page. No account is connected in this trial.';

  @override
  String get bozzeAccountsTitle => 'Your accounts';

  @override
  String get bozzeInstagramRequirement => 'A professional account is required';

  @override
  String get bozzeFacebookRequirement => 'A Page is required';

  @override
  String get bozzeConnected => 'Connected';

  @override
  String get bozzeNotConnected => 'Not connected';

  @override
  String get bozzeConnect => 'Connect';

  @override
  String get bozzeDisconnect => 'Disconnect';

  @override
  String get bozzeAccountsHint =>
      'Check name and profile before publishing. Drafts are never published on their own.';

  @override
  String get bozzeDraftsTitle => 'Social drafts';

  @override
  String get bozzeCreateGraphic => 'Create a graphic';

  @override
  String get bozzeLoading => 'Loading drafts…';

  @override
  String get bozzeEmptyTitle => 'No drafts';

  @override
  String get bozzeEmptyMessage =>
      'Open a graphic or a piece of content and tap “Save draft”.';

  @override
  String get bozzeErrorTitle => 'Drafts unavailable';

  @override
  String get bozzeErrorMessage => 'Something went wrong. Try again.';

  @override
  String get draftDeleteTitle => 'Delete draft';

  @override
  String get draftDeleteMessage =>
      'Do you want to delete this draft? This action cannot be undone.';

  @override
  String get draftDeleteConfirm => 'Delete';

  @override
  String get draftDeleteCancel => 'Cancel';

  @override
  String get studioDemoDraftSaveWarning =>
      'Demo data is not saved. Import a listing or pick your own photo to save a draft.';

  @override
  String get studioErrMissingTitle => 'Enter a title.';

  @override
  String get studioErrTitleTooLong => 'The title can be at most 90 characters.';

  @override
  String get studioErrMissingCity => 'Enter the city.';

  @override
  String get studioErrInvalidSqm =>
      'Square meters must be a number greater than zero.';

  @override
  String get studioErrInvalidRooms =>
      'Rooms must be a whole number greater than zero.';

  @override
  String get studioErrInvalidBaths =>
      'Bathrooms must be a whole number greater than zero.';

  @override
  String get studioErrInvalidPrice =>
      'Price must be a number greater than zero.';

  @override
  String get studioErrBodyTooLong => 'The text can be at most 240 characters.';

  @override
  String get studioKindProperty => 'A property';

  @override
  String get studioKindTopic => 'A topic';

  @override
  String get studioSubtitleTopic => 'An idea, a photo and your style.';

  @override
  String get studioPostSectionEyebrow => 'POST TYPE';

  @override
  String get studioTopicEyebrow => 'THE TOPIC';

  @override
  String get studioTopicPhotoEyebrow => 'THE PHOTO';

  @override
  String get studioTopicCuriosita => 'Curiosities';

  @override
  String get studioTopicConsigliVendita => 'Selling tips';

  @override
  String get studioTopicConsigliAcquisto => 'Buying tips';

  @override
  String get studioTopicTitleLabel => 'Title on graphic *';

  @override
  String get studioTopicTitleHint =>
      'E.g. 5 tips to prepare your home for viewings';

  @override
  String get studioTopicTitleHelper => 'Up to 90 characters';

  @override
  String get studioTopicBodyLabel => 'Short text on graphic';

  @override
  String get studioTopicBodyHint =>
      'One or two sentences that complete the title.';

  @override
  String get studioTopicBodyHelper => 'Up to 240 characters';

  @override
  String get studioTopicUploadTitle => 'Upload your own photo';

  @override
  String get studioPreviewEmptyTopicSubtitle =>
      'Choose a topic and write a title to get started.';

  @override
  String get postSignatureTitle => 'Your signature';

  @override
  String get postSignatureNote =>
      'Your portrait appears large on the graphic. With a cut-out PNG the background stays transparent.';

  @override
  String get postLogoTitle => 'AGENCY LOGO';

  @override
  String get postLogoUpload => 'Upload or replace the logo';

  @override
  String get postLogoUploadHint => 'PNG recommended: transparency is kept.';

  @override
  String get postLogoPlatinum => 'Use RE/MAX Platinum logo';

  @override
  String get postPortraitTitle => 'CONSULTANT PHOTO';

  @override
  String get postPortraitHint =>
      'PNG recommended · JPG and WebP accepted · up to 20 MB. The background is not removed automatically.';

  @override
  String get postSignatureTextLabel => 'Name, title and contacts';

  @override
  String get postSignatureTextHint =>
      'Full name\nReal estate consultant\nPhone or website';

  @override
  String get postRemovePhoto => 'Remove content photo';

  @override
  String get postErrSignatureTooLong =>
      'Shorten your signature and contacts to keep them readable on the graphic.';

  @override
  String get bozzeFilterAll => 'All';

  @override
  String get bozzeFilterProperty => 'Property graphics';

  @override
  String get bozzeFilterTopic => 'Social content';

  @override
  String get bozzeKindProperty => 'Property graphic';

  @override
  String get bozzeKindTopic => 'Social content';

  @override
  String get draftDetailEyebrowProperty => 'DRAFT · PROPERTY GRAPHIC';

  @override
  String get draftDetailEyebrowTopic => 'DRAFT · SOCIAL CONTENT';

  @override
  String draftDetailDateBadge(String date) {
    return 'Draft · $date';
  }

  @override
  String get draftDetailCopyNote =>
      'This is a copy of the graphic at the time of preparation. Later changes in Studio do not update this draft.';

  @override
  String get draftDetailDownload => 'Download';

  @override
  String get draftDetailStep1 => '1. Where do you want to publish?';

  @override
  String get draftDetailStep2 => '2. Check the text';

  @override
  String get draftDetailStep3 => '3. Keep the draft';

  @override
  String get draftDetailSave => 'Save draft';

  @override
  String get draftDetailDelete => 'Delete draft';

  @override
  String get draftDetailStoryWarning =>
      'This graphic does not fill the Story screen. Create the vertical version in Studio. You can still save the draft as is.';

  @override
  String get bozzeEmptyPropertyTitle => 'No property graphics';

  @override
  String get bozzeEmptyPropertyMessage =>
      'Drafts created in the property Studio will appear here.';

  @override
  String get bozzeEmptyTopicTitle => 'No social content';

  @override
  String get bozzeEmptyTopicMessage =>
      'Drafts created for social topics will appear here.';

  @override
  String get sidebarPrivateSpace => 'PRIVATE SPACE';

  @override
  String get sidebarPersonalSpaceSubtitle => 'Your personal space';

  @override
  String get studioMissingSignatureTitle => 'No signature configured';

  @override
  String get studioMissingSignatureMessage =>
      'Create your signature in your profile to use it automatically in Studio and Social Content.';

  @override
  String get studioCreateSignatureButton => 'Create your signature';

  @override
  String get recentEyebrow => 'YOUR SPACE, YOUR PACE';

  @override
  String get recentHeading => 'Pick up where you left off.';

  @override
  String get recentNewWork => 'New work';

  @override
  String get recentResume => 'Resume';

  @override
  String get recentWorkSection => 'Your recent work';

  @override
  String get recentLoading => 'Loading your work…';

  @override
  String get recentErrorMessage => 'I can\'t load your work.';

  @override
  String get recentEmptyMessage =>
      'No recent work yet. Save a draft from Studio or Social content and you will find it here.';

  @override
  String get recentShowAll => 'All drafts';

  @override
  String get recentPropertyFallback => 'Your next property graphic';

  @override
  String get recentTopicFallback => 'Your next social post';

  @override
  String get studioSignatureMediaNote =>
      'Your default signature is managed in Profile. Changes here apply only to this graphic.';

  @override
  String get studioEditMediaInProfileButton => 'Manage signature in Profile';

  @override
  String get studioShowPortraitLabel => 'Show portrait';

  @override
  String get studioShowLogoLabel => 'Show agency logo';

  @override
  String get studioPreviewExpandAction => 'Expand preview';

  @override
  String get moreDebug => 'Debug';

  @override
  String get draftDetailEditGraphic => 'Edit graphic';

  @override
  String get draftDetailEditTopic => 'Edit content';

  @override
  String get recentNewWorkModalTitle => 'What are we creating?';

  @override
  String get recentNewWorkModalSubtitle => 'Choose where to start.';

  @override
  String get recentNewWorkProperty => 'A property graphic';

  @override
  String get recentNewWorkTopic => 'A social post';

  @override
  String get recentNewWorkTeamActivity => 'A team activity';

  @override
  String get recentAgendaLabelToday => 'YOUR DAY';

  @override
  String get recentAgendaLabelNext => 'NEXT APPOINTMENT';

  @override
  String get recentAgendaLoading => 'Checking your next appointment…';

  @override
  String get recentAgendaDisconnectedTitle => 'Your schedule, at a glance.';

  @override
  String get recentAgendaDisconnectedBody =>
      'Connect Google Calendar to see your next appointment here.';

  @override
  String get recentAgendaConnectCta => 'Connect calendar';

  @override
  String get recentAgendaOpenCta => 'Open schedule';

  @override
  String get recentAgendaErrorTitle => 'Schedule unavailable';

  @override
  String get recentAgendaErrorBody =>
      'The calendar is not responding. Try again shortly.';

  @override
  String get recentAgendaNoEventsTitle => 'No upcoming appointments';

  @override
  String get recentAgendaNoEventsBody =>
      'Google Calendar is connected: your next appointment will appear here.';

  @override
  String get recentEmptyFeaturedTag => 'Start here';

  @override
  String get recentEmptyFeaturedEyebrow => 'One photo, your next result';

  @override
  String get recentEmptyFeaturedTitle => 'Your next home to showcase.';

  @override
  String get recentEmptyFeaturedBody => 'Import a listing or upload a photo.';

  @override
  String get recentEmptyFeaturedCta => 'Create';

  @override
  String get recentTeamSection => 'Your team';

  @override
  String get recentTeamManage => 'Manage team';

  @override
  String get recentTeamLoading => 'Loading your team…';

  @override
  String get recentTeamError => 'Unable to load your team.';

  @override
  String get recentMaterialsSection => 'Team materials';

  @override
  String get recentMaterialsShowAll => 'See all';

  @override
  String get recentGuideTitle => 'One step at a time.';

  @override
  String get recentGuideBody =>
      'Tutorials and guides to get the most out of Casa Crew.';

  @override
  String get recentGuideCta => 'Guides & Lab';

  @override
  String get studioPostKindRentNew => 'For rent';

  @override
  String get studioPostKindRented => 'Rented';

  @override
  String get studioGraphicHeadingRentNew => 'FOR RENT';

  @override
  String studioGraphicHeadingRentedDays(int days) {
    return 'RENTED IN $days DAYS';
  }

  @override
  String get studioGraphicHeadingRentedPlaceholder => 'RENTED IN XX DAYS';

  @override
  String get recentOfflineNote =>
      'Saved drafts stay available offline. Studio and Social Content keep your work in progress.';

  @override
  String get teamEyebrow => 'YOUR CREW';

  @override
  String get teamHeading => 'What shall we prepare?';

  @override
  String get teamSubtitle =>
      'Pick a task. You review every text before using it.';

  @override
  String get teamLoadError => 'Couldn\'t load your crew.';

  @override
  String get teamLoading => 'Loading your crew…';

  @override
  String get teamRetry => 'Retry';

  @override
  String teamEditMember(String name) {
    return 'Edit $name';
  }

  @override
  String teamMemberSubtitle(String role, String character) {
    return '$role · $character';
  }

  @override
  String get teamRoleMarketing => 'Marketing';

  @override
  String get teamRoleClients => 'Client assistant';

  @override
  String get teamRoleVisits => 'Viewing assistant';

  @override
  String get teamCharacterPrecise => 'Precise';

  @override
  String get teamCharacterEmpathetic => 'Empathetic';

  @override
  String get teamCharacterBrilliant => 'Brilliant';

  @override
  String get teamTaskListing => 'Property listing';

  @override
  String get teamTaskSocialPost => 'Social post';

  @override
  String get teamTaskReelScript => 'Reel script';

  @override
  String get teamTaskFirstReply => 'First reply';

  @override
  String get teamTaskAfterVisit => 'After the viewing';

  @override
  String get teamTaskPriceRequest => 'Price enquiry';

  @override
  String get teamTaskVisitSheet => 'Viewing sheet';

  @override
  String get teamTaskPitch => '60-second pitch';

  @override
  String get teamTaskBuyerQuestions => 'Questions for the buyer';

  @override
  String get agendaEyebrow => 'SCHEDULE';

  @override
  String get agendaHeading => 'Your upcoming schedule';

  @override
  String get agendaSubtitle =>
      'Appointments and deadlines synced from your Google Calendar.';

  @override
  String get agendaLoading => 'Loading your upcoming appointments…';

  @override
  String get agendaEmptyTitle => 'No upcoming appointments';

  @override
  String get agendaEmptyBody =>
      'Google Calendar is connected: your upcoming appointments will appear here.';

  @override
  String get agendaDisconnectedTitle => 'Connect your calendar';

  @override
  String get agendaDisconnectedBody =>
      'Connect Google Calendar to see your upcoming appointments here.';

  @override
  String get agendaErrorBody =>
      'Unable to load appointments from your calendar.';

  @override
  String get agendaToday => 'Today';

  @override
  String get agendaTomorrow => 'Tomorrow';

  @override
  String get agendaAllDay => 'All day';

  @override
  String get agendaDisconnectCta => 'Disconnect calendar';
}
