import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'home_localizations_en.dart';
import 'home_localizations_it.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of HomeLocalizations
/// returned by `HomeLocalizations.of(context)`.
///
/// Applications need to include `HomeLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/home_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: HomeLocalizations.localizationsDelegates,
///   supportedLocales: HomeLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the HomeLocalizations.supportedLocales
/// property.
abstract class HomeLocalizations {
  HomeLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static HomeLocalizations? of(BuildContext context) {
    return Localizations.of<HomeLocalizations>(context, HomeLocalizations);
  }

  static const LocalizationsDelegate<HomeLocalizations> delegate =
      _HomeLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('it'),
  ];

  /// No description provided for @homeTitle.
  ///
  /// In en, this message translates to:
  /// **'Recent'**
  String get homeTitle;

  /// No description provided for @tabRecenti.
  ///
  /// In en, this message translates to:
  /// **'Recent'**
  String get tabRecenti;

  /// No description provided for @tabTeam.
  ///
  /// In en, this message translates to:
  /// **'Team'**
  String get tabTeam;

  /// No description provided for @tabStudio.
  ///
  /// In en, this message translates to:
  /// **'Graphics Studio'**
  String get tabStudio;

  /// No description provided for @tabStudioShort.
  ///
  /// In en, this message translates to:
  /// **'Graphics'**
  String get tabStudioShort;

  /// No description provided for @tabPost.
  ///
  /// In en, this message translates to:
  /// **'Social content'**
  String get tabPost;

  /// No description provided for @postEyebrow.
  ///
  /// In en, this message translates to:
  /// **'SOCIAL POST / CONTENT'**
  String get postEyebrow;

  /// No description provided for @tabBozze.
  ///
  /// In en, this message translates to:
  /// **'Drafts'**
  String get tabBozze;

  /// No description provided for @tabMore.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get tabMore;

  /// No description provided for @platinottoTitle.
  ///
  /// In en, this message translates to:
  /// **'Platinotto'**
  String get platinottoTitle;

  /// No description provided for @platinottoInputHint.
  ///
  /// In en, this message translates to:
  /// **'Tell me what you want to prepare'**
  String get platinottoInputHint;

  /// No description provided for @platinottoSend.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get platinottoSend;

  /// No description provided for @platinottoBusy.
  ///
  /// In en, this message translates to:
  /// **'Preparing your response…'**
  String get platinottoBusy;

  /// No description provided for @platinottoChooseTask.
  ///
  /// In en, this message translates to:
  /// **'Which task would you like to prepare?'**
  String get platinottoChooseTask;

  /// No description provided for @platinottoChooseProperty.
  ///
  /// In en, this message translates to:
  /// **'Which property do you mean?'**
  String get platinottoChooseProperty;

  /// No description provided for @platinottoNoProperty.
  ///
  /// In en, this message translates to:
  /// **'Create a property in Studio first.'**
  String get platinottoNoProperty;

  /// No description provided for @platinottoAskClient.
  ///
  /// In en, this message translates to:
  /// **'What is the client\'s name?'**
  String get platinottoAskClient;

  /// No description provided for @platinottoRecognized.
  ///
  /// In en, this message translates to:
  /// **'Task recognized: {task}'**
  String platinottoRecognized(String task);

  /// No description provided for @platinottoError.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Try again.'**
  String get platinottoError;

  /// No description provided for @platinottoRegenerate.
  ///
  /// In en, this message translates to:
  /// **'Regenerate'**
  String get platinottoRegenerate;

  /// No description provided for @platinottoCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get platinottoCopy;

  /// No description provided for @platinottoRestart.
  ///
  /// In en, this message translates to:
  /// **'Start over'**
  String get platinottoRestart;

  /// No description provided for @platinottoCopied.
  ///
  /// In en, this message translates to:
  /// **'Text copied'**
  String get platinottoCopied;

  /// No description provided for @platinottoUseAsCaption.
  ///
  /// In en, this message translates to:
  /// **'Use as caption'**
  String get platinottoUseAsCaption;

  /// No description provided for @platinottoOpenGraphic.
  ///
  /// In en, this message translates to:
  /// **'Open the graphic'**
  String get platinottoOpenGraphic;

  /// No description provided for @platinottoOpenStudio.
  ///
  /// In en, this message translates to:
  /// **'Open Studio'**
  String get platinottoOpenStudio;

  /// No description provided for @platinottoReplaceCaptionTitle.
  ///
  /// In en, this message translates to:
  /// **'Replace the caption?'**
  String get platinottoReplaceCaptionTitle;

  /// No description provided for @platinottoReplaceCaptionMessage.
  ///
  /// In en, this message translates to:
  /// **'The draft already has a caption: it will be replaced with this text.'**
  String get platinottoReplaceCaptionMessage;

  /// No description provided for @platinottoCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get platinottoCancel;

  /// No description provided for @platinottoReplace.
  ///
  /// In en, this message translates to:
  /// **'Replace'**
  String get platinottoReplace;

  /// No description provided for @platinottoGraphicReady.
  ///
  /// In en, this message translates to:
  /// **'I\'ll prepare the graphic for “{title}” in Studio.'**
  String platinottoGraphicReady(String title);

  /// No description provided for @platinottoCaptionSaved.
  ///
  /// In en, this message translates to:
  /// **'Caption saved in the “{title}” draft.'**
  String platinottoCaptionSaved(String title);

  /// No description provided for @platinottoGenerate.
  ///
  /// In en, this message translates to:
  /// **'Prepare the text'**
  String get platinottoAskTopicChange;
  String get platinottoTopicChangeHint;
  String get platinottoGenerate;

  /// No description provided for @platinottoTone.
  ///
  /// In en, this message translates to:
  /// **'Tone'**
  String get platinottoTone;

  /// No description provided for @platinottoSource.
  ///
  /// In en, this message translates to:
  /// **'Who writes the text'**
  String get platinottoSource;

  /// No description provided for @platinottoSourceTemplate.
  ///
  /// In en, this message translates to:
  /// **'Template'**
  String get platinottoSourceTemplate;

  /// No description provided for @platinottoSourceAi.
  ///
  /// In en, this message translates to:
  /// **'AI'**
  String get platinottoSourceAi;

  /// No description provided for @platinottoClient.
  ///
  /// In en, this message translates to:
  /// **'Client: {name}'**
  String platinottoClient(String name);

  /// No description provided for @moreAgenda.
  ///
  /// In en, this message translates to:
  /// **'Calendar'**
  String get moreAgenda;

  /// No description provided for @moreMaterials.
  ///
  /// In en, this message translates to:
  /// **'Saved materials'**
  String get moreMaterials;

  /// No description provided for @moreGallery.
  ///
  /// In en, this message translates to:
  /// **'Gallery'**
  String get moreGallery;

  /// No description provided for @moreAdmin.
  ///
  /// In en, this message translates to:
  /// **'Admin'**
  String get moreAdmin;

  /// No description provided for @moreLogout.
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get moreLogout;

  /// No description provided for @studioEyebrow.
  ///
  /// In en, this message translates to:
  /// **'MARKETING AGENT / GRAPHICS STUDIO'**
  String get studioEyebrow;

  /// No description provided for @studioHeading.
  ///
  /// In en, this message translates to:
  /// **'Your next post, ready from here.'**
  String get studioHeading;

  /// No description provided for @studioSubtitle.
  ///
  /// In en, this message translates to:
  /// **'One photo, the right details, and your style.'**
  String get studioSubtitle;

  /// No description provided for @studioDraftOnline.
  ///
  /// In en, this message translates to:
  /// **'Draft saved online'**
  String get studioDraftOnline;

  /// No description provided for @studioImportTitle.
  ///
  /// In en, this message translates to:
  /// **'Start from a listing'**
  String get studioImportTitle;

  /// No description provided for @studioImportBadge.
  ///
  /// In en, this message translates to:
  /// **'RE/MAX · TRIAL'**
  String get studioImportBadge;

  /// No description provided for @studioImportUrlLabel.
  ///
  /// In en, this message translates to:
  /// **'RE/MAX listing link'**
  String get studioImportUrlLabel;

  /// No description provided for @studioImportUrlHint.
  ///
  /// In en, this message translates to:
  /// **'Paste RE/MAX link'**
  String get studioImportUrlHint;

  /// No description provided for @studioImportAction.
  ///
  /// In en, this message translates to:
  /// **'Import'**
  String get studioImportAction;

  /// No description provided for @studioOpenListing.
  ///
  /// In en, this message translates to:
  /// **'Open listing'**
  String get studioOpenListing;

  /// No description provided for @studioImportOr.
  ///
  /// In en, this message translates to:
  /// **'Or upload photo and details below.'**
  String get studioImportOr;

  /// No description provided for @studioTryDemoCarla.
  ///
  /// In en, this message translates to:
  /// **'Try with Carla'**
  String get studioTryDemoCarla;

  /// No description provided for @studioSyncTitle.
  ///
  /// In en, this message translates to:
  /// **'Use this property in other services too'**
  String get studioSyncTitle;

  /// No description provided for @studioSyncHelper.
  ///
  /// In en, this message translates to:
  /// **'When enabled, edits are synced to the team property for upcoming activities. Existing drafts stay unchanged.'**
  String get studioSyncHelper;

  /// No description provided for @studioSegProperty.
  ///
  /// In en, this message translates to:
  /// **'Property'**
  String get studioSegProperty;

  /// No description provided for @studioSegTemplate.
  ///
  /// In en, this message translates to:
  /// **'Template & post'**
  String get studioSegTemplate;

  /// No description provided for @studioSegSignature.
  ///
  /// In en, this message translates to:
  /// **'Your signature'**
  String get studioSegSignature;

  /// No description provided for @studioUploadTitle.
  ///
  /// In en, this message translates to:
  /// **'Upload property photo'**
  String get studioUploadTitle;

  /// No description provided for @studioUploadHint.
  ///
  /// In en, this message translates to:
  /// **'JPG, PNG or WebP · max 12 MB'**
  String get studioUploadHint;

  /// No description provided for @studioRefreshPhotoFromLink.
  ///
  /// In en, this message translates to:
  /// **'Refresh photo from link'**
  String get studioRefreshPhotoFromLink;

  /// No description provided for @studioTitleLabel.
  ///
  /// In en, this message translates to:
  /// **'Title *'**
  String get studioTitleLabel;

  /// No description provided for @studioTitleHint.
  ///
  /// In en, this message translates to:
  /// **'E.g. Detached villa'**
  String get studioTitleHint;

  /// No description provided for @studioContractLabel.
  ///
  /// In en, this message translates to:
  /// **'Contract'**
  String get studioContractLabel;

  /// No description provided for @studioContractSale.
  ///
  /// In en, this message translates to:
  /// **'Sale'**
  String get studioContractSale;

  /// No description provided for @studioContractRent.
  ///
  /// In en, this message translates to:
  /// **'Rent'**
  String get studioContractRent;

  /// No description provided for @studioCityLabel.
  ///
  /// In en, this message translates to:
  /// **'City *'**
  String get studioCityLabel;

  /// No description provided for @studioCityHint.
  ///
  /// In en, this message translates to:
  /// **'E.g. Catania'**
  String get studioCityHint;

  /// No description provided for @studioAreaLabel.
  ///
  /// In en, this message translates to:
  /// **'Area or address'**
  String get studioAreaLabel;

  /// No description provided for @studioAreaHint.
  ///
  /// In en, this message translates to:
  /// **'E.g. Vaccarizzo'**
  String get studioAreaHint;

  /// No description provided for @studioSqmLabel.
  ///
  /// In en, this message translates to:
  /// **'Area · m²'**
  String get studioSqmLabel;

  /// No description provided for @studioRoomsLabel.
  ///
  /// In en, this message translates to:
  /// **'Rooms'**
  String get studioRoomsLabel;

  /// No description provided for @studioBathsLabel.
  ///
  /// In en, this message translates to:
  /// **'Bathrooms'**
  String get studioBathsLabel;

  /// No description provided for @studioPriceLabel.
  ///
  /// In en, this message translates to:
  /// **'Price · €'**
  String get studioPriceLabel;

  /// No description provided for @studioPricePeriodLabel.
  ///
  /// In en, this message translates to:
  /// **'Price period'**
  String get studioPricePeriodLabel;

  /// No description provided for @studioPricePeriodNone.
  ///
  /// In en, this message translates to:
  /// **'Not specified'**
  String get studioPricePeriodNone;

  /// No description provided for @studioPricePeriodMonth.
  ///
  /// In en, this message translates to:
  /// **'Per month'**
  String get studioPricePeriodMonth;

  /// No description provided for @studioPricePeriodWeek.
  ///
  /// In en, this message translates to:
  /// **'Per week'**
  String get studioPricePeriodWeek;

  /// No description provided for @studioPricePeriodDay.
  ///
  /// In en, this message translates to:
  /// **'Per day'**
  String get studioPricePeriodDay;

  /// No description provided for @studioEnergyLabel.
  ///
  /// In en, this message translates to:
  /// **'Energy class'**
  String get studioEnergyLabel;

  /// No description provided for @studioEnergyHint.
  ///
  /// In en, this message translates to:
  /// **'E.g. G'**
  String get studioEnergyHint;

  /// No description provided for @studioRefLabel.
  ///
  /// In en, this message translates to:
  /// **'Reference'**
  String get studioRefLabel;

  /// No description provided for @studioRefHint.
  ///
  /// In en, this message translates to:
  /// **'Property code'**
  String get studioRefHint;

  /// No description provided for @studioEmptyFieldsNote.
  ///
  /// In en, this message translates to:
  /// **'Empty fields are omitted from the graphic. Total rooms and bedrooms are separate.'**
  String get studioEmptyFieldsNote;

  /// No description provided for @studioPreviewEyebrow.
  ///
  /// In en, this message translates to:
  /// **'PREVIEW'**
  String get studioPreviewEyebrow;

  /// No description provided for @studioPreviewSize.
  ///
  /// In en, this message translates to:
  /// **'1080 × 1350 px'**
  String get studioPreviewSize;

  /// No description provided for @studioPreviewEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Your next graphic'**
  String get studioPreviewEmptyTitle;

  /// No description provided for @studioPreviewEmptySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Import a listing or upload a photo to get started.'**
  String get studioPreviewEmptySubtitle;

  /// No description provided for @studioTryDemoAction.
  ///
  /// In en, this message translates to:
  /// **'Try with sample data'**
  String get studioTryDemoAction;

  /// No description provided for @studioDownloadPng.
  ///
  /// In en, this message translates to:
  /// **'Download PNG'**
  String get studioDownloadPng;

  /// No description provided for @studioDownloadJpg.
  ///
  /// In en, this message translates to:
  /// **'JPG'**
  String get studioDownloadJpg;

  /// No description provided for @studioDownloadAction.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get studioDownloadAction;

  /// No description provided for @studioExportPngLabel.
  ///
  /// In en, this message translates to:
  /// **'PNG'**
  String get studioExportPngLabel;

  /// No description provided for @studioExportJpgLabel.
  ///
  /// In en, this message translates to:
  /// **'JPG'**
  String get studioExportJpgLabel;

  /// No description provided for @studioExportSuccess.
  ///
  /// In en, this message translates to:
  /// **'Graphic exported.'**
  String get studioExportSuccess;

  /// No description provided for @studioExportError.
  ///
  /// In en, this message translates to:
  /// **'Failed to export graphic.'**
  String get studioExportError;

  /// No description provided for @studioPreparePost.
  ///
  /// In en, this message translates to:
  /// **'Save & finish post'**
  String get studioPreparePost;

  /// No description provided for @studioSaveDraft.
  ///
  /// In en, this message translates to:
  /// **'Save draft'**
  String get studioSaveDraft;

  /// No description provided for @studioMyDraftsLink.
  ///
  /// In en, this message translates to:
  /// **'My social drafts →'**
  String get studioMyDraftsLink;

  /// No description provided for @studioPreviewFooter.
  ///
  /// In en, this message translates to:
  /// **'Review photo, details, and contacts before using the graphic. Complete title and city to download.'**
  String get studioPreviewFooter;

  /// No description provided for @studioCopyPostData.
  ///
  /// In en, this message translates to:
  /// **'Copy post details'**
  String get studioCopyPostData;

  /// No description provided for @studioSectionComingSoon.
  ///
  /// In en, this message translates to:
  /// **'Section configurable in the full version.'**
  String get studioSectionComingSoon;

  /// No description provided for @studioWarnMissingTitle.
  ///
  /// In en, this message translates to:
  /// **'To complete: title.'**
  String get studioWarnMissingTitle;

  /// No description provided for @studioWarnMissingCity.
  ///
  /// In en, this message translates to:
  /// **'To complete: city.'**
  String get studioWarnMissingCity;

  /// No description provided for @studioWarnMissingPrice.
  ///
  /// In en, this message translates to:
  /// **'To complete: price.'**
  String get studioWarnMissingPrice;

  /// No description provided for @studioWarnMissingSqm.
  ///
  /// In en, this message translates to:
  /// **'To complete: area.'**
  String get studioWarnMissingSqm;

  /// No description provided for @studioWarnMissingCover.
  ///
  /// In en, this message translates to:
  /// **'Cover photo not found.'**
  String get studioWarnMissingCover;

  /// No description provided for @studioTemplateSelected.
  ///
  /// In en, this message translates to:
  /// **'Selected'**
  String get studioTemplateSelected;

  /// No description provided for @studioTemplateComingSoon.
  ///
  /// In en, this message translates to:
  /// **'Coming soon'**
  String get studioTemplateComingSoon;

  /// No description provided for @studioTemplateHint.
  ///
  /// In en, this message translates to:
  /// **'Fonts and colours come from the chosen template.'**
  String get studioTemplateHint;

  /// No description provided for @studioPostKindLabel.
  ///
  /// In en, this message translates to:
  /// **'Graphic type'**
  String get studioPostKindLabel;

  /// No description provided for @studioPostKindNew.
  ///
  /// In en, this message translates to:
  /// **'Just listed'**
  String get studioPostKindNew;

  /// No description provided for @studioPostKindOpenHouse.
  ///
  /// In en, this message translates to:
  /// **'Open House'**
  String get studioPostKindOpenHouse;

  /// No description provided for @studioPostKindSold.
  ///
  /// In en, this message translates to:
  /// **'Sold in XX days'**
  String get studioPostKindSold;

  /// No description provided for @studioOpenHouseDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Open House date'**
  String get studioOpenHouseDateLabel;

  /// No description provided for @studioOpenHouseDateHint.
  ///
  /// In en, this message translates to:
  /// **'Select date'**
  String get studioOpenHouseDateHint;

  /// No description provided for @studioOpenHouseStartLabel.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get studioOpenHouseStartLabel;

  /// No description provided for @studioOpenHouseEndLabel.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get studioOpenHouseEndLabel;

  /// No description provided for @studioSoldDaysLabel.
  ///
  /// In en, this message translates to:
  /// **'Days to sell'**
  String get studioSoldDaysLabel;

  /// No description provided for @studioSoldDaysHint.
  ///
  /// In en, this message translates to:
  /// **'E.g. 14'**
  String get studioSoldDaysHint;

  /// No description provided for @studioFormatLabel.
  ///
  /// In en, this message translates to:
  /// **'Graphic format'**
  String get studioFormatLabel;

  /// No description provided for @studioFormatVertical.
  ///
  /// In en, this message translates to:
  /// **'Vertical post'**
  String get studioFormatVertical;

  /// No description provided for @studioFormatSquare.
  ///
  /// In en, this message translates to:
  /// **'Square post'**
  String get studioFormatSquare;

  /// No description provided for @studioFormatStory.
  ///
  /// In en, this message translates to:
  /// **'Story'**
  String get studioFormatStory;

  /// No description provided for @studioCropHint.
  ///
  /// In en, this message translates to:
  /// **'The photo fills the full width. Adjust framing to choose what to show.'**
  String get studioCropHint;

  /// No description provided for @studioCropXLabel.
  ///
  /// In en, this message translates to:
  /// **'Horizontal framing'**
  String get studioCropXLabel;

  /// No description provided for @studioCropYLabel.
  ///
  /// In en, this message translates to:
  /// **'Vertical framing'**
  String get studioCropYLabel;

  /// No description provided for @studioPercentValue.
  ///
  /// In en, this message translates to:
  /// **'{value}%'**
  String studioPercentValue(int value);

  /// No description provided for @studioPreviewDimensions.
  ///
  /// In en, this message translates to:
  /// **'{width} × {height} px'**
  String studioPreviewDimensions(int width, int height);

  /// No description provided for @studioShowPriceLabel.
  ///
  /// In en, this message translates to:
  /// **'Show price'**
  String get studioShowPriceLabel;

  /// No description provided for @studioShowFactsLabel.
  ///
  /// In en, this message translates to:
  /// **'Show area, rooms, and bathrooms'**
  String get studioShowFactsLabel;

  /// No description provided for @studioSignatureRestoreDemo.
  ///
  /// In en, this message translates to:
  /// **'Restore sample signature'**
  String get studioSignatureRestoreDemo;

  /// No description provided for @studioSignaturePortraitNote.
  ///
  /// In en, this message translates to:
  /// **'Upload a cut-out PNG portrait: transparency is preserved. In Classic Platinum the agent overlaps the photo and blue band.'**
  String get studioSignaturePortraitNote;

  /// No description provided for @studioBrandNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Agent or agency name'**
  String get studioBrandNameLabel;

  /// No description provided for @studioBrandContactLabel.
  ///
  /// In en, this message translates to:
  /// **'Contact to display'**
  String get studioBrandContactLabel;

  /// No description provided for @studioBrandContactHint.
  ///
  /// In en, this message translates to:
  /// **'Phone, email, or website'**
  String get studioBrandContactHint;

  /// No description provided for @studioBrandRoleLabel.
  ///
  /// In en, this message translates to:
  /// **'Role'**
  String get studioBrandRoleLabel;

  /// No description provided for @studioBrandRoleHint.
  ///
  /// In en, this message translates to:
  /// **'E.g. Real estate agent'**
  String get studioBrandRoleHint;

  /// No description provided for @studioUploadPortrait.
  ///
  /// In en, this message translates to:
  /// **'Upload portrait'**
  String get studioUploadPortrait;

  /// No description provided for @studioReplacePortrait.
  ///
  /// In en, this message translates to:
  /// **'Replace portrait'**
  String get studioReplacePortrait;

  /// No description provided for @studioPortraitHint.
  ///
  /// In en, this message translates to:
  /// **'Cut-out PNG · transparent background'**
  String get studioPortraitHint;

  /// No description provided for @studioPortraitLoaded.
  ///
  /// In en, this message translates to:
  /// **'Portrait uploaded'**
  String get studioPortraitLoaded;

  /// No description provided for @studioRemovePortrait.
  ///
  /// In en, this message translates to:
  /// **'Remove portrait'**
  String get studioRemovePortrait;

  /// No description provided for @studioPortraitAdjustTitle.
  ///
  /// In en, this message translates to:
  /// **'Adjust portrait'**
  String get studioPortraitAdjustTitle;

  /// No description provided for @studioPortraitScaleLabel.
  ///
  /// In en, this message translates to:
  /// **'Portrait height'**
  String get studioPortraitScaleLabel;

  /// No description provided for @studioPortraitXLabel.
  ///
  /// In en, this message translates to:
  /// **'Horizontal position'**
  String get studioPortraitXLabel;

  /// No description provided for @studioPortraitYLabel.
  ///
  /// In en, this message translates to:
  /// **'Vertical position'**
  String get studioPortraitYLabel;

  /// No description provided for @studioPortraitAdjustNote.
  ///
  /// In en, this message translates to:
  /// **'Check the preview and keep text and logo clear.'**
  String get studioPortraitAdjustNote;

  /// No description provided for @studioResetPortraitPosition.
  ///
  /// In en, this message translates to:
  /// **'Reset position'**
  String get studioResetPortraitPosition;

  /// No description provided for @studioUploadLogo.
  ///
  /// In en, this message translates to:
  /// **'Upload your logo'**
  String get studioUploadLogo;

  /// No description provided for @studioReplaceLogo.
  ///
  /// In en, this message translates to:
  /// **'Replace logo'**
  String get studioReplaceLogo;

  /// No description provided for @studioLogoHint.
  ///
  /// In en, this message translates to:
  /// **'JPG, PNG, or WebP'**
  String get studioLogoHint;

  /// No description provided for @studioLogoLoaded.
  ///
  /// In en, this message translates to:
  /// **'Logo uploaded'**
  String get studioLogoLoaded;

  /// No description provided for @studioRemoveLogo.
  ///
  /// In en, this message translates to:
  /// **'Remove logo'**
  String get studioRemoveLogo;

  /// No description provided for @studioLogoOnDarkLabel.
  ///
  /// In en, this message translates to:
  /// **'Dark background for a light logo'**
  String get studioLogoOnDarkLabel;

  /// No description provided for @studioTryOtherPlatinumLogo.
  ///
  /// In en, this message translates to:
  /// **'Try the other Platinum logo version'**
  String get studioTryOtherPlatinumLogo;

  /// No description provided for @studioSignatureFooter.
  ///
  /// In en, this message translates to:
  /// **'Signature, photo, and latest draft are saved in your personal archive.'**
  String get studioSignatureFooter;

  /// No description provided for @studioSocialTitle.
  ///
  /// In en, this message translates to:
  /// **'Prepare your post'**
  String get studioSocialTitle;

  /// No description provided for @studioSocialSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Review the graphic, choose your channels, and edit the text. Saving creates a draft without publishing.'**
  String get studioSocialSubtitle;

  /// No description provided for @studioSocialPreviewNote.
  ///
  /// In en, this message translates to:
  /// **'This is a snapshot of the graphic at preparation time. Later edits in Studio won\'t update the draft.'**
  String get studioSocialPreviewNote;

  /// No description provided for @studioSocialChannelsTitle.
  ///
  /// In en, this message translates to:
  /// **'1. Where will you publish?'**
  String get studioSocialChannelsTitle;

  /// No description provided for @studioSocialInstagram.
  ///
  /// In en, this message translates to:
  /// **'Instagram'**
  String get studioSocialInstagram;

  /// No description provided for @studioSocialFacebook.
  ///
  /// In en, this message translates to:
  /// **'Facebook Page'**
  String get studioSocialFacebook;

  /// No description provided for @studioSocialPublishTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Post type'**
  String get studioSocialPublishTypeLabel;

  /// No description provided for @studioSocialPublishFeed.
  ///
  /// In en, this message translates to:
  /// **'Feed post'**
  String get studioSocialPublishFeed;

  /// No description provided for @studioSocialPublishStory.
  ///
  /// In en, this message translates to:
  /// **'Story'**
  String get studioSocialPublishStory;

  /// No description provided for @studioSocialChannelHint.
  ///
  /// In en, this message translates to:
  /// **'Format suited for Instagram and Facebook posts.'**
  String get studioSocialChannelHint;

  /// No description provided for @studioSocialNoAccountWarning.
  ///
  /// In en, this message translates to:
  /// **'No destination account connected. Publishing stays locked until we can display and verify name and profile.'**
  String get studioSocialNoAccountWarning;

  /// No description provided for @studioSocialTextTitle.
  ///
  /// In en, this message translates to:
  /// **'2. Review the text'**
  String get studioSocialTextTitle;

  /// No description provided for @studioSocialCaptionLabel.
  ///
  /// In en, this message translates to:
  /// **'Caption'**
  String get studioSocialCaptionLabel;

  /// No description provided for @studioSocialCaptionHelper.
  ///
  /// In en, this message translates to:
  /// **'{count}/2,200 · Editable text'**
  String studioSocialCaptionHelper(int count);

  /// No description provided for @studioSocialPublishDisabled.
  ///
  /// In en, this message translates to:
  /// **'Publishing not active yet'**
  String get studioSocialPublishDisabled;

  /// No description provided for @studioSocialOpenDrafts.
  ///
  /// In en, this message translates to:
  /// **'Open my social drafts →'**
  String get studioSocialOpenDrafts;

  /// No description provided for @studioSocialDraftSaved.
  ///
  /// In en, this message translates to:
  /// **'Draft saved.'**
  String get studioSocialDraftSaved;

  /// No description provided for @studioDemoDataNotSaved.
  ///
  /// In en, this message translates to:
  /// **'Demo data is not saved. Import a listing or upload your own photo to save the draft.'**
  String get studioDemoDataNotSaved;

  /// No description provided for @studioErrPostNewRequiresSale.
  ///
  /// In en, this message translates to:
  /// **'“Just listed” requires a property for sale.'**
  String get studioErrPostNewRequiresSale;

  /// No description provided for @studioErrPostSoldRequiresDays.
  ///
  /// In en, this message translates to:
  /// **'Enter how many days it took to sell the property (1–9999).'**
  String get studioErrPostSoldRequiresDays;

  /// No description provided for @studioErrPostSoldRequiresSale.
  ///
  /// In en, this message translates to:
  /// **'For “Sold”, the contract must be Sale.'**
  String get studioErrPostSoldRequiresSale;

  /// No description provided for @studioErrPostOpenHouseMissingDate.
  ///
  /// In en, this message translates to:
  /// **'Select the Open House date.'**
  String get studioErrPostOpenHouseMissingDate;

  /// No description provided for @studioErrPostOpenHouseInvalidTimeRange.
  ///
  /// In en, this message translates to:
  /// **'Select an end time after the start time.'**
  String get studioErrPostOpenHouseInvalidTimeRange;

  /// No description provided for @studioGoToTemplateAction.
  ///
  /// In en, this message translates to:
  /// **'Go to Template & post'**
  String get studioGoToTemplateAction;

  /// No description provided for @studioGoToPropertyAction.
  ///
  /// In en, this message translates to:
  /// **'Go to Property'**
  String get studioGoToPropertyAction;

  /// No description provided for @studioReplaceWorkOpenTitle.
  ///
  /// In en, this message translates to:
  /// **'Open this work?'**
  String get studioReplaceWorkOpenTitle;

  /// No description provided for @studioReplaceWorkNewTitle.
  ///
  /// In en, this message translates to:
  /// **'Start a new graphic?'**
  String get studioReplaceWorkNewTitle;

  /// No description provided for @studioReplaceWorkMessage.
  ///
  /// In en, this message translates to:
  /// **'You will lose the unsaved work currently in the Studio.'**
  String get studioReplaceWorkMessage;

  /// No description provided for @studioReplaceWorkCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get studioReplaceWorkCancel;

  /// No description provided for @studioReplaceWorkConfirm.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get studioReplaceWorkConfirm;

  /// No description provided for @studioCropTitle.
  ///
  /// In en, this message translates to:
  /// **'FRAMING'**
  String get studioCropTitle;

  /// No description provided for @studioDownloadChooserTitle.
  ///
  /// In en, this message translates to:
  /// **'How do you want to download?'**
  String get studioDownloadChooserTitle;

  /// No description provided for @studioDownloadPngSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Best quality. Keeps portrait and logo transparency.'**
  String get studioDownloadPngSubtitle;

  /// No description provided for @studioDownloadJpgSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Smaller file, good for WhatsApp and email.'**
  String get studioDownloadJpgSubtitle;

  /// No description provided for @studioDownloadRecommended.
  ///
  /// In en, this message translates to:
  /// **'Recommended'**
  String get studioDownloadRecommended;

  /// No description provided for @studioDownloadCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get studioDownloadCancel;

  /// No description provided for @studioRentLabel.
  ///
  /// In en, this message translates to:
  /// **'Rent · €'**
  String get studioRentLabel;

  /// No description provided for @studioImportOrManual.
  ///
  /// In en, this message translates to:
  /// **'Or upload photo and details below.'**
  String get studioImportOrManual;

  /// No description provided for @studioDemoNote.
  ///
  /// In en, this message translates to:
  /// **'Demo example: property and consultant are fictitious.'**
  String get studioDemoNote;

  /// No description provided for @studioErrTextTooLong.
  ///
  /// In en, this message translates to:
  /// **'The text is too long for this template and format. Shorten it or move the details to the caption.'**
  String get studioErrTextTooLong;

  /// No description provided for @studioErrFontUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Template font unavailable.'**
  String get studioErrFontUnavailable;

  /// No description provided for @studioErrNumbersSummary.
  ///
  /// In en, this message translates to:
  /// **'Use numbers greater than zero. Rooms and bathrooms must be whole numbers.'**
  String get studioErrNumbersSummary;

  /// No description provided for @studioErrPositiveNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter a number > 0'**
  String get studioErrPositiveNumber;

  /// No description provided for @studioErrPositiveInteger.
  ///
  /// In en, this message translates to:
  /// **'Enter a whole number > 0'**
  String get studioErrPositiveInteger;

  /// No description provided for @studioTemplatesErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'Templates unavailable'**
  String get studioTemplatesErrorTitle;

  /// No description provided for @studioTemplatesErrorMessage.
  ///
  /// In en, this message translates to:
  /// **'I can\'t load the templates.'**
  String get studioTemplatesErrorMessage;

  /// No description provided for @studioRetry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get studioRetry;

  /// No description provided for @studioGraphicHeadingNew.
  ///
  /// In en, this message translates to:
  /// **'JUST LISTED'**
  String get studioGraphicHeadingNew;

  /// No description provided for @studioGraphicHeadingOpenHouse.
  ///
  /// In en, this message translates to:
  /// **'OPEN HOUSE'**
  String get studioGraphicHeadingOpenHouse;

  /// No description provided for @studioGraphicHeadingSoldDays.
  ///
  /// In en, this message translates to:
  /// **'SOLD IN {days} DAYS'**
  String studioGraphicHeadingSoldDays(int days);

  /// No description provided for @studioGraphicHeadingSoldPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'SOLD IN XX DAYS'**
  String get studioGraphicHeadingSoldPlaceholder;

  /// No description provided for @studioGraphicDatePending.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get studioGraphicDatePending;

  /// No description provided for @studioPriceSuffixMonth.
  ///
  /// In en, this message translates to:
  /// **'/mo'**
  String get studioPriceSuffixMonth;

  /// No description provided for @studioPriceSuffixWeek.
  ///
  /// In en, this message translates to:
  /// **'/wk'**
  String get studioPriceSuffixWeek;

  /// No description provided for @studioPriceSuffixDay.
  ///
  /// In en, this message translates to:
  /// **'/day'**
  String get studioPriceSuffixDay;

  /// No description provided for @studioFactSqmUnit.
  ///
  /// In en, this message translates to:
  /// **'SQM'**
  String get studioFactSqmUnit;

  /// No description provided for @studioFactSqmUnitShort.
  ///
  /// In en, this message translates to:
  /// **'sqm'**
  String get studioFactSqmUnitShort;

  /// No description provided for @studioFactRooms.
  ///
  /// In en, this message translates to:
  /// **'{count} rooms'**
  String studioFactRooms(int count);

  /// No description provided for @studioFactBathsSingular.
  ///
  /// In en, this message translates to:
  /// **'1 bath'**
  String get studioFactBathsSingular;

  /// No description provided for @studioFactBathsPlural.
  ///
  /// In en, this message translates to:
  /// **'{count} baths'**
  String studioFactBathsPlural(int count);

  /// No description provided for @studioErrImageUnsupportedFormat.
  ///
  /// In en, this message translates to:
  /// **'Unsupported format. Use JPG, PNG or WebP.'**
  String get studioErrImageUnsupportedFormat;

  /// No description provided for @studioErrImageTooLarge.
  ///
  /// In en, this message translates to:
  /// **'File too large (max {maxMb} MB).'**
  String studioErrImageTooLarge(int maxMb);

  /// No description provided for @studioPhotoResolutionPx.
  ///
  /// In en, this message translates to:
  /// **'Photo resolution: {width} × {height} px'**
  String studioPhotoResolutionPx(int width, int height);

  /// No description provided for @studioPhotoUpscaleWarning.
  ///
  /// In en, this message translates to:
  /// **'The photo ({width} × {height} px) will be upscaled for {formatWidth} × {formatHeight} px and may lose sharpness.'**
  String studioPhotoUpscaleWarning(
    int width,
    int height,
    int formatWidth,
    int formatHeight,
  );

  /// No description provided for @studioPostDataCopied.
  ///
  /// In en, this message translates to:
  /// **'Post data copied to clipboard'**
  String get studioPostDataCopied;

  /// No description provided for @bozzeEyebrow.
  ///
  /// In en, this message translates to:
  /// **'YOUR SOCIALS'**
  String get bozzeEyebrow;

  /// No description provided for @bozzeHeading.
  ///
  /// In en, this message translates to:
  /// **'From graphic to post.'**
  String get bozzeHeading;

  /// No description provided for @bozzeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Write the text and keep your drafts in your account.'**
  String get bozzeSubtitle;

  /// No description provided for @bozzeConnectTitle.
  ///
  /// In en, this message translates to:
  /// **'Connect your accounts'**
  String get bozzeConnectTitle;

  /// No description provided for @bozzeConnectBody.
  ///
  /// In en, this message translates to:
  /// **'The official Meta connection is not active yet. When it is ready, you will sign in on Instagram or Facebook and authorize Casa Crew. Do not enter passwords here.'**
  String get bozzeConnectBody;

  /// No description provided for @bozzeInstagramNotConnected.
  ///
  /// In en, this message translates to:
  /// **'Instagram · Not connected'**
  String get bozzeInstagramNotConnected;

  /// No description provided for @bozzeFacebookNotConnected.
  ///
  /// In en, this message translates to:
  /// **'Facebook Page · Not connected'**
  String get bozzeFacebookNotConnected;

  /// No description provided for @bozzeConnectHint.
  ///
  /// In en, this message translates to:
  /// **'Instagram will require a professional account. For Facebook we will connect a Page. No account is connected in this trial.'**
  String get bozzeConnectHint;

  /// No description provided for @bozzeAccountsTitle.
  ///
  /// In en, this message translates to:
  /// **'Your accounts'**
  String get bozzeAccountsTitle;

  /// No description provided for @bozzeInstagramRequirement.
  ///
  /// In en, this message translates to:
  /// **'A professional account is required'**
  String get bozzeInstagramRequirement;

  /// No description provided for @bozzeFacebookRequirement.
  ///
  /// In en, this message translates to:
  /// **'A Page is required'**
  String get bozzeFacebookRequirement;

  /// No description provided for @bozzeConnected.
  ///
  /// In en, this message translates to:
  /// **'Connected'**
  String get bozzeConnected;

  /// No description provided for @bozzeNotConnected.
  ///
  /// In en, this message translates to:
  /// **'Not connected'**
  String get bozzeNotConnected;

  /// No description provided for @bozzeConnect.
  ///
  /// In en, this message translates to:
  /// **'Connect'**
  String get bozzeConnect;

  /// No description provided for @bozzeDisconnect.
  ///
  /// In en, this message translates to:
  /// **'Disconnect'**
  String get bozzeDisconnect;

  /// No description provided for @bozzeAccountsHint.
  ///
  /// In en, this message translates to:
  /// **'Check name and profile before publishing. Drafts are never published on their own.'**
  String get bozzeAccountsHint;

  /// No description provided for @bozzeDraftsTitle.
  ///
  /// In en, this message translates to:
  /// **'Social drafts'**
  String get bozzeDraftsTitle;

  /// No description provided for @bozzeCreateGraphic.
  ///
  /// In en, this message translates to:
  /// **'Create a graphic'**
  String get bozzeCreateGraphic;

  /// No description provided for @bozzeLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading drafts…'**
  String get bozzeLoading;

  /// No description provided for @bozzeEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No drafts'**
  String get bozzeEmptyTitle;

  /// No description provided for @bozzeEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Open a graphic or a piece of content and tap “Save draft”.'**
  String get bozzeEmptyMessage;

  /// No description provided for @bozzeErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'Drafts unavailable'**
  String get bozzeErrorTitle;

  /// No description provided for @bozzeErrorMessage.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Try again.'**
  String get bozzeErrorMessage;

  /// No description provided for @draftDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete draft'**
  String get draftDeleteTitle;

  /// No description provided for @draftDeleteMessage.
  ///
  /// In en, this message translates to:
  /// **'Do you want to delete this draft? This action cannot be undone.'**
  String get draftDeleteMessage;

  /// No description provided for @draftDeleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get draftDeleteConfirm;

  /// No description provided for @draftDeleteCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get draftDeleteCancel;

  /// No description provided for @studioDemoDraftSaveWarning.
  ///
  /// In en, this message translates to:
  /// **'Demo data is not saved. Import a listing or pick your own photo to save a draft.'**
  String get studioDemoDraftSaveWarning;

  /// No description provided for @studioErrMissingTitle.
  ///
  /// In en, this message translates to:
  /// **'Enter a title.'**
  String get studioErrMissingTitle;

  /// No description provided for @studioErrTitleTooLong.
  ///
  /// In en, this message translates to:
  /// **'The title can be at most 90 characters.'**
  String get studioErrTitleTooLong;

  /// No description provided for @studioErrMissingCity.
  ///
  /// In en, this message translates to:
  /// **'Enter the city.'**
  String get studioErrMissingCity;

  /// No description provided for @studioErrInvalidSqm.
  ///
  /// In en, this message translates to:
  /// **'Square meters must be a number greater than zero.'**
  String get studioErrInvalidSqm;

  /// No description provided for @studioErrInvalidRooms.
  ///
  /// In en, this message translates to:
  /// **'Rooms must be a whole number greater than zero.'**
  String get studioErrInvalidRooms;

  /// No description provided for @studioErrInvalidBaths.
  ///
  /// In en, this message translates to:
  /// **'Bathrooms must be a whole number greater than zero.'**
  String get studioErrInvalidBaths;

  /// No description provided for @studioErrInvalidPrice.
  ///
  /// In en, this message translates to:
  /// **'Price must be a number greater than zero.'**
  String get studioErrInvalidPrice;

  /// No description provided for @studioErrBodyTooLong.
  ///
  /// In en, this message translates to:
  /// **'The text can be at most 240 characters.'**
  String get studioErrBodyTooLong;

  /// No description provided for @studioKindProperty.
  ///
  /// In en, this message translates to:
  /// **'A property'**
  String get studioKindProperty;

  /// No description provided for @studioKindTopic.
  ///
  /// In en, this message translates to:
  /// **'A topic'**
  String get studioKindTopic;

  /// No description provided for @studioSubtitleTopic.
  ///
  /// In en, this message translates to:
  /// **'An idea, a photo and your style.'**
  String get studioSubtitleTopic;

  /// No description provided for @studioPostSectionEyebrow.
  ///
  /// In en, this message translates to:
  /// **'POST TYPE'**
  String get studioPostSectionEyebrow;

  /// No description provided for @studioTopicEyebrow.
  ///
  /// In en, this message translates to:
  /// **'THE TOPIC'**
  String get studioTopicEyebrow;

  /// No description provided for @studioTopicPhotoEyebrow.
  ///
  /// In en, this message translates to:
  /// **'THE PHOTO'**
  String get studioTopicPhotoEyebrow;

  /// No description provided for @studioTopicCuriosita.
  ///
  /// In en, this message translates to:
  /// **'Curiosities'**
  String get studioTopicCuriosita;

  /// No description provided for @studioTopicConsigliVendita.
  ///
  /// In en, this message translates to:
  /// **'Selling tips'**
  String get studioTopicConsigliVendita;

  /// No description provided for @studioTopicConsigliAcquisto.
  ///
  /// In en, this message translates to:
  /// **'Buying tips'**
  String get studioTopicConsigliAcquisto;

  /// No description provided for @studioTopicTitleLabel.
  ///
  /// In en, this message translates to:
  /// **'Title on graphic *'**
  String get studioTopicTitleLabel;

  /// No description provided for @studioTopicTitleHint.
  ///
  /// In en, this message translates to:
  /// **'E.g. 5 tips to prepare your home for viewings'**
  String get studioTopicTitleHint;

  /// No description provided for @studioTopicTitleHelper.
  ///
  /// In en, this message translates to:
  /// **'Up to 90 characters'**
  String get studioTopicTitleHelper;

  /// No description provided for @studioTopicBodyLabel.
  ///
  /// In en, this message translates to:
  /// **'Short text on graphic'**
  String get studioTopicBodyLabel;

  /// No description provided for @studioTopicBodyHint.
  ///
  /// In en, this message translates to:
  /// **'One or two sentences that complete the title.'**
  String get studioTopicBodyHint;

  /// No description provided for @studioTopicBodyHelper.
  ///
  /// In en, this message translates to:
  /// **'Up to 240 characters'**
  String get studioTopicBodyHelper;

  /// No description provided for @studioTopicUploadTitle.
  ///
  /// In en, this message translates to:
  /// **'Upload your own photo'**
  String get studioTopicUploadTitle;

  /// No description provided for @studioPreviewEmptyTopicSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose a topic and write a title to get started.'**
  String get studioPreviewEmptyTopicSubtitle;

  /// No description provided for @postSignatureTitle.
  ///
  /// In en, this message translates to:
  /// **'Your signature'**
  String get postSignatureTitle;

  /// No description provided for @postSignatureNote.
  ///
  /// In en, this message translates to:
  /// **'Your portrait appears large on the graphic. With a cut-out PNG the background stays transparent.'**
  String get postSignatureNote;

  /// No description provided for @postLogoTitle.
  ///
  /// In en, this message translates to:
  /// **'AGENCY LOGO'**
  String get postLogoTitle;

  /// No description provided for @postLogoUpload.
  ///
  /// In en, this message translates to:
  /// **'Upload or replace the logo'**
  String get postLogoUpload;

  /// No description provided for @postLogoUploadHint.
  ///
  /// In en, this message translates to:
  /// **'PNG recommended: transparency is kept.'**
  String get postLogoUploadHint;

  /// No description provided for @postLogoPlatinum.
  ///
  /// In en, this message translates to:
  /// **'Use RE/MAX Platinum logo'**
  String get postLogoPlatinum;

  /// No description provided for @postPortraitTitle.
  ///
  /// In en, this message translates to:
  /// **'CONSULTANT PHOTO'**
  String get postPortraitTitle;

  /// No description provided for @postPortraitHint.
  ///
  /// In en, this message translates to:
  /// **'PNG recommended · JPG and WebP accepted · up to 20 MB. The background is not removed automatically.'**
  String get postPortraitHint;

  /// No description provided for @postSignatureTextLabel.
  ///
  /// In en, this message translates to:
  /// **'Name, title and contacts'**
  String get postSignatureTextLabel;

  /// No description provided for @postSignatureTextHint.
  ///
  /// In en, this message translates to:
  /// **'Full name\nReal estate consultant\nPhone or website'**
  String get postSignatureTextHint;

  /// No description provided for @postRemovePhoto.
  ///
  /// In en, this message translates to:
  /// **'Remove content photo'**
  String get postRemovePhoto;

  /// No description provided for @postErrSignatureTooLong.
  ///
  /// In en, this message translates to:
  /// **'Shorten your signature and contacts to keep them readable on the graphic.'**
  String get postErrSignatureTooLong;

  /// No description provided for @bozzeFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get bozzeFilterAll;

  /// No description provided for @bozzeFilterProperty.
  ///
  /// In en, this message translates to:
  /// **'Property graphics'**
  String get bozzeFilterProperty;

  /// No description provided for @bozzeFilterTopic.
  ///
  /// In en, this message translates to:
  /// **'Social content'**
  String get bozzeFilterTopic;

  /// No description provided for @bozzeKindProperty.
  ///
  /// In en, this message translates to:
  /// **'Property graphic'**
  String get bozzeKindProperty;

  /// No description provided for @bozzeKindTopic.
  ///
  /// In en, this message translates to:
  /// **'Social content'**
  String get bozzeKindTopic;

  /// No description provided for @draftDetailEyebrowProperty.
  ///
  /// In en, this message translates to:
  /// **'DRAFT · PROPERTY GRAPHIC'**
  String get draftDetailEyebrowProperty;

  /// No description provided for @draftDetailEyebrowTopic.
  ///
  /// In en, this message translates to:
  /// **'DRAFT · SOCIAL CONTENT'**
  String get draftDetailEyebrowTopic;

  /// No description provided for @draftDetailDateBadge.
  ///
  /// In en, this message translates to:
  /// **'Draft · {date}'**
  String draftDetailDateBadge(String date);

  /// No description provided for @draftDetailCopyNote.
  ///
  /// In en, this message translates to:
  /// **'This is a copy of the graphic at the time of preparation. Later changes in Studio do not update this draft.'**
  String get draftDetailCopyNote;

  /// No description provided for @draftDetailDownload.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get draftDetailDownload;

  /// No description provided for @draftDetailStep1.
  ///
  /// In en, this message translates to:
  /// **'1. Where do you want to publish?'**
  String get draftDetailStep1;

  /// No description provided for @draftDetailStep2.
  ///
  /// In en, this message translates to:
  /// **'2. Check the text'**
  String get draftDetailStep2;

  /// No description provided for @draftDetailStep3.
  ///
  /// In en, this message translates to:
  /// **'3. Keep the draft'**
  String get draftDetailStep3;

  /// No description provided for @draftDetailSave.
  ///
  /// In en, this message translates to:
  /// **'Save draft'**
  String get draftDetailSave;

  /// No description provided for @draftDetailDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete draft'**
  String get draftDetailDelete;

  /// No description provided for @draftDetailStoryWarning.
  ///
  /// In en, this message translates to:
  /// **'This graphic does not fill the Story screen. Create the vertical version in Studio. You can still save the draft as is.'**
  String get draftDetailStoryWarning;

  /// No description provided for @bozzeEmptyPropertyTitle.
  ///
  /// In en, this message translates to:
  /// **'No property graphics'**
  String get bozzeEmptyPropertyTitle;

  /// No description provided for @bozzeEmptyPropertyMessage.
  ///
  /// In en, this message translates to:
  /// **'Drafts created in the property Studio will appear here.'**
  String get bozzeEmptyPropertyMessage;

  /// No description provided for @bozzeEmptyTopicTitle.
  ///
  /// In en, this message translates to:
  /// **'No social content'**
  String get bozzeEmptyTopicTitle;

  /// No description provided for @bozzeEmptyTopicMessage.
  ///
  /// In en, this message translates to:
  /// **'Drafts created for social topics will appear here.'**
  String get bozzeEmptyTopicMessage;

  /// No description provided for @sidebarPrivateSpace.
  ///
  /// In en, this message translates to:
  /// **'PRIVATE SPACE'**
  String get sidebarPrivateSpace;

  /// No description provided for @sidebarPersonalSpaceSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your personal space'**
  String get sidebarPersonalSpaceSubtitle;

  /// No description provided for @studioMissingSignatureTitle.
  ///
  /// In en, this message translates to:
  /// **'No signature configured'**
  String get studioMissingSignatureTitle;

  /// No description provided for @studioMissingSignatureMessage.
  ///
  /// In en, this message translates to:
  /// **'Create your signature in your profile to use it automatically in Studio and Social Content.'**
  String get studioMissingSignatureMessage;

  /// No description provided for @studioCreateSignatureButton.
  ///
  /// In en, this message translates to:
  /// **'Create your signature'**
  String get studioCreateSignatureButton;

  /// No description provided for @recentEyebrow.
  ///
  /// In en, this message translates to:
  /// **'YOUR SPACE, YOUR PACE'**
  String get recentEyebrow;

  /// No description provided for @recentHeading.
  ///
  /// In en, this message translates to:
  /// **'Pick up where you left off.'**
  String get recentHeading;

  /// No description provided for @recentNewWork.
  ///
  /// In en, this message translates to:
  /// **'New work'**
  String get recentNewWork;

  /// No description provided for @recentResume.
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get recentResume;

  /// No description provided for @recentWorkSection.
  ///
  /// In en, this message translates to:
  /// **'Your recent work'**
  String get recentWorkSection;

  /// No description provided for @recentLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading your work…'**
  String get recentLoading;

  /// No description provided for @recentErrorMessage.
  ///
  /// In en, this message translates to:
  /// **'I can\'t load your work.'**
  String get recentErrorMessage;

  /// No description provided for @recentEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'No recent work yet. Save a draft from Studio or Social content and you will find it here.'**
  String get recentEmptyMessage;

  /// No description provided for @recentShowAll.
  ///
  /// In en, this message translates to:
  /// **'All drafts'**
  String get recentShowAll;

  /// No description provided for @recentPropertyFallback.
  ///
  /// In en, this message translates to:
  /// **'Your next property graphic'**
  String get recentPropertyFallback;

  /// No description provided for @recentTopicFallback.
  ///
  /// In en, this message translates to:
  /// **'Your next social post'**
  String get recentTopicFallback;

  /// No description provided for @studioSignatureMediaNote.
  ///
  /// In en, this message translates to:
  /// **'Your default signature is managed in Profile. Changes here apply only to this graphic.'**
  String get studioSignatureMediaNote;

  /// No description provided for @studioEditMediaInProfileButton.
  ///
  /// In en, this message translates to:
  /// **'Manage signature in Profile'**
  String get studioEditMediaInProfileButton;

  /// No description provided for @studioShowPortraitLabel.
  ///
  /// In en, this message translates to:
  /// **'Show portrait'**
  String get studioShowPortraitLabel;

  /// No description provided for @studioShowLogoLabel.
  ///
  /// In en, this message translates to:
  /// **'Show agency logo'**
  String get studioShowLogoLabel;

  /// No description provided for @studioPreviewExpandAction.
  ///
  /// In en, this message translates to:
  /// **'Expand preview'**
  String get studioPreviewExpandAction;

  /// No description provided for @moreDebug.
  ///
  /// In en, this message translates to:
  /// **'Debug'**
  String get moreDebug;

  /// No description provided for @draftDetailEditGraphic.
  ///
  /// In en, this message translates to:
  /// **'Edit graphic'**
  String get draftDetailEditGraphic;

  /// No description provided for @draftDetailEditTopic.
  ///
  /// In en, this message translates to:
  /// **'Edit content'**
  String get draftDetailEditTopic;

  /// No description provided for @recentNewWorkModalTitle.
  ///
  /// In en, this message translates to:
  /// **'What are we creating?'**
  String get recentNewWorkModalTitle;

  /// No description provided for @recentNewWorkModalSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose where to start.'**
  String get recentNewWorkModalSubtitle;

  /// No description provided for @recentNewWorkProperty.
  ///
  /// In en, this message translates to:
  /// **'A property graphic'**
  String get recentNewWorkProperty;

  /// No description provided for @recentNewWorkTopic.
  ///
  /// In en, this message translates to:
  /// **'A social post'**
  String get recentNewWorkTopic;

  /// No description provided for @recentNewWorkTeamActivity.
  ///
  /// In en, this message translates to:
  /// **'A team activity'**
  String get recentNewWorkTeamActivity;

  /// No description provided for @recentAgendaLabelToday.
  ///
  /// In en, this message translates to:
  /// **'YOUR DAY'**
  String get recentAgendaLabelToday;

  /// No description provided for @recentAgendaLabelNext.
  ///
  /// In en, this message translates to:
  /// **'NEXT APPOINTMENT'**
  String get recentAgendaLabelNext;

  /// No description provided for @recentAgendaLoading.
  ///
  /// In en, this message translates to:
  /// **'Checking your next appointment…'**
  String get recentAgendaLoading;

  /// No description provided for @recentAgendaDisconnectedTitle.
  ///
  /// In en, this message translates to:
  /// **'Your schedule, at a glance.'**
  String get recentAgendaDisconnectedTitle;

  /// No description provided for @recentAgendaDisconnectedBody.
  ///
  /// In en, this message translates to:
  /// **'Connect Google Calendar to see your next appointment here.'**
  String get recentAgendaDisconnectedBody;

  /// No description provided for @recentAgendaConnectCta.
  ///
  /// In en, this message translates to:
  /// **'Connect calendar'**
  String get recentAgendaConnectCta;

  /// No description provided for @recentAgendaOpenCta.
  ///
  /// In en, this message translates to:
  /// **'Open schedule'**
  String get recentAgendaOpenCta;

  /// No description provided for @recentAgendaErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'Schedule unavailable'**
  String get recentAgendaErrorTitle;

  /// No description provided for @recentAgendaErrorBody.
  ///
  /// In en, this message translates to:
  /// **'The calendar is not responding. Try again shortly.'**
  String get recentAgendaErrorBody;

  /// No description provided for @recentAgendaNoEventsTitle.
  ///
  /// In en, this message translates to:
  /// **'No upcoming appointments'**
  String get recentAgendaNoEventsTitle;

  /// No description provided for @recentAgendaNoEventsBody.
  ///
  /// In en, this message translates to:
  /// **'Google Calendar is connected: your next appointment will appear here.'**
  String get recentAgendaNoEventsBody;

  /// No description provided for @recentEmptyFeaturedTag.
  ///
  /// In en, this message translates to:
  /// **'Start here'**
  String get recentEmptyFeaturedTag;

  /// No description provided for @recentEmptyFeaturedEyebrow.
  ///
  /// In en, this message translates to:
  /// **'One photo, your next result'**
  String get recentEmptyFeaturedEyebrow;

  /// No description provided for @recentEmptyFeaturedTitle.
  ///
  /// In en, this message translates to:
  /// **'Your next home to showcase.'**
  String get recentEmptyFeaturedTitle;

  /// No description provided for @recentEmptyFeaturedBody.
  ///
  /// In en, this message translates to:
  /// **'Import a listing or upload a photo.'**
  String get recentEmptyFeaturedBody;

  /// No description provided for @recentEmptyFeaturedCta.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get recentEmptyFeaturedCta;

  /// No description provided for @recentTeamSection.
  ///
  /// In en, this message translates to:
  /// **'Your team'**
  String get recentTeamSection;

  /// No description provided for @recentTeamManage.
  ///
  /// In en, this message translates to:
  /// **'Manage team'**
  String get recentTeamManage;

  /// No description provided for @recentTeamLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading your team…'**
  String get recentTeamLoading;

  /// No description provided for @recentTeamError.
  ///
  /// In en, this message translates to:
  /// **'Unable to load your team.'**
  String get recentTeamError;

  /// No description provided for @recentMaterialsSection.
  ///
  /// In en, this message translates to:
  /// **'Team materials'**
  String get recentMaterialsSection;

  /// No description provided for @recentMaterialsShowAll.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get recentMaterialsShowAll;

  /// No description provided for @recentGuideTitle.
  ///
  /// In en, this message translates to:
  /// **'One step at a time.'**
  String get recentGuideTitle;

  /// No description provided for @recentGuideBody.
  ///
  /// In en, this message translates to:
  /// **'Tutorials and guides to get the most out of Casa Crew.'**
  String get recentGuideBody;

  /// No description provided for @recentGuideCta.
  ///
  /// In en, this message translates to:
  /// **'Guides & Lab'**
  String get recentGuideCta;

  /// No description provided for @studioPostKindRentNew.
  ///
  /// In en, this message translates to:
  /// **'For rent'**
  String get studioPostKindRentNew;

  /// No description provided for @studioPostKindRented.
  ///
  /// In en, this message translates to:
  /// **'Rented'**
  String get studioPostKindRented;

  /// No description provided for @studioGraphicHeadingRentNew.
  ///
  /// In en, this message translates to:
  /// **'FOR RENT'**
  String get studioGraphicHeadingRentNew;

  /// No description provided for @studioGraphicHeadingRentedDays.
  ///
  /// In en, this message translates to:
  /// **'RENTED IN {days} DAYS'**
  String studioGraphicHeadingRentedDays(int days);

  /// No description provided for @studioGraphicHeadingRentedPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'RENTED IN XX DAYS'**
  String get studioGraphicHeadingRentedPlaceholder;

  /// No description provided for @recentOfflineNote.
  ///
  /// In en, this message translates to:
  /// **'Saved drafts stay available offline. Studio and Social Content keep your work in progress.'**
  String get recentOfflineNote;

  /// No description provided for @teamEyebrow.
  ///
  /// In en, this message translates to:
  /// **'YOUR CREW'**
  String get teamEyebrow;

  /// No description provided for @teamHeading.
  ///
  /// In en, this message translates to:
  /// **'What shall we prepare?'**
  String get teamHeading;

  /// No description provided for @teamSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Pick a task. You review every text before using it.'**
  String get teamSubtitle;

  /// No description provided for @teamLoadError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load your crew.'**
  String get teamLoadError;

  /// No description provided for @teamLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading your crew…'**
  String get teamLoading;

  /// No description provided for @teamRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get teamRetry;

  /// No description provided for @teamEditMember.
  ///
  /// In en, this message translates to:
  /// **'Edit {name}'**
  String teamEditMember(String name);

  /// No description provided for @teamMemberSubtitle.
  ///
  /// In en, this message translates to:
  /// **'{role} · {character}'**
  String teamMemberSubtitle(String role, String character);

  /// No description provided for @teamRoleMarketing.
  ///
  /// In en, this message translates to:
  /// **'Marketing'**
  String get teamRoleMarketing;

  /// No description provided for @teamRoleClients.
  ///
  /// In en, this message translates to:
  /// **'Client assistant'**
  String get teamRoleClients;

  /// No description provided for @teamRoleVisits.
  ///
  /// In en, this message translates to:
  /// **'Viewing assistant'**
  String get teamRoleVisits;

  /// No description provided for @teamCharacterPrecise.
  ///
  /// In en, this message translates to:
  /// **'Precise'**
  String get teamCharacterPrecise;

  /// No description provided for @teamCharacterEmpathetic.
  ///
  /// In en, this message translates to:
  /// **'Empathetic'**
  String get teamCharacterEmpathetic;

  /// No description provided for @teamCharacterBrilliant.
  ///
  /// In en, this message translates to:
  /// **'Brilliant'**
  String get teamCharacterBrilliant;

  /// No description provided for @teamTaskListing.
  ///
  /// In en, this message translates to:
  /// **'Property listing'**
  String get teamTaskListing;

  /// No description provided for @teamTaskSocialPost.
  ///
  /// In en, this message translates to:
  /// **'Social post'**
  String get teamTaskSocialPost;

  /// No description provided for @teamTaskReelScript.
  ///
  /// In en, this message translates to:
  /// **'Reel script'**
  String get teamTaskReelScript;

  /// No description provided for @teamTaskFirstReply.
  ///
  /// In en, this message translates to:
  /// **'First reply'**
  String get teamTaskFirstReply;

  /// No description provided for @teamTaskAfterVisit.
  ///
  /// In en, this message translates to:
  /// **'After the viewing'**
  String get teamTaskAfterVisit;

  /// No description provided for @teamTaskPriceRequest.
  ///
  /// In en, this message translates to:
  /// **'Price enquiry'**
  String get teamTaskPriceRequest;

  /// No description provided for @teamTaskVisitSheet.
  ///
  /// In en, this message translates to:
  /// **'Viewing sheet'**
  String get teamTaskVisitSheet;

  /// No description provided for @teamTaskPitch.
  ///
  /// In en, this message translates to:
  /// **'60-second pitch'**
  String get teamTaskPitch;

  /// No description provided for @teamTaskBuyerQuestions.
  ///
  /// In en, this message translates to:
  /// **'Questions for the buyer'**
  String get teamTaskBuyerQuestions;

  /// No description provided for @agendaEyebrow.
  ///
  /// In en, this message translates to:
  /// **'SCHEDULE'**
  String get agendaEyebrow;

  /// No description provided for @agendaHeading.
  ///
  /// In en, this message translates to:
  /// **'Your upcoming schedule'**
  String get agendaHeading;

  /// No description provided for @agendaSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Appointments and deadlines synced from your Google Calendar.'**
  String get agendaSubtitle;

  /// No description provided for @agendaLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading your upcoming appointments…'**
  String get agendaLoading;

  /// No description provided for @agendaEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No upcoming appointments'**
  String get agendaEmptyTitle;

  /// No description provided for @agendaEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Google Calendar is connected: your upcoming appointments will appear here.'**
  String get agendaEmptyBody;

  /// No description provided for @agendaDisconnectedTitle.
  ///
  /// In en, this message translates to:
  /// **'Connect your calendar'**
  String get agendaDisconnectedTitle;

  /// No description provided for @agendaDisconnectedBody.
  ///
  /// In en, this message translates to:
  /// **'Connect Google Calendar to see your upcoming appointments here.'**
  String get agendaDisconnectedBody;

  /// No description provided for @agendaErrorBody.
  ///
  /// In en, this message translates to:
  /// **'Unable to load appointments from your calendar.'**
  String get agendaErrorBody;

  /// No description provided for @agendaToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get agendaToday;

  /// No description provided for @agendaTomorrow.
  ///
  /// In en, this message translates to:
  /// **'Tomorrow'**
  String get agendaTomorrow;

  /// No description provided for @agendaAllDay.
  ///
  /// In en, this message translates to:
  /// **'All day'**
  String get agendaAllDay;

  /// No description provided for @agendaDisconnectCta.
  ///
  /// In en, this message translates to:
  /// **'Disconnect calendar'**
  String get agendaDisconnectCta;
}

class _HomeLocalizationsDelegate
    extends LocalizationsDelegate<HomeLocalizations> {
  const _HomeLocalizationsDelegate();

  @override
  Future<HomeLocalizations> load(Locale locale) {
    return SynchronousFuture<HomeLocalizations>(
      lookupHomeLocalizations(locale),
    );
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'it'].contains(locale.languageCode);

  @override
  bool shouldReload(_HomeLocalizationsDelegate old) => false;
}

HomeLocalizations lookupHomeLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return HomeLocalizationsEn();
    case 'it':
      return HomeLocalizationsIt();
  }

  throw FlutterError(
    'HomeLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
