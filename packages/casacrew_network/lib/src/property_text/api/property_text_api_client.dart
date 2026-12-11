import 'package:supabase_flutter/supabase_flutter.dart';

import '../../config/supabase_constants.dart';
import '../dto/property_text_dto.dart';

/// Client della Edge Function `write-property-text`: un testo su un immobile
/// (Team, didascalia della grafica) scritto dall'AI dalla bozza.
///
/// Usa `functions.invoke` del client Supabase, che mette da solo la chiave
/// pubblica e il token della sessione. Errori: [FunctionException] con lo
/// status (404 bozza non trovata o non sincronizzata, 502
/// errore dell'AI).
class PropertyTextApiClient {
  const PropertyTextApiClient(this._supabase);

  final SupabaseClient _supabase;

  Future<PropertyTextResponseDto> generate(
    PropertyTextRequestDto request,
  ) async {
    print('request: ${request.toJson()}');
    final response = await _supabase.functions.invoke(
      SupabaseEdgeFunctions.writePropertyText,
      body: request.toJson(),
    );
    final toReturn = PropertyTextResponseDto.fromJson(
      Map<String, dynamic>.from(response.data as Map),
    );
    print('response: ${toReturn.toJson()}');

    return toReturn;
  }
}
