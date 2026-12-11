import 'package:supabase_flutter/supabase_flutter.dart';

import '../../config/supabase_constants.dart';
import '../dto/topic_post_dto.dart';

/// Client della Edge Function `write-topic-post`: un post su un argomento
/// (titolo, testo breve, didascalia) scritto dall'AI.
///
/// Usa `functions.invoke` del client Supabase, che mette da solo la chiave
/// pubblica e il token della sessione. Errori: [FunctionException] con lo
/// status (400 input, 401 non autenticato, 502 errore dell'AI).
class TopicPostApiClient {
  const TopicPostApiClient(this._supabase);

  final SupabaseClient _supabase;

  Future<TopicPostDto> generate(TopicPostRequestDto request) async {
    final response = await _supabase.functions.invoke(
      SupabaseEdgeFunctions.writeTopicPost,
      body: request.toJson(),
    );
    return TopicPostDto.fromJson(
      Map<String, dynamic>.from(response.data as Map),
    );
  }
}
