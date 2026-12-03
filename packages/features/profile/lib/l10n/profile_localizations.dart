import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'profile_localizations_en.dart';
import 'profile_localizations_it.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of ProfileLocalizations
/// returned by `ProfileLocalizations.of(context)`.
///
/// Applications need to include `ProfileLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/profile_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: ProfileLocalizations.localizationsDelegates,
///   supportedLocales: ProfileLocalizations.supportedLocales,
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
/// be consistent with the languages listed in the ProfileLocalizations.supportedLocales
/// property.
abstract class ProfileLocalizations {
  ProfileLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static ProfileLocalizations? of(BuildContext context) {
    return Localizations.of<ProfileLocalizations>(
      context,
      ProfileLocalizations,
    );
  }

  static const LocalizationsDelegate<ProfileLocalizations> delegate =
      _ProfileLocalizationsDelegate();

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

  /// No description provided for @profileTitle.
  ///
  /// In en, this message translates to:
  /// **'Profile & signatures'**
  String get profileTitle;

  /// No description provided for @profilePrivateSpace.
  ///
  /// In en, this message translates to:
  /// **'Private space'**
  String get profilePrivateSpace;

  /// No description provided for @profilePersonalTitle.
  ///
  /// In en, this message translates to:
  /// **'Personal details'**
  String get profilePersonalTitle;

  /// No description provided for @profilePersonalSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Used in the header and as your agent profile.'**
  String get profilePersonalSubtitle;

  /// No description provided for @profileFullNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get profileFullNameLabel;

  /// No description provided for @profileFullNameHint.
  ///
  /// In en, this message translates to:
  /// **'E.g. John Doe'**
  String get profileFullNameHint;

  /// No description provided for @profileRoleTitleLabel.
  ///
  /// In en, this message translates to:
  /// **'Role / Title'**
  String get profileRoleTitleLabel;

  /// No description provided for @profileRoleTitleHint.
  ///
  /// In en, this message translates to:
  /// **'E.g. Real Estate Consultant'**
  String get profileRoleTitleHint;

  /// No description provided for @profilePhoneLabel.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get profilePhoneLabel;

  /// No description provided for @profilePhoneHint.
  ///
  /// In en, this message translates to:
  /// **'E.g. +39 340 123 4567'**
  String get profilePhoneHint;

  /// No description provided for @profileContactLineLabel.
  ///
  /// In en, this message translates to:
  /// **'Contact line'**
  String get profileContactLineLabel;

  /// No description provided for @profileContactLineHint.
  ///
  /// In en, this message translates to:
  /// **'Email or main contact'**
  String get profileContactLineHint;

  /// No description provided for @profileOrganizationLabel.
  ///
  /// In en, this message translates to:
  /// **'Default organization'**
  String get profileOrganizationLabel;

  /// No description provided for @profileSignaturesTitle.
  ///
  /// In en, this message translates to:
  /// **'Default signatures'**
  String get profileSignaturesTitle;

  /// No description provided for @profileSignaturesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Studio graphics and social posts always read these signatures.'**
  String get profileSignaturesSubtitle;

  /// No description provided for @profileTabStudio.
  ///
  /// In en, this message translates to:
  /// **'Studio Graphics'**
  String get profileTabStudio;

  /// No description provided for @profileTabSocial.
  ///
  /// In en, this message translates to:
  /// **'Social Content'**
  String get profileTabSocial;

  /// No description provided for @profileSigNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Signature name'**
  String get profileSigNameLabel;

  /// No description provided for @profileSigRoleLabel.
  ///
  /// In en, this message translates to:
  /// **'Signature role'**
  String get profileSigRoleLabel;

  /// No description provided for @profileSigContactLabel.
  ///
  /// In en, this message translates to:
  /// **'Signature contact'**
  String get profileSigContactLabel;

  /// No description provided for @profileSocialTextLabel.
  ///
  /// In en, this message translates to:
  /// **'Social post signature text'**
  String get profileSocialTextLabel;

