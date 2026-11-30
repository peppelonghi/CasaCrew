import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_graphics/casacrew_graphics.dart';

enum StudioSection { property, template, signature }

/// Maximum character lengths for Studio form fields.
abstract final class StudioFieldLimits {
  static const int area = 110;
  static const int sqm = 10;
  static const int rooms = 3;
  static const int baths = 3;
  static const int price = 16;
  static const int energyClass = 20;
  static const int referenceCode = 50;
  static const int brandName = 55;
  static const int brandRole = 55;
  static const int brandContact = 80;
  static const int soldInDays = 4;
}

const Draft _defaultStudioDraft = Draft(
  id: '',
  caption: '',
  format: DraftFormat.vertical,
  title: 'Villa indipendente',
  contract: ListingContract.sale,
  city: 'Aci Castello',
  area: 'Scogliera',
  sqm: '180',
  rooms: '5',
  baths: '3',
  price: '420000',
  pricePeriod: PricePeriod.none,
  energyClass: 'A1',
  referenceCode: 'CC-CARLA',
  coverImageUrl: demoPropertyPhoto,
  templateId: '',
  cropX: 50,
  cropY: 50,
  showPrice: true,
  showFacts: true,
  postKind: 'newListing',
  openHouseStart: '10:00',
  openHouseEnd: '13:00',
  soldInDays: '',
  brandName: 'Marco Rossi',
  brandRole: 'Agente immobiliare',
  brandContact: '',
  portraitScale: 100,
  portraitX: 0,
  portraitY: 0,
  logoOnDark: false,
);

class StudioData {
  final Draft draft;
  final String listingUrl;
  final bool syncWithTeam;
  final StudioSection selectedSection;
  final DateTime? importedAt;
  final List<String> importWarnings;
  final int importRequestId;
  final List<GraphicTemplate> templates;
  final bool templatesFailed;
  final GraphicExportFormat exportFormat;
  final bool isExporting;
  final bool isSavingDraft;

  const StudioData({
    this.draft = _defaultStudioDraft,
    this.listingUrl = '',
    this.syncWithTeam = false,
    this.selectedSection = StudioSection.property,
    this.importedAt,
    this.importWarnings = const [],
    this.importRequestId = 0,
    this.templates = const [],
    this.templatesFailed = false,
    this.exportFormat = GraphicExportFormat.png,
    this.isExporting = false,
    this.isSavingDraft = false,
  });

  factory StudioData.fromDraft(
    Draft draft, {
    List<GraphicTemplate> templates = const [],
    bool templatesFailed = false,
  }) {
    final resolvedTemplateId = (draft.templateId ?? '').isNotEmpty
        ? draft.templateId!
        : (templates.isNotEmpty ? templates.first.id : '');
    return StudioData(
      draft: draft.copyWith(templateId: resolvedTemplateId),
      templates: templates,
      templatesFailed: templatesFailed,
    );
  }

  bool get isEditingExistingDraft => draft.id.isNotEmpty;

  String get title => draft.title ?? '';
  ListingContract get contract => draft.contract ?? ListingContract.sale;
  String get city => draft.city ?? '';
  String get area => draft.area ?? '';
  String get sqm => draft.sqm ?? '';
  String get rooms => draft.rooms ?? '';
  String get baths => draft.baths ?? '';
  String get price => draft.price ?? '';
  PricePeriod get pricePeriod => draft.pricePeriod ?? PricePeriod.none;
  String get energyClass => draft.energyClass ?? '';
  String get referenceCode => draft.referenceCode ?? '';
  String? get coverImageUrl => draft.coverImageUrl;
  String? get importedSourceUrl => draft.importedSourceUrl;
  String get templateId => draft.templateId ?? '';
  PostKind get postKind =>
      PostKind.values.asNameMap()[draft.postKind] ?? PostKind.newListing;
  DateTime? get openHouseDate => draft.openHouseDate;
  String get openHouseStart => draft.openHouseStart ?? '10:00';
  String get openHouseEnd => draft.openHouseEnd ?? '13:00';
  String get soldInDays => draft.soldInDays ?? '';
  GraphicFormat get graphicFormat => switch (draft.format) {
    DraftFormat.square => GraphicFormat.square,
    DraftFormat.vertical => GraphicFormat.vertical,
    DraftFormat.story => GraphicFormat.story,
  };
  double get cropX => draft.cropX ?? 50;
  double get cropY => draft.cropY ?? 50;
  bool get showPrice => draft.showPrice ?? true;
  bool get showFacts => draft.showFacts ?? true;
  String get brandName => draft.brandName ?? '';
  String get brandRole => draft.brandRole ?? '';
  String get brandContact => draft.brandContact ?? '';
  String? get portraitUrl => draft.portraitUrl;
  double get portraitScale => draft.portraitScale ?? 100;
  double get portraitX => draft.portraitX ?? 0;
  double get portraitY => draft.portraitY ?? 0;
  String? get logoUrl => draft.logoUrl;
  bool get logoOnDark => draft.logoOnDark ?? false;

  bool get canImport => listingUrl.trim().isNotEmpty;
  bool get canOpenListing =>
      importedSourceUrl != null && importedSourceUrl!.trim().isNotEmpty;
  bool get canDownload => title.trim().isNotEmpty && city.trim().isNotEmpty;
  bool get isDemoData => coverImageUrl == demoPropertyPhoto;

