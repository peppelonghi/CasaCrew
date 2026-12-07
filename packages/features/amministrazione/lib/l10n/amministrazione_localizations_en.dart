// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'amministrazione_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AmministrazioneLocalizationsEn extends AmministrazioneLocalizations {
  AmministrazioneLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get amministrazioneTitle => 'Administration';

  @override
  String get amministrazioneEyebrow => 'ADMINISTRATION';

  @override
  String get amministrazioneHeading => 'Invite a new user';

  @override
  String get amministrazioneSubtitle =>
      'Allow an email address to sign in to Casa Crew and assign it to an agency.';

  @override
  String get amministrazioneSectionHeader => 'NEW INVITATION';

  @override
  String get amministrazioneEmailLabel => 'User email';

  @override
  String get amministrazioneEmailHint => 'name@agency.com';

  @override
  String get amministrazioneEmailError => 'Enter a valid email address.';

  @override
  String get amministrazioneOrganizationLabel => 'Organization';

  @override
  String get amministrazioneOrganizationHint => 'Select an organization';

  @override
  String get amministrazioneLoadingOrganizations => 'Loading organizations…';

  @override
  String get amministrazioneOrganizationsError =>
      'Unable to load organizations.';

  @override
  String get amministrazioneRetry => 'Retry';

  @override
  String get amministrazioneAddCta => 'Add';

  @override
  String get amministrazioneInviteSuccess => 'User added to invitations.';

  @override
  String get amministrazioneInviteAlreadyExists =>
      'This email has already been invited.';
}