  /// No description provided for @profileSocialTextHint.
  ///
  /// In en, this message translates to:
  /// **'Free-form signature shown on editorial posts'**
  String get profileSocialTextHint;

  /// No description provided for @profilePortraitTitle.
  ///
  /// In en, this message translates to:
  /// **'Portrait'**
  String get profilePortraitTitle;

  /// No description provided for @profilePortraitLoaded.
  ///
  /// In en, this message translates to:
  /// **'Portrait loaded · tap to replace'**
  String get profilePortraitLoaded;

  /// No description provided for @profilePortraitHint.
  ///
  /// In en, this message translates to:
  /// **'Upload your portrait (JPG, PNG, or WebP)'**
  String get profilePortraitHint;

  /// No description provided for @profilePortraitRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove portrait'**
  String get profilePortraitRemove;

  /// No description provided for @profileLogoTitle.
  ///
  /// In en, this message translates to:
  /// **'Agency logo'**
  String get profileLogoTitle;

  /// No description provided for @profileLogoLoaded.
  ///
  /// In en, this message translates to:
  /// **'Logo loaded · tap to replace'**
  String get profileLogoLoaded;

  /// No description provided for @profileLogoHint.
  ///
  /// In en, this message translates to:
  /// **'Upload your agency logo'**
  String get profileLogoHint;

  /// No description provided for @profileLogoRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove logo'**
  String get profileLogoRemove;

  /// No description provided for @profileLogoDarkTitle.
  ///
  /// In en, this message translates to:
  /// **'Logo (dark background)'**
  String get profileLogoDarkTitle;

  /// No description provided for @profileLogoDarkLoaded.
  ///
  /// In en, this message translates to:
  /// **'Dark logo loaded · tap to replace'**
  String get profileLogoDarkLoaded;

  /// No description provided for @profileLogoDarkHint.
  ///
  /// In en, this message translates to:
  /// **'Upload the light logo for dark backgrounds'**
  String get profileLogoDarkHint;

  /// No description provided for @profileLogoDarkRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove dark logo'**
  String get profileLogoDarkRemove;

  /// No description provided for @profileLogoOnDark.
  ///
  /// In en, this message translates to:
  /// **'Light logo (for dark backgrounds)'**
  String get profileLogoOnDark;

  /// No description provided for @profileSaveButton.
  ///
  /// In en, this message translates to:
  /// **'Save profile & signatures'**
  String get profileSaveButton;

  /// No description provided for @profileSaveSuccess.
  ///
  /// In en, this message translates to:
  /// **'Profile and signatures saved'**
  String get profileSaveSuccess;

  /// No description provided for @profileSavePersonalButton.
  ///
  /// In en, this message translates to:
  /// **'Save personal details'**
  String get profileSavePersonalButton;

  /// No description provided for @profileSavePersonalSuccess.
  ///
  /// In en, this message translates to:
  /// **'Personal details saved'**
  String get profileSavePersonalSuccess;

  /// No description provided for @profileSaveSignaturesButton.
  ///
  /// In en, this message translates to:
  /// **'Save signatures'**
  String get profileSaveSignaturesButton;

  /// No description provided for @profileSaveSignaturesSuccess.
  ///
  /// In en, this message translates to:
  /// **'Default signatures saved'**
  String get profileSaveSignaturesSuccess;

  /// No description provided for @profileSaveError.
  ///
  /// In en, this message translates to:
  /// **'Failed to save changes'**
  String get profileSaveError;
}

class _ProfileLocalizationsDelegate
    extends LocalizationsDelegate<ProfileLocalizations> {
  const _ProfileLocalizationsDelegate();

  @override
  Future<ProfileLocalizations> load(Locale locale) {
    return SynchronousFuture<ProfileLocalizations>(
      lookupProfileLocalizations(locale),
    );
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'it'].contains(locale.languageCode);

  @override
  bool shouldReload(_ProfileLocalizationsDelegate old) => false;
}

ProfileLocalizations lookupProfileLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return ProfileLocalizationsEn();
    case 'it':
      return ProfileLocalizationsIt();
  }

  throw FlutterError(
    'ProfileLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