  static final RegExp _positiveDecimalRegex = RegExp(r'^\d+([.,]\d+)?$');
  static final RegExp _positiveIntRegex = RegExp(r'^\d+$');

  bool get isSqmValid => _isValidPositiveDecimal(sqm);
  bool get isPriceValid => _isValidPositiveDecimal(price);
  bool get isRoomsValid => _isValidPositiveInt(rooms);
  bool get isBathsValid => _isValidPositiveInt(baths);
  bool get hasInvalidNumbers =>
      !isSqmValid || !isPriceValid || !isRoomsValid || !isBathsValid;

  static bool _isValidPositiveDecimal(String raw) {
    final v = raw.trim();
    if (v.isEmpty) return true;
    if (!_positiveDecimalRegex.hasMatch(v)) return false;
    return (double.tryParse(v.replaceAll(',', '.')) ?? 0) > 0;
  }

  static bool _isValidPositiveInt(String raw) {
    final v = raw.trim();
    if (v.isEmpty) return true;
    if (!_positiveIntRegex.hasMatch(v)) return false;
    return (int.tryParse(v) ?? 0) > 0;
  }

  PostSettings get postSettings => PostSettings(
    kind: postKind,
    date: openHouseDate,
    start: openHouseStart,
    end: openHouseEnd,
    soldInDays: int.tryParse(soldInDays.trim()),
  );

  PostValidationError? get postValidationError =>
      postSettings.validate(contract);

  StudioData copyWith({
    Draft? draft,
    bool resetDraftId = false,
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
    bool clearImported = false,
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
    GraphicExportFormat? exportFormat,
    bool? isExporting,
    bool? isSavingDraft,
  }) {
    final baseDraft = draft ?? this.draft;
    final nextFormat = graphicFormat == null
        ? baseDraft.format
        : switch (graphicFormat) {
            GraphicFormat.square => DraftFormat.square,
            GraphicFormat.vertical => DraftFormat.vertical,
            GraphicFormat.story => DraftFormat.story,
          };
    return StudioData(
      draft: Draft(
        id: resetDraftId ? '' : baseDraft.id,
        caption: baseDraft.caption,
        format: nextFormat,
        channels: baseDraft.channels,
        placement: baseDraft.placement,
        image: baseDraft.image,
        title: title ?? baseDraft.title,
        contract: contract ?? baseDraft.contract,
        city: city ?? baseDraft.city,
        area: area ?? baseDraft.area,
        sqm: sqm ?? baseDraft.sqm,
        rooms: rooms ?? baseDraft.rooms,
        baths: baths ?? baseDraft.baths,
        price: price ?? baseDraft.price,
        pricePeriod: pricePeriod ?? baseDraft.pricePeriod,
        energyClass: energyClass ?? baseDraft.energyClass,
        referenceCode: referenceCode ?? baseDraft.referenceCode,
        coverImageUrl: coverImageUrl ?? baseDraft.coverImageUrl,
        importedSourceUrl: clearImported
            ? null
            : (importedSourceUrl ?? baseDraft.importedSourceUrl),
        templateId: templateId ?? baseDraft.templateId,
        cropX: cropX ?? baseDraft.cropX,
        cropY: cropY ?? baseDraft.cropY,
        showPrice: showPrice ?? baseDraft.showPrice,
        showFacts: showFacts ?? baseDraft.showFacts,
        postKind: postKind?.name ?? baseDraft.postKind,
        openHouseDate: openHouseDate ?? baseDraft.openHouseDate,
        openHouseStart: openHouseStart ?? baseDraft.openHouseStart,
        openHouseEnd: openHouseEnd ?? baseDraft.openHouseEnd,
        soldInDays: soldInDays ?? baseDraft.soldInDays,
        brandName: brandName ?? baseDraft.brandName,
        brandRole: brandRole ?? baseDraft.brandRole,
        brandContact: brandContact ?? baseDraft.brandContact,
        portraitUrl: clearPortrait
            ? null
            : (portraitUrl ?? baseDraft.portraitUrl),
        portraitScale: portraitScale ?? baseDraft.portraitScale,
        portraitX: portraitX ?? baseDraft.portraitX,
        portraitY: portraitY ?? baseDraft.portraitY,
        logoUrl: clearLogo ? null : (logoUrl ?? baseDraft.logoUrl),
        logoOnDark: logoOnDark ?? baseDraft.logoOnDark,
        editedAt: baseDraft.editedAt,
        syncState: baseDraft.syncState,
        syncIssueReason: baseDraft.syncIssueReason,
      ),
      listingUrl: listingUrl ?? this.listingUrl,
      syncWithTeam: syncWithTeam ?? this.syncWithTeam,
      selectedSection: selectedSection ?? this.selectedSection,
      importedAt: clearImported ? null : (importedAt ?? this.importedAt),
      importWarnings: clearImported
          ? const []
          : (importWarnings ?? this.importWarnings),
      importRequestId: importRequestId ?? this.importRequestId,
      templates: templates ?? this.templates,
      templatesFailed: templatesFailed ?? this.templatesFailed,
      exportFormat: exportFormat ?? this.exportFormat,
      isExporting: isExporting ?? this.isExporting,
      isSavingDraft: isSavingDraft ?? this.isSavingDraft,
    );
  }
}

extension StudioDataDemoExtension on StudioData {
  StudioData copyWithDemoData() {
    const demo = StudioData();
    return copyWith(
      resetDraftId: true,
      listingUrl: '',
      clearImported: true,
      selectedSection: StudioSection.property,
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
