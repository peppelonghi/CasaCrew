import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_network/casacrew_network.dart';

import 'ai_task_generator.dart';
import 'template_generators.dart';
import '../../domain/domain.dart';

/// Esegue ogni attività con il generator del suo tipo. Pattern **Registry**.
///
/// Per ogni [CrewTaskKind] tiene due generator: da modello ([templates]) e AI.
/// [run] usa quello AI quando il consulente sceglie l'AI e l'attività ne ha
/// uno, altrimenti quello da modello.
/// - nuova attività = un generator da modello + una riga in [templates] (e in
///   [CrewTaskRunnerImpl.live] per l'AI, col suo prompt nella Edge Function);
/// - un test controlla che ogni [CrewTaskKind] abbia entrambi.
/// La DI lo registra come [CrewTaskRunner] tramite `CrewDataModule`.
class CrewTaskRunnerImpl implements CrewTaskRunner {
  CrewTaskRunnerImpl(
    this._templates, {
    Map<CrewTaskKind, TaskGenerator<CrewTask>> ai = const {},
  }) : _ai = ai;

  /// Solo testi da modello (test e casi senza rete).
  factory CrewTaskRunnerImpl.defaults() => CrewTaskRunnerImpl(templates);

  /// Modello e AI per tutte le attività. Ogni generator AI ha come ripiego il
  /// generator da modello della stessa attività.
  factory CrewTaskRunnerImpl.live(
    PropertyTextApiClient api,
    DraftRepository drafts,
  ) => CrewTaskRunnerImpl(
    templates,
    ai: {
      CrewTaskKind.listing: AiTaskGenerator<ListingTask>(
        api, drafts, fallback: const ListingTemplateGenerator()),
      CrewTaskKind.socialPost: AiTaskGenerator<SocialPostTask>(
        api, drafts, fallback: const SocialPostTemplateGenerator()),
      CrewTaskKind.reelScript: AiTaskGenerator<ReelScriptTask>(
        api, drafts, fallback: const ReelScriptTemplateGenerator()),
      CrewTaskKind.firstReply: AiTaskGenerator<FirstReplyTask>(
        api, drafts, fallback: const FirstReplyTemplateGenerator()),
      CrewTaskKind.afterVisit: AiTaskGenerator<AfterVisitTask>(
        api, drafts, fallback: const AfterVisitTemplateGenerator()),
      CrewTaskKind.priceRequest: AiTaskGenerator<PriceRequestTask>(
        api, drafts, fallback: const PriceRequestTemplateGenerator()),
      CrewTaskKind.visitSheet: AiTaskGenerator<VisitSheetTask>(
        api, drafts, fallback: const VisitSheetTemplateGenerator()),
      CrewTaskKind.pitch: AiTaskGenerator<PitchTask>(
        api, drafts, fallback: const PitchTemplateGenerator()),
      CrewTaskKind.buyerQuestions: AiTaskGenerator<BuyerQuestionsTask>(
        api, drafts, fallback: const BuyerQuestionsTemplateGenerator()),
    },
  );

  /// Un generator da modello per ogni attività: la scelta "Modello" e il
  /// ripiego quando l'AI non risponde.
  static const Map<CrewTaskKind, TaskGenerator<CrewTask>> templates = {
    CrewTaskKind.listing: ListingTemplateGenerator(),
    CrewTaskKind.socialPost: SocialPostTemplateGenerator(),
    CrewTaskKind.reelScript: ReelScriptTemplateGenerator(),
    CrewTaskKind.firstReply: FirstReplyTemplateGenerator(),
    CrewTaskKind.afterVisit: AfterVisitTemplateGenerator(),
    CrewTaskKind.priceRequest: PriceRequestTemplateGenerator(),
    CrewTaskKind.visitSheet: VisitSheetTemplateGenerator(),
    CrewTaskKind.pitch: PitchTemplateGenerator(),
    CrewTaskKind.buyerQuestions: BuyerQuestionsTemplateGenerator(),
  };

  final Map<CrewTaskKind, TaskGenerator<CrewTask>> _templates;
  final Map<CrewTaskKind, TaskGenerator<CrewTask>> _ai;

  /// Le attività che hanno un generator da modello.
  Set<CrewTaskKind> get kinds => _templates.keys.toSet();

  /// Le attività che hanno un generator AI.
  Set<CrewTaskKind> get aiKinds => _ai.keys.toSet();

  /// Con `source` AI usa il generator AI dell'attività, se c'è; altrimenti
  /// quello da modello. Se il tipo non ha nessun generator restituisce un
  /// errore invece di lanciare.
  @override
  Future<Result<GeneratedText>> run(
    CrewTask task,
    CrewMember persona, {
    TextOrigin source = TextOrigin.template,
  }) {
    final generator =
        (source == TextOrigin.ai ? _ai[task.kind] : null) ?? _templates[task.kind];
    if (generator == null) {
      return Future.value(
        Result.failure(GenericError('Attività non disponibile: ${task.kind.name}')),
      );
    }
    return generator.generate(task, persona);
  }
}
