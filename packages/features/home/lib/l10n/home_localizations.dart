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
  /// **'Studio'**
  String get tabStudio;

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
  /// **'Prepare social post'**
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
  /// **'Vertical post · 1080 × 1350'**
  String get studioFormatVertical;

  /// No description provided for @studioFormatSquare.
  ///
  /// In en, this message translates to:
  /// **'Square post · 1080 × 1080'**
  String get studioFormatSquare;

  /// No description provided for @studioFormatStory.
  ///
  /// In en, this message translates to:
  /// **'Story · 1080 × 1920'**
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
