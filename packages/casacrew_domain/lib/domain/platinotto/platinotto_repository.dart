import 'package:casacrew_common/casacrew_common.dart';

import 'remote_interpretation.dart';
import 'topic_post.dart';

/// Il fallback sul server (funzione Supabase `platinotto`).
///
/// Implementazione: `PlatinottoRepositoryImpl` in casacrew_data.
abstract interface class PlatinottoRepository {
  /// [requestId] rende idempotente il retry: stesso id, stesso esito, nessuna
  /// seconda chiamata all'AI.
  ///
  /// Con [topicPost] l'interprete locale ha già capito che serve un post su un
  /// argomento: il server lo scrive (o chiede l'argomento, se manca).
  ///
  /// Con [revise] il server rifà quel post seguendo [text] («più breve»,
  /// «tono più formale»…).
  Future<Result<RemoteInterpretation>> interpret({
    required String requestId,
    required String text,
    bool topicPost = false,
    TopicPost? revise,
  });
}
