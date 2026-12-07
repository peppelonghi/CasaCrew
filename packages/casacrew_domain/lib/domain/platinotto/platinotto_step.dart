import 'package:equatable/equatable.dart';

import '../models/crew_task.dart';
import '../models/generated_text.dart';
import 'platinotto_property.dart';
import 'topic_post.dart';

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

/// Il server chiede un dettaglio in più.
final class AskClarification extends PlatinottoStep {
  const AskClarification(this.question);

  final String question;

  @override
  List<Object?> get props => [question];
}

/// Tutto pronto: la UI mostra il riepilogo e «Prepara il testo».
final class ReadyToGenerate extends PlatinottoStep {
  const ReadyToGenerate(this.kind);

  final CrewTaskKind kind;

  @override
  List<Object?> get props => [kind];
}

/// Risposta breve a una domanda generale.
final class Answer extends PlatinottoStep {
  const Answer(this.text);

  final String text;

  @override
  List<Object?> get props => [text];
}

/// Il testo preparato da [CrewTaskRunner].
final class Generated extends PlatinottoStep {
  const Generated(this.kind, this.text);

  final CrewTaskKind kind;
  final GeneratedText text;

  @override
  List<Object?> get props => [kind, text];
}

/// Immobile scelto per la grafica: la UI mostra «Apri lo Studio».
final class GraphicReady extends PlatinottoStep {
  const GraphicReady(this.property);

  final PlatinottoProperty property;

  @override
  List<Object?> get props => [property];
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
