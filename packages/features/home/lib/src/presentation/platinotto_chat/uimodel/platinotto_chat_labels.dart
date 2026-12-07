import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_home/l10n/home_localizations.dart';

import '../../tab_team/screen/widgets/team_labels.dart';

/// Il testo del messaggio di Platinotto per ogni passo del dominio.
extension PlatinottoChatLabels on HomeLocalizations {
  String platinottoStep(PlatinottoStep step) => switch (step) {
    ChooseTask() => platinottoChooseTask,
    ChooseProperty() => platinottoChooseProperty,
    NoProperty() => platinottoNoProperty,
    AskClientName() => platinottoAskClient,
    AskClarification(:final question) => question,
    ReadyToGenerate(:final kind) => platinottoRecognized(teamTask(kind)),
    Answer(:final text) => text,
    Generated(:final text) => text.text,
    GraphicReady(:final property) =>
      platinottoGraphicReady(property.property.title),
    TopicPostReady(:final post) =>
      '${post.title}\n\n${post.body}\n\n${post.caption}',
    AskTopicChange() => platinottoAskTopicChange,
    CaptionSaved(:final property) =>
      platinottoCaptionSaved(property.property.title),
  };
}
