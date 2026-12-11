// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'assistant_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AssistantLocalizationsEn extends AssistantLocalizations {
  AssistantLocalizationsEn([String locale = 'en']) : super(locale);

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
  String get crewTaskSocialPost => 'Post caption';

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
      'Written by AI in the chosen tone: takes a few seconds.';

  @override
  String get crewTaskAiFallback =>
      'The AI didn\'t respond: this text comes from the template. Try again with Regenerate.';

  @override
  String get platinottoTitle => 'Platinotto';

  @override
  String get platinottoInputHint => 'Tell me what you want to prepare';

  @override
  String get platinottoSend => 'Send';

  @override
  String get platinottoBusy => 'Preparing your response…';

  @override
  String get platinottoChooseTask => 'Which task would you like to prepare?';

  @override
  String get platinottoChooseProperty => 'Which property do you mean?';

  @override
  String get platinottoNoProperty => 'Create a property in Studio first.';

  @override
  String get platinottoAskClient => 'What is the client\'s name?';

  @override
  String platinottoRecognized(String task) {
    return 'Task recognized: $task';
  }

  @override
  String get platinottoError => 'Something went wrong. Try again.';

  @override
  String get platinottoRegenerate => 'Regenerate';

  @override
  String get platinottoCopy => 'Copy';

  @override
  String get platinottoRestart => 'Start over';

  @override
  String get platinottoCopied => 'Text copied';

  @override
  String get platinottoUseAsCaption => 'Use as caption';

  @override
  String get platinottoOpenGraphic => 'Open in Social content';

  @override
  String get platinottoOpenStudio => 'Open Studio';

  @override
  String get platinottoUseAndOpenStudio => 'Use it and open the Studio';

  @override
  String get platinottoReplaceCaptionTitle => 'Replace the caption?';

  @override
  String get platinottoReplaceCaptionMessage =>
      'The draft already has a caption: it will be replaced with this text.';

  @override
  String get platinottoCancel => 'Cancel';

  @override
  String get platinottoReplace => 'Replace';

  @override
  String platinottoGraphicReady(String title) {
    return 'I\'ll prepare the graphic for “$title” in Studio.';
  }

  @override
  String platinottoCaptionSaved(String title) {
    return 'Caption saved in the “$title” draft.';
  }

  @override
  String get platinottoAskTopicChange => 'What would you like to change?';

  @override
  String get platinottoTopicChangeHint => 'E.g. shorter, more formal tone';

  @override
  String get platinottoGreeting => 'Hi, how can I help you?';

  @override
  String get platinottoChipGraphic => 'Property graphic';

  @override
  String get platinottoChipTopicPost => 'Post on a topic';

  @override
  String get platinottoShortcutsCreate => 'CREATE';

  @override
  String get platinottoAskTopic => 'What would you like to talk about?';

  @override
  String get platinottoTopicSummary => 'Pick a tone and I\'ll write the post.';

  @override
  String get platinottoWriteTopicPost => 'Write the post';

  @override
  String get platinottoChooseTopic => 'What kind of post would you like?';

  @override
  String get platinottoTopicCuriosita => 'Curiosities';

  @override
  String get platinottoTopicConsigliVendita => 'Selling tips';

  @override
  String get platinottoTopicConsigliAcquisto => 'Buying tips';

  @override
  String get platinottoTopicHint => 'E.g. three mistakes to avoid when selling';

  @override
  String get platinottoHelpGreeting =>
      'Hi! I can write Team texts, open a property graphic or prepare a post on a topic. What do you need?';

  @override
  String get platinottoHelpThanks =>
      'You\'re welcome! If you need anything else, just ask.';

  @override
  String get platinottoHelpAbout =>
      'I\'m Platinotto. Tell me what you want to prepare: a listing, a post, a reply to a client, a property graphic… Or tap one of the options below.';

  @override
  String get platinottoHelpTeam =>
      'The Team is Mia (marketing), Leo (clients) and Nico (viewings). Pick a task, the property and the tone: the text is written by the template or by AI, then you can copy or edit it.';

  @override
  String get platinottoHelpStudio =>
      'In Studio you create a property graphic: import the listing or upload a photo, choose template and signature, then download it or save it as a draft.';

  @override
  String get platinottoHelpPost =>
      'In Post you create a graphic on a topic, such as tips or fun facts: write title and text, pick the photo and save the draft.';

  @override
  String get platinottoHelpDrafts =>
      'In Drafts you find saved graphics and posts: you can edit them, choose the channels and get them ready to publish.';

  @override
  String get platinottoHelpNotUnderstood =>
      'I didn\'t get what to prepare. Pick below or try other words, e.g. «write a listing for the flat».';

  @override
  String get platinottoGenerate => 'Prepare the text';

  @override
  String get platinottoTone => 'Tone';

  @override
  String get platinottoSource => 'Who writes the text';

  @override
  String get platinottoSourceTemplate => 'Template';

  @override
  String get platinottoSourceAi => 'AI';

  @override
  String platinottoClient(String name) {
    return 'Client: $name';
  }
}
