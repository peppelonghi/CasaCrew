import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_graphics/casacrew_graphics.dart';

import '../../studio_shared/graphic_draft_saver.dart';
import '../../studio_shared/signature_edit.dart';

enum StudioSection { template, signature }

/// UI chip options for [PropertyPost].
enum PostKind { newListing, openHouse, sold }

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

/// Dati di prova di Studio Grafiche: "Prova con Carla" della vecchia app
/// (`useSample` in `marketing-studio.tsx`).
const PropertySubject demoPropertySubject = PropertySubject(
  title: 'Una terrazza sul mare',
  contract: ListingContract.sale,
  city: 'Aci Castello',
  area: 'Catania',
  sqm: '125',
  rooms: '4',
  price: '285000',
  pricePeriod: PricePeriod.none,
  coverImageUrl: demoPropertyPhoto,
);

const Draft _defaultStudioDraft = Draft(
  id: '',
  caption: '',
  format: DraftFormat.vertical,
  subject: demoPropertySubject,
  layout: DraftLayout(
    templateId: '',
    cropX: 50,
    cropY: 50,
  ),
  signature: DraftSignature(),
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
  final bool hasSavedSignature;
  final bool hasProfilePortrait;
  final bool hasProfileLogo;

  const StudioData({
    this.draft = _defaultStudioDraft,
    this.listingUrl = '',
    this.syncWithTeam = false,
    this.selectedSection = StudioSection.template,
    this.importedAt,
    this.importWarnings = const [],
    this.importRequestId = 0,
    this.templates = const [],
    this.templatesFailed = false,
    this.exportFormat = GraphicExportFormat.png,
    this.isExporting = false,
    this.isSavingDraft = false,
    this.hasSavedSignature = false,
    this.hasProfilePortrait = false,
    this.hasProfileLogo = false,
  });

  factory StudioData.fromDraft(
    Draft draft, {
    List<GraphicTemplate> templates = const [],
    bool templatesFailed = false,
    bool hasSavedSignature = false,
    bool hasProfilePortrait = false,
    bool hasProfileLogo = false,
  }) {
    final templateId = draft.layout.templateId ?? '';
    final resolvedTemplateId = templateId.isNotEmpty
        ? templateId
        : (templates.isNotEmpty ? templates.first.id : '');
    return StudioData(
      draft: draft.copyWith(
        layout: draft.layout.copyWith(templateId: resolvedTemplateId),
      ),
      templates: templates,
      templatesFailed: templatesFailed,
      hasSavedSignature: hasSavedSignature,
      hasProfilePortrait: hasProfilePortrait,
      hasProfileLogo: hasProfileLogo,
    );
  }

  bool get isEditingExistingDraft => draft.id.isNotEmpty;
  /// Il soggetto immobile. Per una bozza argomento i campi dell'immobile
  /// valgono come vuoti.
  PropertySubject get property => switch (draft.subject) {
    final PropertySubject p => p,
    TopicSubject() => const PropertySubject(),
  };

  PropertyPost get _post => property.post;
  DraftLayout get _layout => draft.layout;
  DraftSignature get _signature => draft.signature;

  String get title => draft.title;
  ListingContract get contract => property.contract ?? ListingContract.sale;
  String get city => property.city ?? '';
  String get area => property.area ?? '';
  String get sqm => property.sqm ?? '';
  String get rooms => property.rooms ?? '';
  String get baths => property.baths ?? '';
  String get price => property.price ?? '';
  PricePeriod get pricePeriod => property.pricePeriod ?? PricePeriod.none;
  String get energyClass => property.energyClass ?? '';
  String get referenceCode => property.referenceCode ?? '';
  String? get coverImageUrl => property.coverImageUrl;
  String? get importedSourceUrl => property.importedSourceUrl;
  String get templateId => _layout.templateId ?? '';
  PostKind get postKind => switch (_post) {
    NewListingPost() => PostKind.newListing,
    OpenHousePost() => PostKind.openHouse,
    SoldPost() => PostKind.sold,
  };
  DateTime? get openHouseDate => switch (_post) {
    OpenHousePost(:final date) => date,
    _ => null,
  };
  String get openHouseStart => switch (_post) {
    OpenHousePost(:final start) => start,
    _ => '10:00',
  };
  String get openHouseEnd => switch (_post) {
    OpenHousePost(:final end) => end,
    _ => '13:00',
  };
  String get soldInDays => switch (_post) {
    SoldPost(:final inDays) => inDays,
    _ => '',
  };
  GraphicFormat get graphicFormat => graphicFormatOf(draft.format);
  double get cropX => _layout.cropX ?? 50;
  double get cropY => _layout.cropY ?? 50;
  bool get showPrice => property.showPrice;
  bool get showFacts => property.showFacts;
  String get brandName => _signature.name ?? '';
  String get brandRole => _signature.role ?? '';
  String get brandContact => _signature.contact ?? '';
  String? get portraitUrl => _signature.portraitUrl;
  double get portraitScale => _signature.portraitScale ?? 100;
  double get portraitX => _signature.portraitX ?? 0;
  double get portraitY => _signature.portraitY ?? 0;
  String? get logoUrl => _signature.logoUrl;
  bool get logoOnDark => _signature.logoOnDark ?? false;

  List<DraftIssue> get issues => draft.issues;

  bool get canImport => listingUrl.trim().isNotEmpty;
  bool get canOpenListing =>
      importedSourceUrl != null && importedSourceUrl!.trim().isNotEmpty;
  bool get canDownload => draft.isValid;
  bool get hasRequiredPreviewHeader =>
      !issues.contains(DraftIssue.missingTitle) &&
      !issues.contains(DraftIssue.missingCity);
  bool get isDemoData =>
      !isEditingExistingDraft &&
      draft.subject == demoPropertySubject &&
      listingUrl.trim().isEmpty;

  bool get isSqmValid => !issues.contains(DraftIssue.invalidSqm);
  bool get isPriceValid => !issues.contains(DraftIssue.invalidPrice);
  bool get isRoomsValid => !issues.contains(DraftIssue.invalidRooms);
  bool get isBathsValid => !issues.contains(DraftIssue.invalidBaths);
  bool get hasInvalidNumbers =>
      !isSqmValid || !isPriceValid || !isRoomsValid || !isBathsValid;

  PropertyPost get propertyPost => _post;

  DraftIssue? get firstPostIssue {
    for (final issue in issues) {
      if (_isPostIssue(issue)) return issue;
    }
    return null;
  }

  static bool _isPostIssue(DraftIssue issue) => switch (issue) {
    DraftIssue.newListingRequiresSale ||
    DraftIssue.soldRequiresDays ||
    DraftIssue.soldRequiresSale ||
    DraftIssue.openHouseMissingDate ||
    DraftIssue.openHouseInvalidTimeRange => true,
    _ => false,
  };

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
    bool? hasSavedSignature,
    bool? hasProfilePortrait,
    bool? hasProfileLogo,
  }) {
    final baseDraft = draft ?? this.draft;
    final nextFormat = graphicFormat == null
        ? baseDraft.format
        : draftFormatOf(graphicFormat);
    final p = switch (baseDraft.subject) {
      final PropertySubject s => s,
      TopicSubject() => const PropertySubject(),
    };
    final nextSubject = PropertySubject(
          title: title ?? p.title,
          contract: contract ?? p.contract,
          city: city ?? p.city,
          area: area ?? p.area,
          sqm: sqm ?? p.sqm,
          rooms: rooms ?? p.rooms,
          baths: baths ?? p.baths,
          price: price ?? p.price,
          pricePeriod: pricePeriod ?? p.pricePeriod,
          energyClass: energyClass ?? p.energyClass,
          referenceCode: referenceCode ?? p.referenceCode,
          importedSourceUrl: clearImported
              ? null
              : (importedSourceUrl ?? p.importedSourceUrl),
          coverImageUrl: coverImageUrl ?? p.coverImageUrl,
          post: _nextPost(
            p.post,
            kind: postKind,
            openHouseDate: openHouseDate,
            openHouseStart: openHouseStart,
            openHouseEnd: openHouseEnd,
            soldInDays: soldInDays,
          ),
          showPrice: showPrice ?? p.showPrice,
          showFacts: showFacts ?? p.showFacts,
        );
    final layout = baseDraft.layout;
    final signature = baseDraft.signature;
    return StudioData(
      draft: Draft(
        id: resetDraftId ? '' : baseDraft.id,
        caption: baseDraft.caption,
        format: nextFormat,
        subject: nextSubject,
        layout: DraftLayout(
          templateId: templateId ?? layout.templateId,
          cropX: cropX ?? layout.cropX,
          cropY: cropY ?? layout.cropY,
        ),
        signature: DraftSignature(
          name: brandName ?? signature.name,
          role: brandRole ?? signature.role,
          contact: brandContact ?? signature.contact,
          portraitUrl: clearPortrait
              ? null
              : (portraitUrl ?? signature.portraitUrl),
          portraitScale: portraitScale ?? signature.portraitScale,
          portraitX: portraitX ?? signature.portraitX,
          portraitY: portraitY ?? signature.portraitY,
          logoUrl: clearLogo ? null : (logoUrl ?? signature.logoUrl),
          logoOnDark: logoOnDark ?? signature.logoOnDark,
        ),
        channels: baseDraft.channels,
        placement: baseDraft.placement,
        image: baseDraft.image,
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
      hasSavedSignature: hasSavedSignature ?? this.hasSavedSignature,
      hasProfilePortrait: hasProfilePortrait ?? this.hasProfilePortrait,
      hasProfileLogo: hasProfileLogo ?? this.hasProfileLogo,
    );
  }
}

