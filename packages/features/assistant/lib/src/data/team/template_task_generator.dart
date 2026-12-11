import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:flutter/foundation.dart' show protected;

import 'crew_voice.dart';
import 'property_facts.dart';
import '../../domain/domain.dart';

/// Base dei generator da modello. Pattern **Template Method** sopra la
/// Strategy [TaskGenerator].
///
/// [generate] è fisso per tutti: prepara [PropertyFacts] dall'immobile e
/// [CrewVoice] dal tono, chiama [compose] e impacchetta il risultato in un
/// [GeneratedText] con origine `template`. Ogni attività implementa solo
/// [compose]. Niente rete, niente costi: a parità di dati il testo è uguale.
abstract class TemplateTaskGenerator<T extends CrewTask>
    implements TaskGenerator<T> {
  const TemplateTaskGenerator();

  @override
  Future<Result<GeneratedText>> generate(T task, CrewMember persona) async {
    final text = compose(task, PropertyFacts(task.property), CrewVoice(task.tone));
    return Result.success(
      GeneratedText(text: text.trim(), origin: TextOrigin.template),
    );
  }

  @protected
  String compose(T task, PropertyFacts p, CrewVoice voice);
}

/// Base dei messaggi a un cliente (prima risposta, dopo la visita, prezzo).
/// Secondo livello di **Template Method**.
///
/// Fissa la forma del messaggio: apertura col nome del cliente, [body],
/// chiusura; apertura e chiusura vengono da [CrewVoice]. Ogni messaggio
/// scrive solo [body].
abstract class ClientMessageGenerator<T extends ClientTask>
    extends TemplateTaskGenerator<T> {
  const ClientMessageGenerator();

  @override
  String compose(T task, PropertyFacts p, CrewVoice voice) =>
      [voice.opening(task.clientName), body(task, p), voice.closing].join('\n\n');

  @protected
  String body(T task, PropertyFacts p);
}
