import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_assistant/l10n/assistant_localizations.dart';
import '../../shared/crew_labels.dart';
import '../../../domain/domain.dart';


/// Il testo del messaggio di Platinotto per ogni passo del dominio.
extension PlatinottoChatLabels on AssistantLocalizations {
  String platinottoStep(PlatinottoStep step) => switch (step) {
    ChooseTask() => platinottoChooseTask,
    ChooseProperty() => platinottoChooseProperty,
    NoProperty() => platinottoNoProperty,
    AskClientName() => platinottoAskClient,
    ReadyToGenerate(:final kind) => platinottoRecognized(task(kind)),
    Generated(:final text) => text.text,
    TopicPostReady(:final post) =>
      '${post.title}\n\n${post.body}\n\n${post.caption}',
    HelpAnswer(:final topic) => switch (topic) {
      HelpTopic.greeting => platinottoHelpGreeting,
      HelpTopic.thanks => platinottoHelpThanks,
      HelpTopic.about => platinottoHelpAbout,
      HelpTopic.team => platinottoHelpTeam,
      HelpTopic.studio => platinottoHelpStudio,
      HelpTopic.post => platinottoHelpPost,
      HelpTopic.drafts => platinottoHelpDrafts,
      HelpTopic.notUnderstood => platinottoHelpNotUnderstood,
    },
    ChooseTopic() => platinottoChooseTopic,
    AskTopic() => platinottoAskTopic,
    TopicReady() => platinottoTopicSummary,
    AskTopicChange() => platinottoAskTopicChange,
    CaptionSaved(:final property) =>
      platinottoCaptionSaved(property.property.title),
  };

  /// Le 3 chip dell'argomento: le stesse di Contenuti social.
  String topic(DraftTopic topic) => switch (topic) {
    DraftTopic.curiosita => platinottoTopicCuriosita,
    DraftTopic.consigliVendita => platinottoTopicConsigliVendita,
    DraftTopic.consigliAcquisto => platinottoTopicConsigliAcquisto,
  };

  /// Le chip veloci della chat vuota, a gruppi: «Crea» (grafica e post su un
  /// argomento), poi le attività del Team per ruolo. Ogni chip ha l'etichetta
  /// che compare anche come messaggio dell'utente.
  List<(String, List<(PlatinottoShortcut, String)>)> platinottoShortcutGroups() =>
      [
        (
          platinottoShortcutsCreate,
          [
            (const GraphicShortcut(), platinottoChipGraphic),
            (const TopicPostShortcut(), platinottoChipTopicPost),
          ],
        ),
        for (final r in CrewRole.values)
          (
            role(r).toUpperCase(),
            [
              for (final kind in CrewTaskKind.of(r))
                (TaskShortcut(kind), task(kind)),
            ],
          ),
      ];
}
