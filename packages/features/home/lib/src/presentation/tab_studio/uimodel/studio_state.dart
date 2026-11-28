import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_graphics/casacrew_graphics.dart';

enum StudioSection { property, template, signature }

class StudioData {
  final String listingUrl;
  final bool syncWithTeam;
  final StudioSection selectedSection;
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
  final String? importedSourceUrl;
  final DateTime? importedAt;
  final List<String> importWarnings;
  final int importRequestId;
  final String templateId;
  final List<GraphicTemplate> templates;
  final bool templatesFailed;
  final PostKind postKind;
  final DateTime? openHouseDate;
  final String openHouseStart;
  final String openHouseEnd;
  final String soldInDays;
  final GraphicFormat graphicFormat;
  final double cropX;
  final double cropY;
  final bool showPrice;
  final bool showFacts;
  final String brandName;
  final String brandRole;
  final String brandContact;
  final String? portraitUrl;
  final double portraitScale;
  final double portraitX;
  final double portraitY;
  final String? logoUrl;
  final bool logoOnDark;

  const StudioData({
    this.listingUrl = '',
    this.syncWithTeam = false,
    this.selectedSection = StudioSection.property,
    this.title = 'Villa indipendente',
    this.contract = ListingContract.vendita,
    this.city = 'Aci Castello',
    this.area = 'Scogliera',
    this.sqm = '180',
    this.rooms = '5',
    this.baths = '3',
    this.price = '420000',
    this.pricePeriod = PricePeriod.nessuno,
    this.energyClass = 'A1',
    this.referenceCode = 'CC-CARLA',
    this.coverImageUrl = demoPropertyPhoto,
    this.importedSourceUrl,
    this.importedAt,
    this.importWarnings = const [],
    this.importRequestId = 0,
    this.templateId = '',
    this.templates = const [],
    this.templatesFailed = false,
    this.postKind = PostKind.nuovo,
    this.openHouseDate,
    this.openHouseStart = '10:00',
    this.openHouseEnd = '13:00',
    this.soldInDays = '',
    this.graphicFormat = GraphicFormat.verticale,
    this.cropX = 50,
    this.cropY = 50,
    this.showPrice = true,
    this.showFacts = true,
    this.brandName = 'Marco Rossi',
    this.brandRole = 'Agente immobiliare',
    this.brandContact = '',
    this.portraitUrl,
    this.portraitScale = 100,
    this.portraitX = 0,
    this.portraitY = 0,
    this.logoUrl,
    this.logoOnDark = false,
  });

  bool get canImport => listingUrl.trim().isNotEmpty;
  bool get canOpenListing =>
      importedSourceUrl != null && importedSourceUrl!.trim().isNotEmpty;
  bool get canDownload => title.trim().isNotEmpty && city.trim().isNotEmpty;

  StudioData copyWith({
    String? listingUrl,
    bool? syncWithTeam,
    StudioSection? selectedSection,
    String? title,
    ListingContract? contract,
    String? city,
    String? area,
    String? sqm,
    String? rooms,
    String? baths,
    String? price,
    PricePeriod? pricePeriod,
    String? energyClass,
    String? referenceCode,
    String? coverImageUrl,
    String? importedSourceUrl,
    DateTime? importedAt,
    List<String>? importWarnings,
    int? importRequestId,
    String? templateId,
    List<GraphicTemplate>? templates,
    bool? templatesFailed,
    PostKind? postKind,
    DateTime? openHouseDate,
    String? openHouseStart,
    String? openHouseEnd,
    String? soldInDays,
    GraphicFormat? graphicFormat,
    double? cropX,
    double? cropY,
    bool? showPrice,
    bool? showFacts,
    String? brandName,
    String? brandRole,
    String? brandContact,
    String? portraitUrl,
    bool clearPortrait = false,
    double? portraitScale,
    double? portraitX,
    double? portraitY,
    String? logoUrl,
    bool clearLogo = false,
    bool? logoOnDark,
  }) => StudioData(
    listingUrl: listingUrl ?? this.listingUrl,
    syncWithTeam: syncWithTeam ?? this.syncWithTeam,
    selectedSection: selectedSection ?? this.selectedSection,
    title: title ?? this.title,
    contract: contract ?? this.contract,
    city: city ?? this.city,
    area: area ?? this.area,
    sqm: sqm ?? this.sqm,
    rooms: rooms ?? this.rooms,
    baths: baths ?? this.baths,
    price: price ?? this.price,
    pricePeriod: pricePeriod ?? this.pricePeriod,
    energyClass: energyClass ?? this.energyClass,
    referenceCode: referenceCode ?? this.referenceCode,
    coverImageUrl: coverImageUrl ?? this.coverImageUrl,
    importedSourceUrl: importedSourceUrl ?? this.importedSourceUrl,
    importedAt: importedAt ?? this.importedAt,
    importWarnings: importWarnings ?? this.importWarnings,
    importRequestId: importRequestId ?? this.importRequestId,
    templateId: templateId ?? this.templateId,
    templates: templates ?? this.templates,
    templatesFailed: templatesFailed ?? this.templatesFailed,
    postKind: postKind ?? this.postKind,
    openHouseDate: openHouseDate ?? this.openHouseDate,
    openHouseStart: openHouseStart ?? this.openHouseStart,
    openHouseEnd: openHouseEnd ?? this.openHouseEnd,
    soldInDays: soldInDays ?? this.soldInDays,
    graphicFormat: graphicFormat ?? this.graphicFormat,
    cropX: cropX ?? this.cropX,
    cropY: cropY ?? this.cropY,
    showPrice: showPrice ?? this.showPrice,
    showFacts: showFacts ?? this.showFacts,
    brandName: brandName ?? this.brandName,
    brandRole: brandRole ?? this.brandRole,
    brandContact: brandContact ?? this.brandContact,
    portraitUrl: clearPortrait ? null : (portraitUrl ?? this.portraitUrl),
    portraitScale: portraitScale ?? this.portraitScale,
    portraitX: portraitX ?? this.portraitX,
    portraitY: portraitY ?? this.portraitY,
    logoUrl: clearLogo ? null : (logoUrl ?? this.logoUrl),
    logoOnDark: logoOnDark ?? this.logoOnDark,
  );
}

extension StudioDataDemoExtension on StudioData {
  StudioData copyWithDemoData() {
    const demo = StudioData();
    return copyWith(
      title: demo.title,
      contract: demo.contract,
      city: demo.city,
      area: demo.area,
      sqm: demo.sqm,
      rooms: demo.rooms,
      baths: demo.baths,
      price: demo.price,
      pricePeriod: demo.pricePeriod,
      energyClass: demo.energyClass,
      referenceCode: demo.referenceCode,
      coverImageUrl: demo.coverImageUrl,
    );
  }

  StudioData copyWithDemoSignature() {
    const demo = StudioData();
    return copyWith(
      brandName: demo.brandName,
      brandRole: demo.brandRole,
      brandContact: demo.brandContact,
      clearPortrait: true,
      portraitScale: demo.portraitScale,
      portraitX: demo.portraitX,
      portraitY: demo.portraitY,
      clearLogo: true,
      logoOnDark: demo.logoOnDark,
    );
  }
}
