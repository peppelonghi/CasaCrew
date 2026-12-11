import 'package:equatable/equatable.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import '../domain.dart';


/// I dati trovati nella frase dell'utente, oltre al tipo di attività.
///
/// Contiene solo ciò che l'utente ha detto davvero: mai valori inventati.
class TaskSlots extends Equatable {
  const TaskSlots({this.clientName});

  @override
  bool get stringify => true;

  /// Il nome del cliente, se la frase lo dice («rispondi a Marco…»).
  final String? clientName;

  static const empty = TaskSlots();

  @override
  List<Object?> get props => [clientName];
}

/// Cosa ha capito l'interprete locale ([PlatinottoInterpreter]).
sealed class TaskInterpretation extends Equatable {
  const TaskInterpretation();

  /// Leggibile nei log del manager.
  @override
  bool get stringify => true;
}

/// Un solo task, riconosciuto con certezza.
final class TaskMatch extends TaskInterpretation {
  const TaskMatch(this.kind, {this.slots = TaskSlots.empty});

  final CrewTaskKind kind;
  final TaskSlots slots;

  @override
  List<Object?> get props => [kind, slots];
}

/// Più task plausibili: decide l'utente, senza chiamare l'AI.
final class TaskChoices extends TaskInterpretation {
  const TaskChoices(this.kinds, {this.slots = TaskSlots.empty});

  final List<CrewTaskKind> kinds;
  final TaskSlots slots;

  @override
  List<Object?> get props => [kinds, slots];
}

/// Il locale non ha capito: si chiede al server.
final class TaskUnresolved extends TaskInterpretation {
  const TaskUnresolved();

  @override
  List<Object?> get props => const [];
}

/// Una grafica dell'immobile: si scrive la didascalia del post
/// ([CrewTaskKind.socialPost]) e si apre lo Studio sulla sua bozza.
final class GraphicMatch extends TaskInterpretation {
  const GraphicMatch();

  @override
  List<Object?> get props => const [];
}

/// Un post su un argomento: lo scrive il server (serve l'AI).
final class TopicPostMatch extends TaskInterpretation {
  const TopicPostMatch();

  @override
  List<Object?> get props => const [];
}

/// Di cosa parla un saluto o una domanda sull'app.
/// [notUnderstood]: l'interprete non ha capito la richiesta.
enum HelpTopic { greeting, thanks, about, team, studio, post, drafts, notUnderstood }

/// Saluti, ringraziamenti e domande sull'app: risposta fissa, senza AI.
final class HelpMatch extends TaskInterpretation {
  const HelpMatch(this.topic);

  final HelpTopic topic;

  @override
  List<Object?> get props => [topic];
}
