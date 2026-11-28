// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'signin_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class SigninLocalizationsEn extends SigninLocalizations {
  SigninLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get signinTitle => 'Sign in';

  @override
  String get signinHeading => 'Welcome back';

  @override
  String get signinSubtitle => 'Sign in to your personal space.';

  @override
  String get signinEmailLabel => 'Email';

  @override
  String get signinEmailHint => 'name@example.com';

  @override
  String get signinPasswordLabel => 'Password';

  @override
  String get signinPasswordHint => 'Your password';

  @override
  String get signinForgotPassword => 'Forgot password?';

  @override
  String get signinSubmit => 'Sign in';

  @override
  String get signinNoAccount => 'Don\'t have an account?';

  @override
  String get signinRegisterAction => 'Sign up';

  @override
  String get signUpHeading => 'Create your account';

  @override
  String get signUpSubtitle => 'Your personal space in Casa Crew.';

  @override
  String get signUpNameLabel => 'Full name';

  @override
  String get signUpNameHint => 'John Doe';

  @override
  String get signUpPasswordHint => 'Create a password';

  @override
  String get signUpPasswordHelper => 'At least 8 characters';

  @override
  String get signUpConfirmPasswordLabel => 'Confirm password';

  @override
  String get signUpConfirmPasswordHint => 'Repeat password';

  @override
  String get signUpConsentLabel =>
      'I accept the Terms of Service and have read the Privacy Policy';

  @override
  String get signUpSubmit => 'Create account';

  @override
  String get signUpAlreadyHaveAccount => 'Already have an account?';

  @override
  String get signUpSignInAction => 'Sign in';

  @override
  String get signinInvalidEmail => 'Enter a valid email address';

  @override
  String get signinInvalidPassword => 'Enter your password';

  @override
  String get signUpInvalidName => 'Enter your full name';

  @override
  String get signUpInvalidPasswordLength =>
      'Password must be at least 8 characters';

  @override
  String get signUpPasswordMismatch => 'Passwords do not match';

  @override
  String get signinSuccess => 'Signed in successfully';

  @override
  String get signinWithGoogle => 'Continue with Google';

  @override
  String get signUpSuccess => 'Account created successfully';

  @override
  String get signinResetPasswordSent => 'Password reset email sent';

  @override
  String get signinNoInvitation =>
      'You don\'t have an active invitation yet. Ask an administrator to invite you.';
}
