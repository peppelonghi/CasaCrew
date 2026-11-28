import 'package:json_annotation/json_annotation.dart';

part 'scraped_listing_dto.g.dart';

/// Raw property listing data extracted by a [ListingScraper].
@JsonSerializable()
class ScrapedListingDto {
  final String sourceUrl;
  final String title;
  final String contract;
  final String city;
  final String area;
  final String sqm;
  final String rooms;
  final String baths;
  final String price;
  final String pricePeriod;
  final String energyClass;
  final String referenceCode;
  final String? coverImageUrl;
  final DateTime scrapedAt;
  final List<String> warnings;

  const ScrapedListingDto({
    required this.sourceUrl,
    this.title = '',
    this.contract = 'Vendita',
    this.city = '',
    this.area = '',
    this.sqm = '',
    this.rooms = '',
    this.baths = '',
    this.price = '',
    this.pricePeriod = 'Non indicato',
    this.energyClass = '',
    this.referenceCode = '',
    this.coverImageUrl,
    required this.scrapedAt,
    this.warnings = const [],
  });

  factory ScrapedListingDto.fromJson(Map<String, dynamic> json) =>
      _$ScrapedListingDtoFromJson(json);

  Map<String, dynamic> toJson() => _$ScrapedListingDtoToJson(this);
}

/// Exception thrown when a listing URL cannot be scraped or parsed.
class ListingScrapingException implements Exception {
  final String message;

  const ListingScrapingException(this.message);

  @override
  String toString() => message;
}
