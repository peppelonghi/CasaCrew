import 'package:casacrew_graphics/casacrew_graphics.dart';
import '../../../../l10n/home_localizations.dart';
import 'studio_state.dart';

// I testi comuni ai due tab stanno in studio_shared.
export '../../studio_shared/graphic_l10n.dart';

extension PricePeriodL10n on PricePeriod {
  String label(HomeLocalizations l10n) => switch (this) {
    PricePeriod.none => l10n.studioPricePeriodNone,
    PricePeriod.month => l10n.studioPricePeriodMonth,
    PricePeriod.week => l10n.studioPricePeriodWeek,
    PricePeriod.day => l10n.studioPricePeriodDay,
  };

  String suffix(HomeLocalizations l10n) => switch (this) {
    PricePeriod.none => '',
    PricePeriod.month => l10n.studioPriceSuffixMonth,
    PricePeriod.week => l10n.studioPriceSuffixWeek,
    PricePeriod.day => l10n.studioPriceSuffixDay,
  };
}

extension ListingContractL10n on ListingContract {
  String label(HomeLocalizations l10n) => switch (this) {
    ListingContract.sale => l10n.studioContractSale,
    ListingContract.rent => l10n.studioContractRent,
  };
}

extension PostKindL10n on PostKind {
  String label(
    HomeLocalizations l10n, {
    ListingContract contract = ListingContract.sale,
  }) => switch (this) {
    PostKind.newListing => contract == ListingContract.rent
        ? l10n.studioPostKindRentNew
        : l10n.studioPostKindNew,
    PostKind.openHouse => l10n.studioPostKindOpenHouse,
    PostKind.sold => contract == ListingContract.rent
        ? l10n.studioPostKindRented
        : l10n.studioPostKindSold,
  };
}

extension PropertyPostL10n on PropertyPost {
  String heading(
    HomeLocalizations l10n, {
    ListingContract contract = ListingContract.sale,
  }) => switch (this) {
    NewListingPost() => contract == ListingContract.rent
        ? l10n.studioGraphicHeadingRentNew
        : l10n.studioGraphicHeadingNew,
    OpenHousePost() => l10n.studioGraphicHeadingOpenHouse,
    SoldPost(:final inDays) => switch (int.tryParse(inDays.trim())) {
      final days? when days > 0 => contract == ListingContract.rent
          ? l10n.studioGraphicHeadingRentedDays(days)
          : l10n.studioGraphicHeadingSoldDays(days),
      _ => contract == ListingContract.rent
          ? l10n.studioGraphicHeadingRentedPlaceholder
          : l10n.studioGraphicHeadingSoldPlaceholder,
    },
  };

  String openHouseDetail(HomeLocalizations l10n) => switch (this) {
    OpenHousePost(:final date, :final start, :final end) => () {
      final day = date == null
          ? l10n.studioGraphicDatePending
          : '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}';
      return '$day · $start – $end';
    }(),
    _ => '',
  };
}

extension ListingDataL10n on ListingData {
  String formattedPrice(HomeLocalizations l10n) {
    final formatted = formatPriceNumber(price);
    if (formatted.isEmpty) return '';
    final unit = pricePeriod.suffix(l10n);
    return '€ $formatted${unit.isEmpty ? '' : ' $unit'}';
  }

  List<String> facts(HomeLocalizations l10n, {bool shortSqm = false}) => [
    if (sqm != null)
      '${formatDecimalNumber(sqm!)} ${shortSqm ? l10n.studioFactSqmUnitShort : l10n.studioFactSqmUnit}',
    if (rooms != null) l10n.studioFactRooms(rooms!),
    if (bathrooms != null)
      bathrooms == 1
          ? l10n.studioFactBathsSingular
          : l10n.studioFactBathsPlural(bathrooms!),
  ];

  GraphicCopy toGraphicCopy(
    HomeLocalizations l10n,
    PropertyPost post, {
    ListingContract contract = ListingContract.sale,
  }) => GraphicCopy(
    heading: post.heading(l10n, contract: contract),
        openHouseDetail: post.openHouseDetail(l10n),
        formattedPrice: formattedPrice(l10n),
        facts: facts(l10n),
      );
}

extension StudioDataL10n on StudioData {
  String socialCaption(HomeLocalizations l10n) {
    final signature = [
      if (brandName.trim().isNotEmpty) brandName.trim(),
      if (brandContact.trim().isNotEmpty) brandContact.trim(),
    ].join(' · ');

    final post = propertyPost;
    final openHouseDetail = post.openHouseDetail(l10n);
    final location = [
      if (title.trim().isNotEmpty) title.trim(),
      if (city.trim().isNotEmpty) city.trim(),
    ].join(' · ');
    final listing = ListingData(
      price: double.tryParse(price.replaceAll(',', '.')),
      pricePeriod: pricePeriod,
      sqm: double.tryParse(sqm.replaceAll(',', '.')),
      rooms: int.tryParse(rooms),
      bathrooms: int.tryParse(baths),
    );
    final formattedPrice = post is SoldPost ? '' : listing.formattedPrice(l10n);
    final formattedFacts = listing.facts(l10n, shortSqm: true).join(' · ');

    return [
      post.heading(l10n, contract: contract),
      if (openHouseDetail.isNotEmpty) openHouseDetail,
      if (location.isNotEmpty) location,
      if (formattedPrice.isNotEmpty) formattedPrice,
      if (formattedFacts.isNotEmpty) formattedFacts,
      if (signature.isNotEmpty) signature,
    ].join('\n');
  }
}

