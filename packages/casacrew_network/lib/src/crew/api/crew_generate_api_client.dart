import 'package:supabase_flutter/supabase_flutter.dart';

import '../../config/supabase_constants.dart';
import '../dto/crew_generate_dto.dart';

/// Client della Edge Function `crew-generate`: un testo della squadra scritto
/// dall'AI.
///
/// Usa `functions.invoke` del client Supabase, che mette da solo la chiave
/// pubblica e il token della sessione. Errori: [FunctionException] con lo
/// status (402 budget finito, 404 bozza non trovata o non sincronizzata, 502
/// errore dell'AI).
class CrewGenerateApiClient {
  const CrewGenerateApiClient(this._supabase);

  final SupabaseClient _supabase;

  Future<CrewGenerateResponseDto> generate(
    CrewGenerateRequestDto request,
  ) async {
    print('request: ${request.toJson()}');
    final response = await _supabase.functions.invoke(
      SupabaseEdgeFunctions.crewGenerate,
      body: request.toJson(),
    );
    final toReturn = CrewGenerateResponseDto.fromJson(
      Map<String, dynamic>.from(response.data as Map),
    );
    print('response: ${toReturn.toJson()}');

    return toReturn;
  }
}
