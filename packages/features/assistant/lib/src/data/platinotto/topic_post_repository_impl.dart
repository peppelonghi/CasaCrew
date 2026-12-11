import 'package:casacrew_core/casacrew_core.dart' show casacrewPrint;
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_network/casacrew_network.dart';
import 'package:injectable/injectable.dart';
import 'package:uuid/uuid.dart';

/// [TopicPostRepository] sulla Edge Function `write-topic-post` (Gemini).
///
/// L'argomento torna dal server identico a quello inviato; per sicurezza si
/// usa comunque quello scelto dal consulente. Titolo e testo si tagliano ai
/// limiti della bozza ([TopicPost.toDraft]).
@LazySingleton(as: TopicPostRepository)
class TopicPostRepositoryImpl implements TopicPostRepository {
  TopicPostRepositoryImpl(this._api, {Uuid uuid = const Uuid()}) : _uuid = uuid;

  final TopicPostApiClient _api;
  final Uuid _uuid;

  @override
  Future<Result<TopicPost>> write({
    required DraftTopic topic,
    required String brief,
    required Character tone,
    TopicPost? previous,
    String? change,
  }) async {
    final requestId = _uuid.v4();
    final watch = Stopwatch()..start();
    _log('→ write-topic-post $requestId topic=${topic.name} '
        'tone=${tone.name} brief="${brief.trim()}"'
        '${change != null ? ' modifica="${change.trim()}" su "${previous?.title}"' : ''}');
    try {
      final dto = await _api.generate(
        TopicPostRequestDto(
          requestId: requestId,
          topic: topic.name,
          brief: brief.trim(),
          tone: tone.name,
          previous: previous == null
              ? null
              : TopicPostDto(
                  topic: previous.topic.name,
                  title: previous.title,
                  text: previous.body,
                  caption: previous.caption,
                ),
          change: change?.trim(),
        ),
      );
      if (dto.title.trim().isEmpty || dto.caption.trim().isEmpty) {
        _log('← $requestId risposta vuota in ${watch.elapsedMilliseconds} ms');
        return const Failure(GenericError('empty_output'));
      }
      _log('← $requestId ok in ${watch.elapsedMilliseconds} ms '
          'titolo="${dto.title.trim()}" testo=${dto.text.trim().length} car. '
          'didascalia=${dto.caption.trim().length} car.'
          '${dto.topic != topic.name ? ' (argomento tornato diverso: ${dto.topic})' : ''}');
      return Success(
        TopicPost(
          topic: topic,
          title: dto.title.trim(),
          body: dto.text.trim(),
          caption: dto.caption.trim(),
        ),
      );
    } catch (e) {
      // FunctionException di Supabase: status e dettagli del server
      // (400 input non valido, 401 sessione, 502 Gemini).
      _log('← $requestId errore in ${watch.elapsedMilliseconds} ms: $e');
      return Failure(GenericError('$e'));
    }
  }

  static void _log(String message) =>
      casacrewPrint('[TopicPostRepository] $message');
}
