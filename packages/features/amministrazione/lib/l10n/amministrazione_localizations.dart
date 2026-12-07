import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'amministrazione_localizations_en.dart';
import 'amministrazione_localizations_it.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AmministrazioneLocalizations
/// returned by `AmministrazioneLocalizations.of(context)`.
///
/// Applications need to include `AmministrazioneLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/amministrazione_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AmministrazioneLocalizations.localizationsDelegates,
///   supportedLocales: AmministrazioneLocalizations.supportedLocales,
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
/// be consistent with the languages listed in the AmministrazioneLocalizations.supportedLocales
/// property.
abstract class AmministrazioneLocalizations {
  AmministrazioneLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AmministrazioneLocalizations? of(BuildContext context) {
    return Localizations.of<AmministrazioneLocalizations>(
      context,
      AmministrazioneLocalizations,
    );
  }

  static const LocalizationsDelegate<AmministrazioneLocalizations> delegate =
      _AmministrazioneLocalizationsDelegate();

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

  /// No description provided for @amministrazioneTitle.
  ///
  /// In en, this message translates to:
  /// **'Administration'**
  String get amministrazioneTitle;

  /// No description provided for @amministrazioneEyebrow.
  ///
  /// In en, this message translates to:
  /// **'ADMINISTRATION'**
  String get amministrazioneEyebrow;

  /// No description provided for @amministrazioneHeading.
  ///
  /// In en, this message translates to:
  /// **'Invite a new user'**
  String get amministrazioneHeading;

  /// No description provided for @amministrazioneSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Allow an email address to sign in to Casa Crew and assign it to an agency.'**
  String get amministrazioneSubtitle;

  /// No description provided for @amministrazioneSectionHeader.
  ///
  /// In en, this message translates to:
  /// **'NEW INVITATION'**
  String get amministrazioneSectionHeader;

  /// No description provided for @amministrazioneEmailLabel.
  ///
  /// In en, this message translates to:
  /// **'User email'**
  String get amministrazioneEmailLabel;

  /// No description provided for @amministrazioneEmailHint.
  ///
  /// In en, this message translates to:
  /// **'name@agency.com'**
  String get amministrazioneEmailHint;

  /// No description provided for @amministrazioneEmailError.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address.'**
  String get amministrazioneEmailError;

  /// No description provided for @amministrazioneOrganizationLabel.
  ///
  /// In en, this message translates to:
  /// **'Organization'**
  String get amministrazioneOrganizationLabel;

  /// No description provided for @amministrazioneOrganizationHint.
  ///
  /// In en, this message translates to:
  /// **'Select an organization'**
  String get amministrazioneOrganizationHint;

  /// No description provided for @amministrazioneLoadingOrganizations.
  ///
  /// In en, this message translates to:
  /// **'Loading organizations…'**
  String get amministrazioneLoadingOrganizations;

  /// No description provided for @amministrazioneOrganizationsError.
  ///
  /// In en, this message translates to:
  /// **'Unable to load organizations.'**
  String get amministrazioneOrganizationsError;

  /// No description provided for @amministrazioneRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get amministrazioneRetry;

  /// No description provided for @amministrazioneAddCta.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get amministrazioneAddCta;

  /// No description provided for @amministrazioneInviteSuccess.
  ///
  /// In en, this message translates to:
  /// **'User added to invitations.'**
  String get amministrazioneInviteSuccess;

  /// No description provided for @amministrazioneInviteAlreadyExists.
  ///
  /// In en, this message translates to:
  /// **'This email has already been invited.'**
  String get amministrazioneInviteAlreadyExists;
}

class _AmministrazioneLocalizationsDelegate
    extends LocalizationsDelegate<AmministrazioneLocalizations> {
  const _AmministrazioneLocalizationsDelegate();

  @override
  Future<AmministrazioneLocalizations> load(Locale locale) {
    return SynchronousFuture<AmministrazioneLocalizations>(
      lookupAmministrazioneLocalizations(locale),
    );
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'it'].contains(locale.languageCode);

  @override
  bool shouldReload(_AmministrazioneLocalizationsDelegate old) => false;
}

AmministrazioneLocalizations lookupAmministrazioneLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AmministrazioneLocalizationsEn();
    case 'it':
      return AmministrazioneLocalizationsIt();
  }

  throw FlutterError(
    'AmministrazioneLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
