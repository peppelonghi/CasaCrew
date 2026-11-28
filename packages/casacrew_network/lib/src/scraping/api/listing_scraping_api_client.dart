import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../../config/supabase_constants.dart';
import '../dto/import_listing_request_dto.dart';
import '../scraped_listing_dto.dart';

part 'listing_scraping_api_client.g.dart';

/// Retrofit client for backend/Edge Function listing import APIs.
@RestApi()
abstract class ListingScrapingApiClient {
  factory ListingScrapingApiClient(Dio dio, {String? baseUrl}) =
      _ListingScrapingApiClient;

  /// Calls the `import-listing` Edge Function and returns [ScrapedListingDto].
  @POST(SupabaseEdgeFunctions.importListing)
  Future<ScrapedListingDto> importListing(
    @Body() ImportListingRequestDto request,
  );
}
