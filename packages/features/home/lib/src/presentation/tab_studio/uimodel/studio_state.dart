enum StudioSection { property, template, signature }

class StudioData {
  final String listingUrl;
  final bool syncWithTeam;
  final StudioSection selectedSection;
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
  final DateTime? importedAt;
  final List<String> importWarnings;
  final int importRequestId;

  const StudioData({
    this.listingUrl = '',
    this.syncWithTeam = false,
    this.selectedSection = StudioSection.property,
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
    this.importedAt,
    this.importWarnings = const [],
    this.importRequestId = 0,
  });

  bool get canImport => listingUrl.trim().isNotEmpty;
  bool get canDownload => title.trim().isNotEmpty && city.trim().isNotEmpty;

  StudioData copyWith({
    String? listingUrl,
    bool? syncWithTeam,
    StudioSection? selectedSection,
    String? title,
    String? contract,
    String? city,
    String? area,
    String? sqm,
    String? rooms,
    String? baths,
    String? price,
    String? pricePeriod,
    String? energyClass,
    String? referenceCode,
    String? coverImageUrl,
    DateTime? importedAt,
    List<String>? importWarnings,
    int? importRequestId,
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
    importedAt: importedAt ?? this.importedAt,
    importWarnings: importWarnings ?? this.importWarnings,
    importRequestId: importRequestId ?? this.importRequestId,
  );
}
