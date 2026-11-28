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

  /// No description provided for @studioEnergyLabel.
  ///
  /// In en, this message translates to:
  /// **'Energy class'**
  String get studioEnergyLabel;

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
