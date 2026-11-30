import 'dart:typed_data';

import 'package:casacrew_common/casacrew_common.dart';
import 'package:equatable/equatable.dart';

import 'social_publish_type.dart';

/// Dove si vorrà pubblicare la bozza.
enum DraftChannel { instagram, facebook }

/// Formato della grafica della bozza.
enum DraftFormat { square, vertical, story }

/// A che punto è la bozza rispetto al server.
enum DraftSyncState {
  /// Uguale a quella sul server.
  synced,

  /// Modificata sul dispositivo, parte appena c'è rete.
  pending,

  /// Cambiata anche altrove sullo stesso campo: va scelta una versione.
  conflict,

  /// Il server non l'ha accettata (es. abbonamento non attivo): va corretta.
  rejected,
}

/// Bozza social: grafica, dati immobile, template, opzioni post e firma agente.
class Draft extends Equatable {
  const Draft({
    required this.id,
    required this.caption,
    required this.format,
    this.channels = const {},
    this.placement,
    this.image,
    this.title,
    this.contract,
    this.city,
    this.area,
    this.sqm,
    this.rooms,
    this.baths,
    this.price,
    this.pricePeriod,
    this.energyClass,
    this.referenceCode,
    this.coverImageUrl,
    this.importedSourceUrl,
    this.templateId,
    this.cropX,
    this.cropY,
    this.showPrice,
    this.showFacts,
    this.postKind,
    this.openHouseDate,
    this.openHouseStart,
    this.openHouseEnd,
    this.soldInDays,
    this.brandName,
    this.brandRole,
    this.brandContact,
    this.portraitUrl,
    this.portraitScale,
    this.portraitX,
    this.portraitY,
    this.logoUrl,
    this.logoOnDark,
    this.editedAt,
    this.syncState = DraftSyncState.pending,
    this.syncIssueReason,
  });

  final String id;

  /// Didascalia, 1–2200 caratteri.
  final String caption;
  final DraftFormat format;
  final Set<DraftChannel> channels;
  final SocialPublishType? placement;

  /// La grafica salvata sul dispositivo. `null` per una bozza arrivata da un
  /// altro dispositivo: l'immagine è sul server.
  final Uint8List? image;

  // ── Immobile ──────────────────────────────────────────────────────────────
  final String? title;
  final ListingContract? contract;
  final String? city;
  final String? area;
  final String? sqm;
  final String? rooms;
  final String? baths;
  final String? price;
  final PricePeriod? pricePeriod;
  final String? energyClass;
  final String? referenceCode;
  final String? coverImageUrl;
  final String? importedSourceUrl;

  // ── Grafica & template ────────────────────────────────────────────────────
  final String? templateId;
  final double? cropX;
  final double? cropY;
  final bool? showPrice;
  final bool? showFacts;

  // ── Opzioni post ──────────────────────────────────────────────────────────
  final String? postKind;
  final DateTime? openHouseDate;
  final String? openHouseStart;
  final String? openHouseEnd;
  final String? soldInDays;

  // ── Firma / Brand ─────────────────────────────────────────────────────────
  final String? brandName;
  final String? brandRole;
  final String? brandContact;
  final String? portraitUrl;
  final double? portraitScale;
  final double? portraitX;
  final double? portraitY;
  final String? logoUrl;
  final bool? logoOnDark;

  /// Ultima modifica (ordine dell'elenco).
  final DateTime? editedAt;
  final DraftSyncState syncState;

  /// Per [DraftSyncState.rejected]: la regola del server violata.
  final String? syncIssueReason;

  Draft copyWith({
    String? caption,
    DraftFormat? format,
    Set<DraftChannel>? channels,
    SocialPublishType? placement,
    Uint8List? image,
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
    String? templateId,
    double? cropX,
    double? cropY,
    bool? showPrice,
    bool? showFacts,
    String? postKind,
    DateTime? openHouseDate,
    String? openHouseStart,
    String? openHouseEnd,
    String? soldInDays,
    String? brandName,
    String? brandRole,
    String? brandContact,
    String? portraitUrl,
    double? portraitScale,
    double? portraitX,
    double? portraitY,
    String? logoUrl,
    bool? logoOnDark,
  }) =>
      Draft(
        id: id,
        caption: caption ?? this.caption,
        format: format ?? this.format,
        channels: channels ?? this.channels,
        placement: placement ?? this.placement,
        image: image ?? this.image,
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
        templateId: templateId ?? this.templateId,
        cropX: cropX ?? this.cropX,
        cropY: cropY ?? this.cropY,
        showPrice: showPrice ?? this.showPrice,
        showFacts: showFacts ?? this.showFacts,
        postKind: postKind ?? this.postKind,
        openHouseDate: openHouseDate ?? this.openHouseDate,
        openHouseStart: openHouseStart ?? this.openHouseStart,
        openHouseEnd: openHouseEnd ?? this.openHouseEnd,
        soldInDays: soldInDays ?? this.soldInDays,
        brandName: brandName ?? this.brandName,
        brandRole: brandRole ?? this.brandRole,
        brandContact: brandContact ?? this.brandContact,
        portraitUrl: portraitUrl ?? this.portraitUrl,
        portraitScale: portraitScale ?? this.portraitScale,
        portraitX: portraitX ?? this.portraitX,
        portraitY: portraitY ?? this.portraitY,
        logoUrl: logoUrl ?? this.logoUrl,
        logoOnDark: logoOnDark ?? this.logoOnDark,
        editedAt: editedAt,
        syncState: syncState,
        syncIssueReason: syncIssueReason,
      );

  @override
  List<Object?> get props => [
        id,
        caption,
        format,
        channels,
        placement,
        image,
        title,
        contract,
        city,
        area,
        sqm,
        rooms,
        baths,
        price,
        pricePeriod,
        energyClass,
        referenceCode,
        coverImageUrl,
        importedSourceUrl,
        templateId,
        cropX,
        cropY,
        showPrice,
        showFacts,
        postKind,
        openHouseDate,
        openHouseStart,
        openHouseEnd,
        soldInDays,
        brandName,
        brandRole,
        brandContact,
        portraitUrl,
        portraitScale,
        portraitX,
        portraitY,
        logoUrl,
        logoOnDark,
        editedAt,
        syncState,
        syncIssueReason,
      ];
}
