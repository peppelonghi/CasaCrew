import 'dart:typed_data';

import 'package:drift/drift.dart';

import '../sync/sync_meta.dart';
import '../sync/sync_table_columns.dart';
import '../sync/syncable_entity.dart';

/// Bozze social sul dispositivo. Le colonne di sync arrivano da
/// [SyncTableColumns]; `updatedAt` contiene la `revision` del server.
@DataClassName('DraftRow')
class DraftTable extends Table with SyncTableColumns {
  TextColumn get id => text()();
  TextColumn get caption => text()();

  /// Canali separati da virgola (`instagram,facebook`).
  TextColumn get channels => text().withDefault(const Constant(''))();

  /// Come su Supabase: `quadrato`, `verticale`, `storia`.
  TextColumn get format => text()();

  /// `feed`, `story` o null.
  TextColumn get placement => text().nullable()();

  /// Percorso della grafica nello Storage, dopo il caricamento.
  TextColumn get imagePath => text().nullable()();

  /// La grafica sul dispositivo: resta anche dopo il caricamento, così
  /// l'elenco la mostra senza rete. Non viaggia col sync.
  BlobColumn get image => blob().nullable()();

  // ── Punto di partenza ─────────────────────────────────────────────────────
  /// Come su Supabase: `property` o `topic`.
  TextColumn get kind => text().withDefault(const Constant('property'))();

  /// `curiosita`, `consigli_vendita`, `consigli_acquisto` (solo `topic`).
  TextColumn get topic => text().nullable()();

  /// Testo breve sulla grafica (solo `topic`).
  TextColumn get body => text().nullable()();

  // ── Immobile ──────────────────────────────────────────────────────────────
  TextColumn get title => text().nullable()();
  TextColumn get contract => text().nullable()();
  TextColumn get city => text().nullable()();
  TextColumn get area => text().nullable()();
  TextColumn get sqm => text().nullable()();
  TextColumn get rooms => text().nullable()();
  TextColumn get baths => text().nullable()();
  TextColumn get price => text().nullable()();
  TextColumn get pricePeriod => text().nullable()();
  TextColumn get energyClass => text().nullable()();
  TextColumn get referenceCode => text().nullable()();
  TextColumn get coverImageUrl => text().nullable()();
  TextColumn get importedSourceUrl => text().nullable()();

  // ── Grafica & template ────────────────────────────────────────────────────
  TextColumn get templateId => text().nullable()();
  RealColumn get cropX => real().nullable()();
  RealColumn get cropY => real().nullable()();
  BoolColumn get showPrice => boolean().nullable()();
  BoolColumn get showFacts => boolean().nullable()();

  // ── Opzioni post ──────────────────────────────────────────────────────────
  TextColumn get postKind => text().nullable()();
  TextColumn get openHouseDate => text().nullable()();
  TextColumn get openHouseStart => text().nullable()();
  TextColumn get openHouseEnd => text().nullable()();
  TextColumn get soldInDays => text().nullable()();

  // ── Firma / Brand ─────────────────────────────────────────────────────────
  TextColumn get brandName => text().nullable()();
  TextColumn get brandRole => text().nullable()();
  TextColumn get brandContact => text().nullable()();
  TextColumn get signatureText => text().nullable()();
  TextColumn get portraitUrl => text().nullable()();
  RealColumn get portraitScale => real().nullable()();
  RealColumn get portraitX => real().nullable()();
  RealColumn get portraitY => real().nullable()();
  TextColumn get logoUrl => text().nullable()();
  BoolColumn get logoOnDark => boolean().nullable()();

  /// Ultima modifica, ISO 8601 (ordine dell'elenco).
  TextColumn get editedAt => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Una bozza social come la usa il sync.
final class DraftEntity with SyncableEntity<DraftEntity> {
  const DraftEntity({
    required this.id,
    required this.caption,
    required this.format,
    this.kind = 'property',
    this.topic,
    this.body,
    this.channels = const [],
    this.placement,
    this.imagePath,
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
    this.signatureText,
    this.portraitUrl,
    this.portraitScale,
    this.portraitX,
    this.portraitY,
    this.logoUrl,
    this.logoOnDark,
    this.editedAt,
    this.deletedAt,
    this.sync = const SyncMeta(),
  });

  @override
  final String id;
  final String caption;
  final String format;
  final String kind;
  final String? topic;
  final String? body;
  final List<String> channels;
  final String? placement;
  final String? imagePath;
  final Uint8List? image;
  final String? title;
  final String? contract;
  final String? city;
  final String? area;
  final String? sqm;
  final String? rooms;
  final String? baths;
  final String? price;
  final String? pricePeriod;
  final String? energyClass;
  final String? referenceCode;
  final String? coverImageUrl;
  final String? importedSourceUrl;
  final String? templateId;
  final double? cropX;
  final double? cropY;
  final bool? showPrice;
  final bool? showFacts;
  final String? postKind;
  final String? openHouseDate;
  final String? openHouseStart;
  final String? openHouseEnd;
  final String? soldInDays;
  final String? brandName;
  final String? brandRole;
  final String? brandContact;
  final String? signatureText;
  final String? portraitUrl;
  final double? portraitScale;
  final double? portraitX;
  final double? portraitY;
  final String? logoUrl;
  final bool? logoOnDark;
  final String? editedAt;
  @override
  final String? deletedAt;
  @override
  final SyncMeta sync;

