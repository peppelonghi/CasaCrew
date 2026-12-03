// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'profile_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class ProfileLocalizationsIt extends ProfileLocalizations {
  ProfileLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get profileTitle => 'Profilo e firme';

  @override
  String get profilePrivateSpace => 'Spazio privato';

  @override
  String get profilePersonalTitle => 'Dati personali';

  @override
  String get profilePersonalSubtitle =>
      'Usati nell\'intestazione e come base del tuo profilo agente.';

  @override
  String get profileFullNameLabel => 'Nome e cognome';

  @override
  String get profileFullNameHint => 'Es. Mario Rossi';

  @override
  String get profileRoleTitleLabel => 'Qualifica / Ruolo';

  @override
  String get profileRoleTitleHint => 'Es. Consulente Immobiliare';

  @override
  String get profilePhoneLabel => 'Telefono';

  @override
  String get profilePhoneHint => 'Es. +39 340 123 4567';

  @override
  String get profileContactLineLabel => 'Riga contatto';

  @override
  String get profileContactLineHint => 'Email o recapito principale';

  @override
  String get profileOrganizationLabel => 'Organizzazione predefinita';

  @override
  String get profileSignaturesTitle => 'Firme predefinite';

  @override
  String get profileSignaturesSubtitle =>
      'Le grafiche di Studio e i Contenuti social leggono sempre queste firme.';

  @override
  String get profileTabStudio => 'Studio Grafiche';

  @override
  String get profileTabSocial => 'Contenuti social';

  @override
  String get profileSigNameLabel => 'Nome in firma';

  @override
  String get profileSigRoleLabel => 'Qualifica in firma';

  @override
  String get profileSigContactLabel => 'Contatto in firma';

  @override
  String get profileSocialTextLabel => 'Testo firma post social';

  @override
  String get profileSocialTextHint =>
      'Firma libera mostrata nei post editoriali';

  @override
  String get profilePortraitTitle => 'Ritratto';

  @override
  String get profilePortraitLoaded =>
      'Ritratto caricato · tocca per sostituire';

  @override
  String get profilePortraitHint => 'Carica il tuo ritratto (JPG, PNG o WebP)';

  @override
  String get profilePortraitRemove => 'Rimuovi ritratto';

  @override
  String get profileLogoTitle => 'Logo agenzia';

  @override
  String get profileLogoLoaded => 'Logo caricato · tocca per sostituire';

  @override
  String get profileLogoHint => 'Carica il logo della tua agenzia';

  @override
  String get profileLogoRemove => 'Rimuovi logo';

  @override
  String get profileLogoDarkTitle => 'Logo (sfondo scuro)';

  @override
  String get profileLogoDarkLoaded =>
      'Logo dark caricato · tocca per sostituire';

  @override
  String get profileLogoDarkHint => 'Carica il logo chiaro per sfondi scuri';

  @override
  String get profileLogoDarkRemove => 'Rimuovi logo dark';

  @override
  String get profileLogoOnDark => 'Logo chiaro (per sfondi scuri)';

  @override
  String get profileSaveButton => 'Salva profilo e firme';

  @override
  String get profileSaveSuccess => 'Profilo e firme salvati';

  @override
  String get profileSavePersonalButton => 'Salva dati personali';

  @override
  String get profileSavePersonalSuccess => 'Dati personali salvati';

  @override
  String get profileSaveSignaturesButton => 'Salva firme';

  @override
  String get profileSaveSignaturesSuccess => 'Firme predefinite salvate';

  @override
  String get profileSaveError => 'Errore durante il salvataggio';
}
