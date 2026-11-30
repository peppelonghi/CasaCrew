import 'package:casacrew_common/casacrew_common.dart';

enum PostKind { newListing, openHouse, sold }

/// Validation errors for [PostSettings].
enum PostValidationError {
  newListingRequiresSale,
  soldRequiresDays,
  soldRequiresSale,
  openHouseMissingDate,
  openHouseInvalidTimeRange,
}

class PostSettings {
  const PostSettings({
    this.kind = PostKind.newListing,
    this.date,
    this.start,
    this.end,
    this.soldInDays,
  });

  final PostKind kind;
  final DateTime? date;
  final String? start; // HH:mm
  final String? end; // HH:mm
  final int? soldInDays;

  /// Returns the validation error if invalid, or `null`.
  PostValidationError? validate(ListingContract contract) {
    if (kind == PostKind.newListing && contract != ListingContract.sale) {
      return PostValidationError.newListingRequiresSale;
    }
    if (kind == PostKind.sold) {
      final days = soldInDays ?? 0;
      if (days < 1 || days > 9999) return PostValidationError.soldRequiresDays;
      if (contract != ListingContract.sale) {
        return PostValidationError.soldRequiresSale;
      }
    }
    if (kind == PostKind.openHouse) {
      if (date == null) return PostValidationError.openHouseMissingDate;
      final s = start, e = end;
      if (s == null || e == null || s.compareTo(e) >= 0) {
        return PostValidationError.openHouseInvalidTimeRange;
      }
    }
    return null;
  }
}
