import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:equatable/equatable.dart';
import '../domain.dart';

/// Una richiesta di testo completa, pronta da eseguire. Pattern **Command**.
///
/// Un sottotipo per ogni [CrewTaskKind]: il sottotipo dice *cosa* scrivere,
/// i campi dicono *con quali dati* (immobile, tono e, per i [ClientTask], il
/// nome del cliente). Chi lo esegue è il [TaskGenerator] del suo tipo,
/// scelto da [CrewTaskRunner].
///
/// Flusso: [CrewTask.of] (Factory) → [CrewTaskRunner.run] (Registry) →
/// [TaskGenerator.generate] (Strategy) → [GeneratedText].
sealed class CrewTask extends Equatable {
  const CrewTask({
    required this.draftId,
    required this.property,
    required this.tone,
  });

  /// La bozza dell'immobile. Il generator AI manda solo questo id: i dati li
  /// legge il server dalla bozza sincronizzata.
  final String draftId;

  /// L'immobile di cui parla il testo: gli stessi dati delle bozze. Lo usano i
  /// generator da modello, che girano sul telefono.
  final PropertySubject property;

  final Character tone;

  /// Crea il comando di tipo [kind]. Pattern **Factory**.
  ///
  /// Lo `switch` è esaustivo e senza `_`: se aggiungi un valore a
  /// [CrewTaskKind] il progetto non compila finché non dici quale comando
  /// crea. [clientName] conta solo se [CrewTaskKind.needsClient].
  factory CrewTask.of(
    CrewTaskKind kind, {
    required String draftId,
    required PropertySubject property,
    required Character tone,
    String clientName = '',
  }) => switch (kind) {
    CrewTaskKind.listing => ListingTask(draftId: draftId, property: property, tone: tone),
    CrewTaskKind.socialPost => SocialPostTask(draftId: draftId, property: property, tone: tone),
    CrewTaskKind.reelScript => ReelScriptTask(draftId: draftId, property: property, tone: tone),
    CrewTaskKind.firstReply =>
      FirstReplyTask(draftId: draftId, property: property, tone: tone, clientName: clientName),
    CrewTaskKind.afterVisit =>
      AfterVisitTask(draftId: draftId, property: property, tone: tone, clientName: clientName),
    CrewTaskKind.priceRequest =>
      PriceRequestTask(draftId: draftId, property: property, tone: tone, clientName: clientName),
    CrewTaskKind.visitSheet => VisitSheetTask(draftId: draftId, property: property, tone: tone),
    CrewTaskKind.pitch => PitchTask(draftId: draftId, property: property, tone: tone),
    CrewTaskKind.buyerQuestions =>
      BuyerQuestionsTask(draftId: draftId, property: property, tone: tone, clientName: clientName),
  };

  CrewTaskKind get kind;

  @override
  List<Object?> get props => [kind, draftId, property, tone];
}

/// Un'attività che riguarda un cliente: oltre a immobile e tono serve il suo
/// nome. Corrisponde a [CrewTaskKind.needsClient] (lo verifica un test).
///
/// La UI mostra il campo "Nome del cliente" per questi tipi. Non tutti sono
/// messaggi al cliente: [BuyerQuestionsTask] è una lista di domande per te.
sealed class ClientTask extends CrewTask {
  const ClientTask({
    required super.draftId,
    required super.property,
    required super.tone,
    required this.clientName,
  });

  final String clientName;

  @override
  List<Object?> get props => [...super.props, clientName];
}

// Marketing

final class ListingTask extends CrewTask {
  const ListingTask({required super.draftId,
    required super.property, required super.tone});

  @override
  CrewTaskKind get kind => CrewTaskKind.listing;
}

final class SocialPostTask extends CrewTask {
  const SocialPostTask({required super.draftId,
    required super.property, required super.tone});

  @override
  CrewTaskKind get kind => CrewTaskKind.socialPost;
}

final class ReelScriptTask extends CrewTask {
  const ReelScriptTask({required super.draftId,
    required super.property, required super.tone});

  @override
  CrewTaskKind get kind => CrewTaskKind.reelScript;
}

// Clienti

final class FirstReplyTask extends ClientTask {
  const FirstReplyTask({
    required super.draftId,
    required super.property,
    required super.tone,
    required super.clientName,
  });

  @override
  CrewTaskKind get kind => CrewTaskKind.firstReply;
}

final class AfterVisitTask extends ClientTask {
  const AfterVisitTask({
    required super.draftId,
    required super.property,
    required super.tone,
    required super.clientName,
  });

  @override
  CrewTaskKind get kind => CrewTaskKind.afterVisit;
}

final class PriceRequestTask extends ClientTask {
  const PriceRequestTask({
    required super.draftId,
    required super.property,
    required super.tone,
    required super.clientName,
  });

  @override
  CrewTaskKind get kind => CrewTaskKind.priceRequest;
}

// Visite

final class VisitSheetTask extends CrewTask {
  const VisitSheetTask({required super.draftId,
    required super.property, required super.tone});

  @override
  CrewTaskKind get kind => CrewTaskKind.visitSheet;
}

final class PitchTask extends CrewTask {
  const PitchTask({required super.draftId,
    required super.property, required super.tone});

  @override
  CrewTaskKind get kind => CrewTaskKind.pitch;
}

final class BuyerQuestionsTask extends ClientTask {
  const BuyerQuestionsTask({
    required super.draftId,
    required super.property,
    required super.tone,
    required super.clientName,
  });

  @override
  CrewTaskKind get kind => CrewTaskKind.buyerQuestions;
}
