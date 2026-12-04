import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'crew_localizations_en.dart';
import 'crew_localizations_it.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of CrewLocalizations
/// returned by `CrewLocalizations.of(context)`.
///
/// Applications need to include `CrewLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/crew_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: CrewLocalizations.localizationsDelegates,
///   supportedLocales: CrewLocalizations.supportedLocales,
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
/// be consistent with the languages listed in the CrewLocalizations.supportedLocales
/// property.
abstract class CrewLocalizations {
  CrewLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static CrewLocalizations? of(BuildContext context) {
    return Localizations.of<CrewLocalizations>(context, CrewLocalizations);
  }

  static const LocalizationsDelegate<CrewLocalizations> delegate =
      _CrewLocalizationsDelegate();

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
  /// **'Social post'**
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
  /// **'Written by AI in the chosen tone: takes a few seconds and uses the AI budget.'**
  String get crewTaskSourceAiHint;

  /// No description provided for @crewTaskAiFallback.
  ///
  /// In en, this message translates to:
  /// **'The AI didn\'t respond: this text comes from the template. Try again with Regenerate.'**
  String get crewTaskAiFallback;
}

class _CrewLocalizationsDelegate
    extends LocalizationsDelegate<CrewLocalizations> {
  const _CrewLocalizationsDelegate();

  @override
  Future<CrewLocalizations> load(Locale locale) {
    return SynchronousFuture<CrewLocalizations>(
      lookupCrewLocalizations(locale),
    );
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'it'].contains(locale.languageCode);

  @override
  bool shouldReload(_CrewLocalizationsDelegate old) => false;
}

CrewLocalizations lookupCrewLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return CrewLocalizationsEn();
    case 'it':
      return CrewLocalizationsIt();
  }

  throw FlutterError(
    'CrewLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