/// Il tipo di post dopo una modifica: [kind] sceglie la variante, gli altri
/// campi aggiornano quella scelta. Cambiando variante si riparte dai default.
PropertyPost _nextPost(
  PropertyPost current, {
  PostKind? kind,
  DateTime? openHouseDate,
  String? openHouseStart,
  String? openHouseEnd,
  String? soldInDays,
}) {
  final nextKind = kind ??
      switch (current) {
        NewListingPost() => PostKind.newListing,
        OpenHousePost() => PostKind.openHouse,
        SoldPost() => PostKind.sold,
      };
  return switch (nextKind) {
    PostKind.newListing => const NewListingPost(),
    PostKind.openHouse => switch (current) {
        final OpenHousePost o => OpenHousePost(
            date: openHouseDate ?? o.date,
            start: openHouseStart ?? o.start,
            end: openHouseEnd ?? o.end,
          ),
        _ => OpenHousePost(
            date: openHouseDate,
            start: openHouseStart ?? '10:00',
            end: openHouseEnd ?? '13:00',
          ),
      },
    PostKind.sold => SoldPost(
        inDays: soldInDays ??
            switch (current) {
              SoldPost(:final inDays) => inDays,
              _ => '',
            },
      ),
  };
}

extension StudioDataDemoExtension on StudioData {
  /// Dati di prova ("Prova con Carla"). Finché c'è la foto demo la bozza
  /// non si salva ([StudioData.isDemoData]).
  StudioData copyWithDemoData() => copyWith(
    draft: draft.copyWith(subject: demoPropertySubject),
    cropX: 50,
    cropY: 50,
    resetDraftId: true,
    listingUrl: '',
    clearImported: true,
    selectedSection: StudioSection.template,
    coverImageUrl: demoPropertyPhoto,
  );

  /// "Prova l'altra versione del logo Platinum": scambia logo scuro e chiaro
  /// insieme allo sfondo (vecchia app: `logo: logoOnDark ? dark : cream`).
  StudioData copyWithOtherPlatinumLogo() => copyWith(
    draft: draft.copyWith(signature: draft.signature.withOtherPlatinumLogo()),
  );
}
