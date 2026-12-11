import 'package:equatable/equatable.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import '../domain.dart';


/// Una chip veloce della chat vuota: fa partire un flusso senza passare
/// dall'interprete ([PlatinottoManager.quickStart]).
sealed class PlatinottoShortcut extends Equatable {
  const PlatinottoShortcut();

  @override
  bool get stringify => true;

  @override
  List<Object?> get props => const [];
}

/// Uno dei 9 testi del Team.
final class TaskShortcut extends PlatinottoShortcut {
  const TaskShortcut(this.kind);

  final CrewTaskKind kind;

  @override
  List<Object?> get props => [kind];
}

/// La grafica di un immobile: Platinotto scrive la didascalia del post e
/// apre lo Studio sulla bozza.
final class GraphicShortcut extends PlatinottoShortcut {
  const GraphicShortcut();
}

/// Un post su un argomento: Platinotto chiede di cosa parlare.
final class TopicPostShortcut extends PlatinottoShortcut {
  const TopicPostShortcut();
}