  @override
  DraftEntity withSync(SyncMeta sync) => copyWith(sync: sync);

  DraftEntity copyWith({
    String? caption,
    String? format,
    String? kind,
    Object? topic = _unset,
    Object? body = _unset,
    List<String>? channels,
    Object? placement = _unset,
    Object? imagePath = _unset,
    Uint8List? image,
    Object? title = _unset,
    Object? contract = _unset,
    Object? city = _unset,
    Object? area = _unset,
    Object? sqm = _unset,
    Object? rooms = _unset,
    Object? baths = _unset,
    Object? price = _unset,
    Object? pricePeriod = _unset,
    Object? energyClass = _unset,
    Object? referenceCode = _unset,
    Object? coverImageUrl = _unset,
    Object? importedSourceUrl = _unset,
    Object? templateId = _unset,
    Object? cropX = _unset,
    Object? cropY = _unset,
    Object? showPrice = _unset,
    Object? showFacts = _unset,
    Object? postKind = _unset,
    Object? openHouseDate = _unset,
    Object? openHouseStart = _unset,
    Object? openHouseEnd = _unset,
    Object? soldInDays = _unset,
    Object? brandName = _unset,
    Object? brandRole = _unset,
    Object? brandContact = _unset,
    Object? signatureText = _unset,
    Object? portraitUrl = _unset,
    Object? portraitScale = _unset,
    Object? portraitX = _unset,
    Object? portraitY = _unset,
    Object? logoUrl = _unset,
    Object? logoOnDark = _unset,
    String? editedAt,
    Object? deletedAt = _unset,
    SyncMeta? sync,
  }) =>
      DraftEntity(
        id: id,
        caption: caption ?? this.caption,
        format: format ?? this.format,
        kind: kind ?? this.kind,
        topic: identical(topic, _unset) ? this.topic : topic as String?,
        body: identical(body, _unset) ? this.body : body as String?,
        channels: channels ?? this.channels,
        placement: identical(placement, _unset) ? this.placement : placement as String?,
        imagePath: identical(imagePath, _unset) ? this.imagePath : imagePath as String?,
        image: image ?? this.image,
        title: identical(title, _unset) ? this.title : title as String?,
        contract: identical(contract, _unset) ? this.contract : contract as String?,
        city: identical(city, _unset) ? this.city : city as String?,
        area: identical(area, _unset) ? this.area : area as String?,
        sqm: identical(sqm, _unset) ? this.sqm : sqm as String?,
        rooms: identical(rooms, _unset) ? this.rooms : rooms as String?,
        baths: identical(baths, _unset) ? this.baths : baths as String?,
        price: identical(price, _unset) ? this.price : price as String?,
        pricePeriod: identical(pricePeriod, _unset) ? this.pricePeriod : pricePeriod as String?,
        energyClass: identical(energyClass, _unset) ? this.energyClass : energyClass as String?,
        referenceCode: identical(referenceCode, _unset) ? this.referenceCode : referenceCode as String?,
        coverImageUrl: identical(coverImageUrl, _unset) ? this.coverImageUrl : coverImageUrl as String?,
        importedSourceUrl: identical(importedSourceUrl, _unset) ? this.importedSourceUrl : importedSourceUrl as String?,
        templateId: identical(templateId, _unset) ? this.templateId : templateId as String?,
        cropX: identical(cropX, _unset) ? this.cropX : cropX as double?,
        cropY: identical(cropY, _unset) ? this.cropY : cropY as double?,
        showPrice: identical(showPrice, _unset) ? this.showPrice : showPrice as bool?,
        showFacts: identical(showFacts, _unset) ? this.showFacts : showFacts as bool?,
        postKind: identical(postKind, _unset) ? this.postKind : postKind as String?,
        openHouseDate: identical(openHouseDate, _unset) ? this.openHouseDate : openHouseDate as String?,
        openHouseStart: identical(openHouseStart, _unset) ? this.openHouseStart : openHouseStart as String?,
        openHouseEnd: identical(openHouseEnd, _unset) ? this.openHouseEnd : openHouseEnd as String?,
        soldInDays: identical(soldInDays, _unset) ? this.soldInDays : soldInDays as String?,
        brandName: identical(brandName, _unset) ? this.brandName : brandName as String?,
        brandRole: identical(brandRole, _unset) ? this.brandRole : brandRole as String?,
        brandContact: identical(brandContact, _unset) ? this.brandContact : brandContact as String?,
        signatureText: identical(signatureText, _unset) ? this.signatureText : signatureText as String?,
        portraitUrl: identical(portraitUrl, _unset) ? this.portraitUrl : portraitUrl as String?,
        portraitScale: identical(portraitScale, _unset) ? this.portraitScale : portraitScale as double?,
        portraitX: identical(portraitX, _unset) ? this.portraitX : portraitX as double?,
        portraitY: identical(portraitY, _unset) ? this.portraitY : portraitY as double?,
        logoUrl: identical(logoUrl, _unset) ? this.logoUrl : logoUrl as String?,
        logoOnDark: identical(logoOnDark, _unset) ? this.logoOnDark : logoOnDark as bool?,
        editedAt: editedAt ?? this.editedAt,
        deletedAt: identical(deletedAt, _unset) ? this.deletedAt : deletedAt as String?,
        sync: sync ?? this.sync,
      );
}

const Object _unset = Object();
