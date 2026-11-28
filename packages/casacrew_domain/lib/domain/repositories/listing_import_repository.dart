import 'package:casacrew_common/casacrew_common.dart';
import '../models/imported_listing.dart';

/// Domain contract for importing property listing data from external URLs.
abstract interface class ListingImportRepository {
  /// Scrapes property metadata and cover photo URL from [url].
  Future<Result<ImportedListing>> importFromUrl(String url);

  /// Re-fetches only the cover photo URL from [url].
  Future<Result<String?>> fetchCoverImageFromUrl(String url);
}
