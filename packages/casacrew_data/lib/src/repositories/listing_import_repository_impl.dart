import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_network/casacrew_network.dart';
import 'package:injectable/injectable.dart';
import '../scraping/listing_import_mapper.dart';

/// Data-layer implementation of [ListingImportRepository] using [ListingScrapingApiClient].
@LazySingleton(as: ListingImportRepository)
class ListingImportRepositoryImpl implements ListingImportRepository {
  final ListingScrapingApiClient _apiClient;

  ListingImportRepositoryImpl(this._apiClient);

  @override
  Future<Result<ImportedListing>> importFromUrl(String url) async {
    try {
      final dto = await _apiClient.importListing(
        ImportListingRequestDto(url: url.trim()),
      );
      return Success(mapScrapedListingDtoToDomain(dto));
    } on FunctionException catch (e) {
      return Failure(GenericError(_extractErrorCode(e)));
    } catch (e) {
      return Failure(GenericError(e.toString()));
    }
  }

  @override
  Future<Result<String?>> fetchCoverImageFromUrl(String url) async {
    try {
      final dto = await _apiClient.importListing(
        ImportListingRequestDto(url: url.trim()),
      );
      return Success(dto.coverImageUrl);
    } on FunctionException catch (e) {
      return Failure(GenericError(_extractErrorCode(e)));
    } catch (e) {
      return Failure(GenericError(e.toString()));
    }
  }

  /// Il `code` che la Edge Function mette nel corpo dell'errore, altrimenti
  /// lo status HTTP.
  String _extractErrorCode(FunctionException e) {
    final details = e.details;
    if (details is Map && details[SupabaseApiKeys.code] is String) {
      return details[SupabaseApiKeys.code] as String;
    }
    return e.reasonPhrase ?? 'http_${e.status}';
  }
}
