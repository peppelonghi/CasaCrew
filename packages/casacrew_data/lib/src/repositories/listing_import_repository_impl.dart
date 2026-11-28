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
    } on DioException catch (e) {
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
    } on DioException catch (e) {
      return Failure(GenericError(_extractErrorCode(e)));
    } catch (e) {
      return Failure(GenericError(e.toString()));
    }
  }

  String _extractErrorCode(DioException e) {
    final data = e.response?.data;
    if (data is Map && data[SupabaseApiKeys.code] is String) {
      return data[SupabaseApiKeys.code] as String;
    }
    return e.message ?? e.type.name;
  }
}
