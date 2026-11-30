import 'package:casacrew_common/casacrew_common.dart';

/// Domain model representing property data imported from an external listing URL.
class ImportedListing {
  final String sourceUrl;
  final String title;
  final ListingContract contract;
  final String city;
  final String area;
  final String sqm;
  final String rooms;
  final String baths;
  final String price;
  final PricePeriod pricePeriod;
  final String energyClass;
  final String referenceCode;
  final String? coverImageUrl;
  final DateTime importedAt;
  final List<String> warnings;

  const ImportedListing({
    required this.sourceUrl,
    this.title = '',
    this.contract = ListingContract.sale,
    this.city = '',
    this.area = '',
    this.sqm = '',
    this.rooms = '',
    this.baths = '',
    this.price = '',
    this.pricePeriod = PricePeriod.none,
    this.energyClass = '',
    this.referenceCode = '',
    this.coverImageUrl,
    required this.importedAt,
    this.warnings = const [],
  });
}
