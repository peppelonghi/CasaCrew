import 'package:equatable/equatable.dart';

import 'package:casacrew_domain/casacrew_domain.dart';
import '../domain.dart';

/// Cosa dice o chiede Platinotto in un suo messaggio.
sealed class PlatinottoStep extends Equatable {
  const PlatinottoStep();

  /// Leggibile nei log del manager.
  @override
  bool get stringify => true;

  @override
  List<Object?> get props => const [];
}

/// Più task possibili: l'utente sceglie.
final class ChooseTask extends PlatinottoStep {
  const ChooseTask(this.options);

  final List<CrewTaskKind> options;

  @override
  List<Object?> get props => [options];
}

/// Più immobili: l'utente sceglie quale.
final class ChooseProperty extends PlatinottoStep {
  const ChooseProperty(this.options);

  final List<PlatinottoProperty> options;

  @override
  List<Object?> get props => [options];
}

/// Non c'è nessun immobile: va creato prima nello Studio.
final class NoProperty extends PlatinottoStep {
  const NoProperty();
}

/// Il task richiede il nome del cliente e manca.
final class AskClientName extends PlatinottoStep {
  const AskClientName();
}

/// Tutto pronto: la UI mostra il riepilogo e «Prepara il testo».
final class ReadyToGenerate extends PlatinottoStep {
  const ReadyToGenerate(this.kind);

  final CrewTaskKind kind;

  @override
  List<Object?> get props => [kind];
}

/// Il testo preparato da [CrewTaskRunner].
final class Generated extends PlatinottoStep {
  const Generated(this.kind, this.text);

  final CrewTaskKind kind;
  final GeneratedText text;

  @override
  List<Object?> get props => [kind, text];
}

/// Post su un argomento pronto: la UI mostra «Apri la grafica».
final class TopicPostReady extends PlatinottoStep {
  const TopicPostReady(this.post);

  final TopicPost post;

  @override
  List<Object?> get props => [post];
}

/// La didascalia generata è stata salvata nella bozza dell'immobile.
final class CaptionSaved extends PlatinottoStep {
  const CaptionSaved(this.property);

  final PlatinottoProperty property;

  @override
  List<Object?> get props => [property];
}

/// Dopo «Rigenera» su un post: Platinotto chiede cosa cambiare.
final class AskTopicChange extends PlatinottoStep {
  const AskTopicChange();
}

/// Post su un argomento: Platinotto chiede che tipo di post (le 3 chip,
/// gli stessi argomenti di Contenuti social).
final class ChooseTopic extends PlatinottoStep {
  const ChooseTopic();
}

/// Argomento scelto: Platinotto chiede di cosa parlare.
final class AskTopic extends PlatinottoStep {
  const AskTopic(this.topic);

  final DraftTopic topic;

  @override
  List<Object?> get props => [topic];
}

/// Post su un argomento: argomento e brief raccolti. Platinotto mostra il
/// riepilogo con il tono da scegliere e «Prepara il post».
final class TopicReady extends PlatinottoStep {
  const TopicReady(this.topic, this.brief);

  final DraftTopic topic;
  final String brief;

  @override
  List<Object?> get props => [topic, brief];
}

/// Risposta fissa a un saluto o a una domanda sull'app.
final class HelpAnswer extends PlatinottoStep {
  const HelpAnswer(this.topic);

  final HelpTopic topic;

  @override
  List<Object?> get props => [topic];
}
