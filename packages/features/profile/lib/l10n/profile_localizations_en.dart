// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'profile_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class ProfileLocalizationsEn extends ProfileLocalizations {
  ProfileLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get profileTitle => 'Profile & signatures';

  @override
  String get profilePrivateSpace => 'Private space';

  @override
  String get profilePersonalTitle => 'Personal details';

  @override
  String get profilePersonalSubtitle =>
      'Used in the header and as your agent profile.';

  @override
  String get profileFullNameLabel => 'Full name';

  @override
  String get profileFullNameHint => 'E.g. John Doe';

  @override
  String get profileRoleTitleLabel => 'Role / Title';

  @override
  String get profileRoleTitleHint => 'E.g. Real Estate Consultant';

  @override
  String get profilePhoneLabel => 'Phone';

  @override
  String get profilePhoneHint => 'E.g. +39 340 123 4567';

  @override
  String get profileContactLineLabel => 'Contact line';

  @override
  String get profileContactLineHint => 'Email or main contact';

  @override
  String get profileOrganizationLabel => 'Default organization';

  @override
  String get profileSignaturesTitle => 'Default signatures';

  @override
  String get profileSignaturesSubtitle =>
      'Studio graphics and social posts always read these signatures.';

  @override
  String get profileTabStudio => 'Studio Graphics';

  @override
  String get profileTabSocial => 'Social Content';

  @override
  String get profileSigNameLabel => 'Signature name';

  @override
  String get profileSigRoleLabel => 'Signature role';

  @override
  String get profileSigContactLabel => 'Signature contact';

  @override
  String get profileSocialTextLabel => 'Social post signature text';

  @override
  String get profileSocialTextHint =>
      'Free-form signature shown on editorial posts';

  @override
  String get profilePortraitTitle => 'Portrait';

  @override
  String get profilePortraitLoaded => 'Portrait loaded · tap to replace';

  @override
  String get profilePortraitHint => 'Upload your portrait (JPG, PNG, or WebP)';

  @override
  String get profilePortraitRemove => 'Remove portrait';

  @override
  String get profileLogoTitle => 'Agency logo';

  @override
  String get profileLogoLoaded => 'Logo loaded · tap to replace';

  @override
  String get profileLogoHint => 'Upload your agency logo';

  @override
  String get profileLogoRemove => 'Remove logo';

  @override
  String get profileLogoDarkTitle => 'Logo (dark background)';

  @override
  String get profileLogoDarkLoaded => 'Dark logo loaded · tap to replace';

  @override
  String get profileLogoDarkHint =>
      'Upload the light logo for dark backgrounds';

  @override
  String get profileLogoDarkRemove => 'Remove dark logo';

  @override
  String get profileLogoOnDark => 'Light logo (for dark backgrounds)';

  @override
  String get profileSaveButton => 'Save profile & signatures';

  @override
  String get profileSaveSuccess => 'Profile and signatures saved';

  @override
  String get profileSavePersonalButton => 'Save personal details';

  @override
  String get profileSavePersonalSuccess => 'Personal details saved';

  @override
  String get profileSaveSignaturesButton => 'Save signatures';

  @override
  String get profileSaveSignaturesSuccess => 'Default signatures saved';

  @override
  String get profileSaveError => 'Failed to save changes';
}
