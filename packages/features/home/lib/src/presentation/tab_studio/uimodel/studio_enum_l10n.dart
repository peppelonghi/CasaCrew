import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_graphics/casacrew_graphics.dart';
import '../../../../l10n/home_localizations.dart';
import 'studio_image_kind.dart';
import 'studio_state.dart';

extension PostValidationErrorL10n on PostValidationError {
  String label(HomeLocalizations l10n) => switch (this) {
    PostValidationError.newListingRequiresSale =>
      l10n.studioErrPostNewRequiresSale,
    PostValidationError.soldRequiresDays => l10n.studioErrPostSoldRequiresDays,
    PostValidationError.soldRequiresSale => l10n.studioErrPostSoldRequiresSale,
    PostValidationError.openHouseMissingDate =>
      l10n.studioErrPostOpenHouseMissingDate,
    PostValidationError.openHouseInvalidTimeRange =>
      l10n.studioErrPostOpenHouseInvalidTimeRange,
  };
}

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
  String label(HomeLocalizations l10n) => switch (this) {
    PostKind.newListing => l10n.studioPostKindNew,
    PostKind.openHouse => l10n.studioPostKindOpenHouse,
    PostKind.sold => l10n.studioPostKindSold,
  };
}

extension GraphicFormatL10n on GraphicFormat {
  String localizedLabel(HomeLocalizations l10n) => switch (this) {
    GraphicFormat.vertical => l10n.studioFormatVertical,
    GraphicFormat.square => l10n.studioFormatSquare,
    GraphicFormat.story => l10n.studioFormatStory,
  };
}

extension SocialPublishTypeL10n on SocialPublishType {
  String label(HomeLocalizations l10n) => switch (this) {
    SocialPublishType.feed => l10n.studioSocialPublishFeed,
    SocialPublishType.story => l10n.studioSocialPublishStory,
  };
}

extension PostSettingsL10n on PostSettings {
  String heading(HomeLocalizations l10n) => switch (kind) {
    PostKind.newListing => l10n.studioGraphicHeadingNew,
    PostKind.openHouse => l10n.studioGraphicHeadingOpenHouse,
    PostKind.sold => soldInDays != null
        ? l10n.studioGraphicHeadingSoldDays(soldInDays!)
        : l10n.studioGraphicHeadingSoldPlaceholder,
  };

  String openHouseDetail(HomeLocalizations l10n) {
    if (kind != PostKind.openHouse) return '';
    final d = date;
    final day = d == null
        ? l10n.studioGraphicDatePending
        : '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${d.year}';
    return '$day · ${start ?? '--:--'} – ${end ?? '--:--'}';
  }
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

  GraphicCopy toGraphicCopy(HomeLocalizations l10n, PostSettings post) =>
      GraphicCopy(
        heading: post.heading(l10n),
        openHouseDetail: post.openHouseDetail(l10n),
        formattedPrice: formattedPrice(l10n),
        facts: facts(l10n),
      );
}

extension StudioDataL10n on StudioData {
  String socialCaption(HomeLocalizations l10n) {
    final post = postSettings;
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
    final formattedPrice = post.kind == PostKind.sold
        ? ''
        : listing.formattedPrice(l10n);
    final formattedFacts = listing.facts(l10n, shortSqm: true).join(' · ');
    final signature = [
      if (brandName.trim().isNotEmpty) brandName.trim(),
      if (brandContact.trim().isNotEmpty) brandContact.trim(),
    ].join(' · ');

    return [
      post.heading(l10n),
      if (openHouseDetail.isNotEmpty) openHouseDetail,
      if (location.isNotEmpty) location,
      if (formattedPrice.isNotEmpty) formattedPrice,
      if (formattedFacts.isNotEmpty) formattedFacts,
      if (signature.isNotEmpty) signature,
    ].join('\n');
  }
}

extension StudioImageValidationErrorL10n on StudioImageValidationError {
  String label(HomeLocalizations l10n, {required StudioImageKind kind}) =>
      switch (this) {
        StudioImageValidationError.unsupportedFormat =>
          l10n.studioErrImageUnsupportedFormat,
        StudioImageValidationError.fileTooLarge =>
          l10n.studioErrImageTooLarge(kind.maxMb),
      };
}
