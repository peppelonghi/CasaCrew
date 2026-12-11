import 'package:casacrew_common/casacrew_common.dart';

import '../models/crew_member.dart';
import '../models/draft.dart';
import '../models/topic_post.dart';

/// Scrive un post su un argomento per Contenuti social. Lo usano Platinotto e
/// «Crea con l'AI» in Contenuti social. Implementazione: `TopicPostRepositoryImpl`
/// nel modulo assistant (Gemini via `write-property-text`).
///
/// L'argomento e il tono li sceglie il consulente: l'argomento torna identico
/// nel [TopicPost].
abstract interface class TopicPostRepository {
  /// [brief]: di cosa parlare. Con [previous] e [change] riscrive quel post
  /// applicando la modifica (Rigenera).
  Future<Result<TopicPost>> write({
    required DraftTopic topic,
    required String brief,
    required Character tone,
    TopicPost? previous,
    String? change,
  });
}
