import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'signin_localizations_en.dart';
import 'signin_localizations_it.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of SigninLocalizations
/// returned by `SigninLocalizations.of(context)`.
///
/// Applications need to include `SigninLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/signin_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: SigninLocalizations.localizationsDelegates,
///   supportedLocales: SigninLocalizations.supportedLocales,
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
/// be consistent with the languages listed in the SigninLocalizations.supportedLocales
/// property.
abstract class SigninLocalizations {
  SigninLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static SigninLocalizations? of(BuildContext context) {
    return Localizations.of<SigninLocalizations>(context, SigninLocalizations);
  }

  static const LocalizationsDelegate<SigninLocalizations> delegate =
      _SigninLocalizationsDelegate();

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

  /// No description provided for @signinTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get signinTitle;

  /// No description provided for @signinHeading.
  ///
  /// In en, this message translates to:
  /// **'Welcome back'**
  String get signinHeading;

  /// No description provided for @signinSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in to your personal space.'**
  String get signinSubtitle;

  /// No description provided for @signinEmailLabel.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get signinEmailLabel;

  /// No description provided for @signinEmailHint.
  ///
  /// In en, this message translates to:
  /// **'name@example.com'**
  String get signinEmailHint;

  /// No description provided for @signinPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get signinPasswordLabel;

  /// No description provided for @signinPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Your password'**
  String get signinPasswordHint;

  /// No description provided for @signinForgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get signinForgotPassword;

  /// No description provided for @signinSubmit.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get signinSubmit;

  /// No description provided for @signinNoAccount.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account?'**
  String get signinNoAccount;

  /// No description provided for @signinRegisterAction.
  ///
  /// In en, this message translates to:
  /// **'Sign up'**
  String get signinRegisterAction;

  /// No description provided for @signUpHeading.
  ///
  /// In en, this message translates to:
  /// **'Create your account'**
  String get signUpHeading;

  /// No description provided for @signUpSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your personal space in Casa Crew.'**
  String get signUpSubtitle;

  /// No description provided for @signUpNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get signUpNameLabel;

  /// No description provided for @signUpNameHint.
  ///
  /// In en, this message translates to:
  /// **'John Doe'**
  String get signUpNameHint;

  /// No description provided for @signUpPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Create a password'**
  String get signUpPasswordHint;

  /// No description provided for @signUpPasswordHelper.
  ///
  /// In en, this message translates to:
  /// **'At least 8 characters'**
  String get signUpPasswordHelper;

  /// No description provided for @signUpConfirmPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Confirm password'**
  String get signUpConfirmPasswordLabel;

  /// No description provided for @signUpConfirmPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Repeat password'**
  String get signUpConfirmPasswordHint;

  /// No description provided for @signUpConsentLabel.
  ///
  /// In en, this message translates to:
  /// **'I accept the Terms of Service and have read the Privacy Policy'**
  String get signUpConsentLabel;

  /// No description provided for @signUpSubmit.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get signUpSubmit;

  /// No description provided for @signUpAlreadyHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Already have an account?'**
  String get signUpAlreadyHaveAccount;

  /// No description provided for @signUpSignInAction.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get signUpSignInAction;

  /// No description provided for @signinInvalidEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address'**
  String get signinInvalidEmail;

  /// No description provided for @signinInvalidPassword.
  ///
  /// In en, this message translates to:
  /// **'Enter your password'**
  String get signinInvalidPassword;

  /// No description provided for @signUpInvalidName.
  ///
  /// In en, this message translates to:
  /// **'Enter your full name'**
  String get signUpInvalidName;

  /// No description provided for @signUpInvalidPasswordLength.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 8 characters'**
  String get signUpInvalidPasswordLength;

  /// No description provided for @signUpPasswordMismatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get signUpPasswordMismatch;

  /// No description provided for @signinSuccess.
  ///
  /// In en, this message translates to:
  /// **'Signed in successfully'**
  String get signinSuccess;

  /// No description provided for @signinWithGoogle.
  ///
  /// In en, this message translates to:
  /// **'Continue with Google'**
  String get signinWithGoogle;

  /// No description provided for @signUpSuccess.
  ///
  /// In en, this message translates to:
  /// **'Account created successfully'**
  String get signUpSuccess;

  /// No description provided for @signinResetPasswordSent.
  ///
  /// In en, this message translates to:
  /// **'Password reset email sent'**
  String get signinResetPasswordSent;

  /// No description provided for @signinNoInvitation.
  ///
  /// In en, this message translates to:
  /// **'You don\'t have an active invitation yet. Ask an administrator to invite you.'**
  String get signinNoInvitation;
}

class _SigninLocalizationsDelegate
    extends LocalizationsDelegate<SigninLocalizations> {
  const _SigninLocalizationsDelegate();

  @override
  Future<SigninLocalizations> load(Locale locale) {
    return SynchronousFuture<SigninLocalizations>(
      lookupSigninLocalizations(locale),
    );
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'it'].contains(locale.languageCode);

  @override
  bool shouldReload(_SigninLocalizationsDelegate old) => false;
}

SigninLocalizations lookupSigninLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return SigninLocalizationsEn();
    case 'it':
      return SigninLocalizationsIt();
  }

  throw FlutterError(
    'SigninLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
