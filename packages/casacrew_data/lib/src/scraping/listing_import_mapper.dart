import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_network/casacrew_network.dart';

/// Maps a remote [ScrapedListingDto] to a domain [ImportedListing].
ImportedListing mapScrapedListingDtoToDomain(ScrapedListingDto dto) {
  return ImportedListing(
    sourceUrl: dto.sourceUrl,
    title: dto.title,
    contract: dto.contract,
    city: dto.city,
    area: dto.area,
    sqm: dto.sqm,
    rooms: dto.rooms,
    baths: dto.baths,
    price: dto.price,
    pricePeriod: dto.pricePeriod,
    energyClass: dto.energyClass,
    referenceCode: dto.referenceCode,
    coverImageUrl: dto.coverImageUrl,
    importedAt: dto.scrapedAt,
    warnings: dto.warnings,
  );
}
