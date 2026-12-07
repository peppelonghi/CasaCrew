import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:injectable/injectable.dart';

/// Fallback temporaneo, finché non c'è la funzione Supabase `platinotto`:
/// nessuna chiamata di rete.
///
/// - Post su un argomento ([topicPost]): un post finto, per provare il flusso
///   «Apri la grafica».
/// - Altro: chiede quale attività preparare.
@LazySingleton(as: PlatinottoRepository)
class MockPlatinottoRepository implements PlatinottoRepository {
  @override
  Future<Result<RemoteInterpretation>> interpret({
    required String requestId,
    required String text,
    bool topicPost = false,
    TopicPost? revise,
  }) async {
    // Modifica di un post: lo stub non sa riscrivere, segna solo il titolo.
    if (revise != null) {
      return Success(
        RemoteTopicPost(
          TopicPost(
            topic: revise.topic,
            title: revise.title,
            body: revise.body,
            caption: '${revise.caption}\n\n(Modifica richiesta: $text)',
          ),
        ),
      );
    }
    if (topicPost) {
      return const Success(
        RemoteTopicPost(
          TopicPost(
            topic: DraftTopic.consigliVendita,
            title: 'Tre consigli per vendere casa',
            body: 'Prezzo giusto, foto curate e documenti pronti: '
                'così la casa si vende prima.',
            caption: 'Vuoi vendere casa senza stress? Parti da qui: un prezzo '
                'in linea con il mercato, foto che valorizzano gli spazi e '
                'documenti pronti dal primo giorno. Scrivimi per una '
                'valutazione gratuita.',
          ),
        ),
      );
    }
    return const Success(
      RemoteClarification('Quale attività del Team vuoi preparare?'),
    );
  }
}
