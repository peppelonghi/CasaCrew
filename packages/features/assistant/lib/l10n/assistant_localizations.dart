import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'assistant_localizations_en.dart';
import 'assistant_localizations_it.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AssistantLocalizations
/// returned by `AssistantLocalizations.of(context)`.
///
/// Applications need to include `AssistantLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/assistant_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AssistantLocalizations.localizationsDelegates,
///   supportedLocales: AssistantLocalizations.supportedLocales,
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
/// be consistent with the languages listed in the AssistantLocalizations.supportedLocales
/// property.
abstract class AssistantLocalizations {
  AssistantLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AssistantLocalizations? of(BuildContext context) {
    return Localizations.of<AssistantLocalizations>(
      context,
      AssistantLocalizations,
    );
  }

  static const LocalizationsDelegate<AssistantLocalizations> delegate =
      _AssistantLocalizationsDelegate();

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

  /// Title of the crew screen (Team tab).
  ///
  /// In en, this message translates to:
  /// **'Your crew'**
  String get crewTitle;

  /// No description provided for @crewLoadError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load your crew.'**
  String get crewLoadError;

  /// No description provided for @crewEditMember.
  ///
  /// In en, this message translates to:
  /// **'Edit {name}'**
  String crewEditMember(String name);

  /// No description provided for @crewRoleMarketing.
  ///
  /// In en, this message translates to:
  /// **'Marketing'**
  String get crewRoleMarketing;

  /// No description provided for @crewRoleClients.
  ///
  /// In en, this message translates to:
  /// **'Client assistant'**
  String get crewRoleClients;

  /// No description provided for @crewRoleVisits.
  ///
  /// In en, this message translates to:
  /// **'Viewing assistant'**
  String get crewRoleVisits;

  /// No description provided for @crewCharacterPrecise.
  ///
  /// In en, this message translates to:
  /// **'Precise'**
  String get crewCharacterPrecise;

  /// No description provided for @crewCharacterEmpathetic.
  ///
  /// In en, this message translates to:
  /// **'Empathetic'**
  String get crewCharacterEmpathetic;

  /// No description provided for @crewCharacterBrilliant.
  ///
  /// In en, this message translates to:
  /// **'Brilliant'**
  String get crewCharacterBrilliant;

  /// No description provided for @crewTaskListing.
  ///
  /// In en, this message translates to:
  /// **'Property listing'**
  String get crewTaskListing;

  /// No description provided for @crewTaskSocialPost.
  ///
  /// In en, this message translates to:
  /// **'Post caption'**
  String get crewTaskSocialPost;

  /// No description provided for @crewTaskReelScript.
  ///
  /// In en, this message translates to:
  /// **'Reel script'**
  String get crewTaskReelScript;

  /// No description provided for @crewTaskFirstReply.
  ///
  /// In en, this message translates to:
  /// **'First reply'**
  String get crewTaskFirstReply;

  /// No description provided for @crewTaskAfterVisit.
  ///
  /// In en, this message translates to:
  /// **'After the viewing'**
  String get crewTaskAfterVisit;

  /// No description provided for @crewTaskPriceRequest.
  ///
  /// In en, this message translates to:
  /// **'Price enquiry'**
  String get crewTaskPriceRequest;

  /// No description provided for @crewTaskVisitSheet.
  ///
  /// In en, this message translates to:
  /// **'Viewing sheet'**
  String get crewTaskVisitSheet;

  /// No description provided for @crewTaskPitch.
  ///
  /// In en, this message translates to:
  /// **'60-second pitch'**
  String get crewTaskPitch;

  /// No description provided for @crewTaskBuyerQuestions.
  ///
  /// In en, this message translates to:
  /// **'Questions for the buyer'**
  String get crewTaskBuyerQuestions;

  /// No description provided for @crewTaskWith.
  ///
  /// In en, this message translates to:
  /// **'With {name} · {role}'**
  String crewTaskWith(String name, String role);

  /// No description provided for @crewTaskProperty.
  ///
  /// In en, this message translates to:
  /// **'Property'**
  String get crewTaskProperty;

  /// No description provided for @crewTaskNoProperties.
  ///
  /// In en, this message translates to:
  /// **'You have no properties yet. Add one in the Studio and come back.'**
  String get crewTaskNoProperties;

  /// No description provided for @crewTaskPropertiesError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load your properties.'**
  String get crewTaskPropertiesError;

  /// No description provided for @crewTaskClientName.
  ///
  /// In en, this message translates to:
  /// **'Client name'**
  String get crewTaskClientName;

