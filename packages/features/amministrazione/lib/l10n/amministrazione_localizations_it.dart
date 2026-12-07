// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'amministrazione_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AmministrazioneLocalizationsIt extends AmministrazioneLocalizations {
  AmministrazioneLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get amministrazioneTitle => 'Amministrazione';

  @override
  String get amministrazioneEyebrow => 'AMMINISTRAZIONE';

  @override
  String get amministrazioneHeading => 'Invita un nuovo utente';

  @override
  String get amministrazioneSubtitle =>
      'Abilita un indirizzo email ad accedere a Casa Crew associandolo alla sua agenzia.';

  @override
  String get amministrazioneSectionHeader => 'NUOVO INVITO';

  @override
  String get amministrazioneEmailLabel => 'Email utente';

  @override
  String get amministrazioneEmailHint => 'nome@agenzia.it';

  @override
  String get amministrazioneEmailError =>
      'Inserisci un indirizzo email valido.';

  @override
  String get amministrazioneOrganizationLabel => 'Azienda';

  @override
  String get amministrazioneOrganizationHint => 'Seleziona un\'azienda';

  @override
  String get amministrazioneLoadingOrganizations => 'Caricamento aziende…';

  @override
  String get amministrazioneOrganizationsError =>
      'Impossibile caricare le aziende.';

  @override
  String get amministrazioneRetry => 'Riprova';

  @override
  String get amministrazioneAddCta => 'Aggiungi';

  @override
  String get amministrazioneInviteSuccess => 'Utente aggiunto agli inviti.';

  @override
  String get amministrazioneInviteAlreadyExists =>
      'Questa email è già stata invitata.';
}
