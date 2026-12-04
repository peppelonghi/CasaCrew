import 'package:supabase_flutter/supabase_flutter.dart';

import '../../config/supabase_constants.dart';
import '../dto/import_listing_request_dto.dart';
import '../scraped_listing_dto.dart';

/// Client della Edge Function `import-listing`: importa un annuncio da link.
///
/// Usa `functions.invoke` del client Supabase, che mette da solo la chiave
/// pubblica e il token della sessione. Errori: [FunctionException] con lo
/// status e il corpo della risposta (`details`, con il `code` dell'errore).
class ListingScrapingApiClient {
  const ListingScrapingApiClient(this._supabase);

  final SupabaseClient _supabase;

  Future<ScrapedListingDto> importListing(ImportListingRequestDto request) async {
    final response = await _supabase.functions.invoke(
      SupabaseEdgeFunctions.importListing,
      body: request.toJson(),
    );
    return ScrapedListingDto.fromJson(Map<String, dynamic>.from(response.data as Map));
  }
}
