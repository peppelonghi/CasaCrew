import 'package:equatable/equatable.dart';

import 'package:casacrew_domain/casacrew_domain.dart';
import '../domain.dart';

/// Quello che Platinotto ha raccolto finora per preparare un testo.
class PlatinottoRequest extends Equatable {
  const PlatinottoRequest({
    this.kind,
    this.candidates = const [],
    this.property,
    this.clientName = '',
    this.tone,
    this.source = TextOrigin.template,
  });

  /// Il task scelto. `null` finché non è chiaro.
  final CrewTaskKind? kind;

  /// Le opzioni mostrate quando la frase poteva voler dire più task.
  final List<CrewTaskKind> candidates;

  final PlatinottoProperty? property;

  final String clientName;

  /// Il tono. `null` = il carattere del membro del ruolo del task.
  final Character? tone;

  /// Chi scrive il testo: modello o AI.
  final TextOrigin source;

  PlatinottoRequest copyWith({
    CrewTaskKind? Function()? kind,
    List<CrewTaskKind>? candidates,
    PlatinottoProperty? Function()? property,
    String? clientName,
    Character? Function()? tone,
    TextOrigin? source,
  }) =>
      PlatinottoRequest(
        kind: kind != null ? kind() : this.kind,
        candidates: candidates ?? this.candidates,
        property: property != null ? property() : this.property,
        clientName: clientName ?? this.clientName,
        tone: tone != null ? tone() : this.tone,
        source: source ?? this.source,
      );

  @override
  List<Object?> get props =>
      [kind, candidates, property, clientName, tone, source];
}
