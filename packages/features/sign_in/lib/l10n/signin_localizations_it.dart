// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'signin_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class SigninLocalizationsIt extends SigninLocalizations {
  SigninLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get signinTitle => 'Accedi';

  @override
  String get signinHeading => 'Bentornato';

  @override
  String get signinSubtitle => 'Accedi al tuo spazio personale.';

  @override
  String get signinEmailLabel => 'Email';

  @override
  String get signinEmailHint => 'nome@esempio.it';

  @override
  String get signinPasswordLabel => 'Password';

  @override
  String get signinPasswordHint => 'La tua password';

  @override
  String get signinForgotPassword => 'Password dimenticata?';

  @override
  String get signinSubmit => 'Accedi';

  @override
  String get signinNoAccount => 'Non hai un account?';

  @override
  String get signinRegisterAction => 'Registrati';

  @override
  String get signUpHeading => 'Crea il tuo account';

  @override
  String get signUpSubtitle => 'Il tuo spazio personale in Casa Crew.';

  @override
  String get signUpNameLabel => 'Nome e cognome';

  @override
  String get signUpNameHint => 'Marco Rossi';

  @override
  String get signUpPasswordHint => 'Crea una password';

  @override
  String get signUpPasswordHelper => 'Almeno 8 caratteri';

  @override
  String get signUpConfirmPasswordLabel => 'Conferma password';

  @override
  String get signUpConfirmPasswordHint => 'Ripeti la password';

  @override
  String get signUpConsentLabel =>
      'Accetto i Termini di servizio e ho letto l’Informativa privacy';

  @override
  String get signUpSubmit => 'Crea account';

  @override
  String get signUpAlreadyHaveAccount => 'Hai già un account?';

  @override
  String get signUpSignInAction => 'Accedi';

  @override
  String get signinInvalidEmail => 'Inserisci un indirizzo email valido';

  @override
  String get signinInvalidPassword => 'Inserisci la password';

  @override
  String get signUpInvalidName => 'Inserisci nome e cognome';

  @override
  String get signUpInvalidPasswordLength =>
      'La password deve avere almeno 8 caratteri';

  @override
  String get signUpPasswordMismatch => 'Le password non coincidono';

  @override
  String get signinSuccess => 'Accesso effettuato';

  @override
  String get signinWithGoogle => 'Continua con Google';

  @override
  String get signUpSuccess => 'Account creato con successo';

  @override
  String get signinResetPasswordSent => 'Email di recupero inviata';

  @override
  String get signinNoInvitation =>
      'Non hai ancora un invito attivo. Chiedi a un amministratore di invitarti.';
}
