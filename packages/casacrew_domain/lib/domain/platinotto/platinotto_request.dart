import 'package:equatable/equatable.dart';

import '../models/crew_member.dart';
import '../models/crew_task.dart';
import '../models/generated_text.dart';
import 'platinotto_property.dart';

/// Quello che Platinotto ha raccolto finora per preparare un testo.
class PlatinottoRequest extends Equatable {
  const PlatinottoRequest({
    this.kind,
    this.candidates = const [],
    this.property,
    this.clientName = '',
    this.tone,
    this.source = TextOrigin.template,
    this.graphic = false,
  });

  /// L'utente vuole la grafica dell'immobile, non un testo.
  final bool graphic;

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
    bool? graphic,
  }) =>
      PlatinottoRequest(
        kind: kind != null ? kind() : this.kind,
        candidates: candidates ?? this.candidates,
        property: property != null ? property() : this.property,
        clientName: clientName ?? this.clientName,
        tone: tone != null ? tone() : this.tone,
        source: source ?? this.source,
        graphic: graphic ?? this.graphic,
      );

  @override
  List<Object?> get props =>
      [kind, candidates, property, clientName, tone, source, graphic];
}
