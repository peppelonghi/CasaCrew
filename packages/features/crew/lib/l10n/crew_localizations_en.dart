// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'crew_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class CrewLocalizationsEn extends CrewLocalizations {
  CrewLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get crewTitle => 'Your crew';

  @override
  String get crewLoadError => 'Couldn\'t load your crew.';

  @override
  String crewEditMember(String name) {
    return 'Edit $name';
  }

  @override
  String get crewRoleMarketing => 'Marketing';

  @override
  String get crewRoleClients => 'Client assistant';

  @override
  String get crewRoleVisits => 'Viewing assistant';

  @override
  String get crewCharacterPrecise => 'Precise';

  @override
  String get crewCharacterEmpathetic => 'Empathetic';

  @override
  String get crewCharacterBrilliant => 'Brilliant';

  @override
  String get crewTaskListing => 'Property listing';

  @override
  String get crewTaskSocialPost => 'Social post';

  @override
  String get crewTaskReelScript => 'Reel script';

  @override
  String get crewTaskFirstReply => 'First reply';

  @override
  String get crewTaskAfterVisit => 'After the viewing';

  @override
  String get crewTaskPriceRequest => 'Price enquiry';

  @override
  String get crewTaskVisitSheet => 'Viewing sheet';

  @override
  String get crewTaskPitch => '60-second pitch';

  @override
  String get crewTaskBuyerQuestions => 'Questions for the buyer';

  @override
  String crewTaskWith(String name, String role) {
    return 'With $name · $role';
  }

  @override
  String get crewTaskProperty => 'Property';

  @override
  String get crewTaskNoProperties =>
      'You have no properties yet. Add one in the Studio and come back.';

  @override
  String get crewTaskPropertiesError => 'Couldn\'t load your properties.';

  @override
  String get crewTaskClientName => 'Client name';

  @override
  String get crewTaskClientHint => 'E.g. Mrs Russo';

  @override
  String get crewTaskClientMissing => 'Enter the client\'s name';

  @override
  String crewTaskTone(String name) {
    return 'Tone · starts from $name\'s character';
  }

  @override
  String get crewTaskGenerate => 'Prepare the text';

  @override
  String get crewTaskRegenerate => 'Regenerate';

  @override
  String get crewTaskCopy => 'Copy';

  @override
  String get crewTaskCopied => 'Text copied';

  @override
  String get crewTaskText => 'Text';

  @override
  String crewTaskFromTemplate(String tone) {
    return 'From template · $tone tone';
  }

  @override
  String crewTaskFromAi(String tone) {
    return 'AI · $tone tone';
  }

  @override
  String get crewTaskEditable => 'You can edit it here';

  @override
  String get crewTaskError => 'Couldn\'t prepare the text.';

  @override
  String get crewMemberName => 'Name';

  @override
  String get crewMemberCharacter => 'Character';

  @override
  String crewMemberCharacterHint(String name) {
    return 'Sets the starting tone of the texts you prepare with $name. You can always change it on a single text.';
  }

  @override
  String get crewMemberSave => 'Save';

  @override
  String get crewMemberSaved => 'Changes saved';

  @override
  String get crewMemberNameMissing => 'The name can\'t be empty';

  @override
  String get crewMemberSaveError => 'Couldn\'t save your changes.';

  @override
  String get crewBack => 'Back';

  @override
  String get crewTaskSource => 'Who writes the text';

  @override
  String get crewTaskSourceTemplate => 'Template';

  @override
  String get crewTaskSourceAi => 'AI';

  @override
  String get crewTaskSourceTemplateHint =>
      'Instant and free, always the same for the same data.';

  @override
  String get crewTaskSourceAiHint =>
      'Written by AI in the chosen tone: takes a few seconds and uses the AI budget.';

  @override
  String get crewTaskAiFallback =>
      'The AI didn\'t respond: this text comes from the template. Try again with Regenerate.';
}