  /// No description provided for @crewTaskClientHint.
  ///
  /// In en, this message translates to:
  /// **'E.g. Mrs Russo'**
  String get crewTaskClientHint;

  /// No description provided for @crewTaskClientMissing.
  ///
  /// In en, this message translates to:
  /// **'Enter the client\'s name'**
  String get crewTaskClientMissing;

  /// No description provided for @crewTaskTone.
  ///
  /// In en, this message translates to:
  /// **'Tone · starts from {name}\'s character'**
  String crewTaskTone(String name);

  /// No description provided for @crewTaskGenerate.
  ///
  /// In en, this message translates to:
  /// **'Prepare the text'**
  String get crewTaskGenerate;

  /// No description provided for @crewTaskRegenerate.
  ///
  /// In en, this message translates to:
  /// **'Regenerate'**
  String get crewTaskRegenerate;

  /// No description provided for @crewTaskCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get crewTaskCopy;

  /// No description provided for @crewTaskCopied.
  ///
  /// In en, this message translates to:
  /// **'Text copied'**
  String get crewTaskCopied;

  /// No description provided for @crewTaskText.
  ///
  /// In en, this message translates to:
  /// **'Text'**
  String get crewTaskText;

  /// No description provided for @crewTaskFromTemplate.
  ///
  /// In en, this message translates to:
  /// **'From template · {tone} tone'**
  String crewTaskFromTemplate(String tone);

  /// No description provided for @crewTaskFromAi.
  ///
  /// In en, this message translates to:
  /// **'AI · {tone} tone'**
  String crewTaskFromAi(String tone);

  /// No description provided for @crewTaskEditable.
  ///
  /// In en, this message translates to:
  /// **'You can edit it here'**
  String get crewTaskEditable;

  /// No description provided for @crewTaskError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t prepare the text.'**
  String get crewTaskError;

  /// No description provided for @crewMemberName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get crewMemberName;

  /// No description provided for @crewMemberCharacter.
  ///
  /// In en, this message translates to:
  /// **'Character'**
  String get crewMemberCharacter;

  /// No description provided for @crewMemberCharacterHint.
  ///
  /// In en, this message translates to:
  /// **'Sets the starting tone of the texts you prepare with {name}. You can always change it on a single text.'**
  String crewMemberCharacterHint(String name);

  /// No description provided for @crewMemberSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get crewMemberSave;

  /// No description provided for @crewMemberSaved.
  ///
  /// In en, this message translates to:
  /// **'Changes saved'**
  String get crewMemberSaved;

  /// No description provided for @crewMemberNameMissing.
  ///
  /// In en, this message translates to:
  /// **'The name can\'t be empty'**
  String get crewMemberNameMissing;

  /// No description provided for @crewMemberSaveError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save your changes.'**
  String get crewMemberSaveError;

  /// No description provided for @crewBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get crewBack;

  /// No description provided for @crewTaskSource.
  ///
  /// In en, this message translates to:
  /// **'Who writes the text'**
  String get crewTaskSource;

  /// No description provided for @crewTaskSourceTemplate.
  ///
  /// In en, this message translates to:
  /// **'Template'**
  String get crewTaskSourceTemplate;

  /// No description provided for @crewTaskSourceAi.
  ///
  /// In en, this message translates to:
  /// **'AI'**
  String get crewTaskSourceAi;

  /// No description provided for @crewTaskSourceTemplateHint.
  ///
  /// In en, this message translates to:
  /// **'Instant and free, always the same for the same data.'**
  String get crewTaskSourceTemplateHint;

  /// No description provided for @crewTaskSourceAiHint.
  ///
  /// In en, this message translates to:
  /// **'Written by AI in the chosen tone: takes a few seconds.'**
  String get crewTaskSourceAiHint;

  /// No description provided for @crewTaskAiFallback.
  ///
  /// In en, this message translates to:
  /// **'The AI didn\'t respond: this text comes from the template. Try again with Regenerate.'**
  String get crewTaskAiFallback;

  /// No description provided for @platinottoTitle.
  ///
  /// In en, this message translates to:
  /// **'Platinotto'**
  String get platinottoTitle;

  /// No description provided for @platinottoInputHint.
  ///
  /// In en, this message translates to:
  /// **'Tell me what you want to prepare'**
  String get platinottoInputHint;

  /// No description provided for @platinottoSend.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get platinottoSend;

  /// No description provided for @platinottoBusy.
  ///
  /// In en, this message translates to:
  /// **'Preparing your response…'**
  String get platinottoBusy;

  /// No description provided for @platinottoChooseTask.
  ///
  /// In en, this message translates to:
  /// **'Which task would you like to prepare?'**
  String get platinottoChooseTask;

  /// No description provided for @platinottoChooseProperty.
  ///
  /// In en, this message translates to:
  /// **'Which property do you mean?'**
  String get platinottoChooseProperty;

  /// No description provided for @platinottoNoProperty.
  ///
  /// In en, this message translates to:
  /// **'Create a property in Studio first.'**
  String get platinottoNoProperty;

  /// No description provided for @platinottoAskClient.
  ///
  /// In en, this message translates to:
  /// **'What is the client\'s name?'**
  String get platinottoAskClient;

  /// No description provided for @platinottoRecognized.
  ///
  /// In en, this message translates to:
  /// **'Task recognized: {task}'**
  String platinottoRecognized(String task);

  /// No description provided for @platinottoError.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Try again.'**
  String get platinottoError;

  /// No description provided for @platinottoRegenerate.
  ///
  /// In en, this message translates to:
  /// **'Regenerate'**
  String get platinottoRegenerate;

  /// No description provided for @platinottoCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get platinottoCopy;

  /// No description provided for @platinottoRestart.
  ///
  /// In en, this message translates to:
  /// **'Start over'**
  String get platinottoRestart;

  /// No description provided for @platinottoCopied.
  ///
  /// In en, this message translates to:
  /// **'Text copied'**
  String get platinottoCopied;

  /// No description provided for @platinottoUseAsCaption.
  ///
  /// In en, this message translates to:
  /// **'Use as caption'**
  String get platinottoUseAsCaption;

  /// No description provided for @platinottoOpenGraphic.
  ///
  /// In en, this message translates to:
  /// **'Open in Social content'**
  String get platinottoOpenGraphic;

  /// No description provided for @platinottoOpenStudio.
  ///
  /// In en, this message translates to:
  /// **'Open Studio'**
  String get platinottoOpenStudio;

  /// No description provided for @platinottoUseAndOpenStudio.
  ///
  /// In en, this message translates to:
  /// **'Use it and open the Studio'**
  String get platinottoUseAndOpenStudio;

  /// No description provided for @platinottoReplaceCaptionTitle.
  ///
  /// In en, this message translates to:
  /// **'Replace the caption?'**
  String get platinottoReplaceCaptionTitle;

  /// No description provided for @platinottoReplaceCaptionMessage.
  ///
  /// In en, this message translates to:
  /// **'The draft already has a caption: it will be replaced with this text.'**
  String get platinottoReplaceCaptionMessage;

  /// No description provided for @platinottoCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get platinottoCancel;

  /// No description provided for @platinottoReplace.
  ///
  /// In en, this message translates to:
  /// **'Replace'**
  String get platinottoReplace;

  /// No description provided for @platinottoGraphicReady.
  ///
  /// In en, this message translates to:
  /// **'I\'ll prepare the graphic for “{title}” in Studio.'**
  String platinottoGraphicReady(String title);

  /// No description provided for @platinottoCaptionSaved.
  ///
  /// In en, this message translates to:
  /// **'Caption saved in the “{title}” draft.'**
  String platinottoCaptionSaved(String title);

  /// No description provided for @platinottoAskTopicChange.
  ///
  /// In en, this message translates to:
  /// **'What would you like to change?'**
  String get platinottoAskTopicChange;

  /// No description provided for @platinottoTopicChangeHint.
  ///
  /// In en, this message translates to:
  /// **'E.g. shorter, more formal tone'**
  String get platinottoTopicChangeHint;

  /// No description provided for @platinottoGreeting.
  ///
  /// In en, this message translates to:
  /// **'Hi, how can I help you?'**
  String get platinottoGreeting;

  /// No description provided for @platinottoChipGraphic.
  ///
  /// In en, this message translates to:
  /// **'Property graphic'**
  String get platinottoChipGraphic;

  /// No description provided for @platinottoChipTopicPost.
  ///
  /// In en, this message translates to:
  /// **'Post on a topic'**
  String get platinottoChipTopicPost;

  /// No description provided for @platinottoShortcutsCreate.
  ///
  /// In en, this message translates to:
  /// **'CREATE'**
  String get platinottoShortcutsCreate;

  /// No description provided for @platinottoAskTopic.
  ///
  /// In en, this message translates to:
  /// **'What would you like to talk about?'**
  String get platinottoAskTopic;

  /// No description provided for @platinottoTopicSummary.
  ///
  /// In en, this message translates to:
  /// **'Pick a tone and I\'ll write the post.'**
  String get platinottoTopicSummary;

  /// No description provided for @platinottoWriteTopicPost.
  ///
  /// In en, this message translates to:
  /// **'Write the post'**
  String get platinottoWriteTopicPost;

  /// No description provided for @platinottoChooseTopic.
  ///
  /// In en, this message translates to:
  /// **'What kind of post would you like?'**
  String get platinottoChooseTopic;

  /// No description provided for @platinottoTopicCuriosita.
  ///
  /// In en, this message translates to:
  /// **'Curiosities'**
  String get platinottoTopicCuriosita;

  /// No description provided for @platinottoTopicConsigliVendita.
  ///
  /// In en, this message translates to:
  /// **'Selling tips'**
  String get platinottoTopicConsigliVendita;

  /// No description provided for @platinottoTopicConsigliAcquisto.
  ///
  /// In en, this message translates to:
  /// **'Buying tips'**
  String get platinottoTopicConsigliAcquisto;

  /// No description provided for @platinottoTopicHint.
  ///
  /// In en, this message translates to:
  /// **'E.g. three mistakes to avoid when selling'**
  String get platinottoTopicHint;

  /// No description provided for @platinottoHelpGreeting.
  ///
  /// In en, this message translates to:
  /// **'Hi! I can write Team texts, open a property graphic or prepare a post on a topic. What do you need?'**
  String get platinottoHelpGreeting;

  /// No description provided for @platinottoHelpThanks.
  ///
  /// In en, this message translates to:
  /// **'You\'re welcome! If you need anything else, just ask.'**
  String get platinottoHelpThanks;

  /// No description provided for @platinottoHelpAbout.
  ///
  /// In en, this message translates to:
  /// **'I\'m Platinotto. Tell me what you want to prepare: a listing, a post, a reply to a client, a property graphic… Or tap one of the options below.'**
  String get platinottoHelpAbout;

  /// No description provided for @platinottoHelpTeam.
  ///
  /// In en, this message translates to:
  /// **'The Team is Mia (marketing), Leo (clients) and Nico (viewings). Pick a task, the property and the tone: the text is written by the template or by AI, then you can copy or edit it.'**
  String get platinottoHelpTeam;

  /// No description provided for @platinottoHelpStudio.
  ///
  /// In en, this message translates to:
  /// **'In Studio you create a property graphic: import the listing or upload a photo, choose template and signature, then download it or save it as a draft.'**
  String get platinottoHelpStudio;

  /// No description provided for @platinottoHelpPost.
  ///
  /// In en, this message translates to:
  /// **'In Post you create a graphic on a topic, such as tips or fun facts: write title and text, pick the photo and save the draft.'**
  String get platinottoHelpPost;

  /// No description provided for @platinottoHelpDrafts.
  ///
  /// In en, this message translates to:
  /// **'In Drafts you find saved graphics and posts: you can edit them, choose the channels and get them ready to publish.'**
  String get platinottoHelpDrafts;

  /// No description provided for @platinottoHelpNotUnderstood.
  ///
  /// In en, this message translates to:
  /// **'I didn\'t get what to prepare. Pick below or try other words, e.g. «write a listing for the flat».'**
  String get platinottoHelpNotUnderstood;

  /// No description provided for @platinottoGenerate.
  ///
  /// In en, this message translates to:
  /// **'Prepare the text'**
  String get platinottoGenerate;

  /// No description provided for @platinottoTone.
  ///
  /// In en, this message translates to:
  /// **'Tone'**
  String get platinottoTone;

  /// No description provided for @platinottoSource.
  ///
  /// In en, this message translates to:
  /// **'Who writes the text'**
  String get platinottoSource;

  /// No description provided for @platinottoSourceTemplate.
  ///
  /// In en, this message translates to:
  /// **'Template'**
  String get platinottoSourceTemplate;

  /// No description provided for @platinottoSourceAi.
  ///
  /// In en, this message translates to:
  /// **'AI'**
  String get platinottoSourceAi;

  /// No description provided for @platinottoClient.
  ///
  /// In en, this message translates to:
  /// **'Client: {name}'**
  String platinottoClient(String name);
}

class _AssistantLocalizationsDelegate
    extends LocalizationsDelegate<AssistantLocalizations> {
  const _AssistantLocalizationsDelegate();

  @override
  Future<AssistantLocalizations> load(Locale locale) {
    return SynchronousFuture<AssistantLocalizations>(
      lookupAssistantLocalizations(locale),
    );
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'it'].contains(locale.languageCode);

  @override
  bool shouldReload(_AssistantLocalizationsDelegate old) => false;
}

AssistantLocalizations lookupAssistantLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AssistantLocalizationsEn();
    case 'it':
      return AssistantLocalizationsIt();
  }

  throw FlutterError(
    'AssistantLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
