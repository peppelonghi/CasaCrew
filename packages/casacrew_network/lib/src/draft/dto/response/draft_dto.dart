import 'package:json_annotation/json_annotation.dart';

import '../../../sync/sync_remote_data_source.dart';

part 'draft_dto.g.dart';

/// Una riga di `social_drafts` su Supabase.
///
/// Per il sync la versione della riga è [revision] (vedi
/// `SupabaseRevisionSyncRemoteDataSource`): [updatedAt] la espone come testo.
@JsonSerializable()
class DraftDto implements RemoteRow {
  const DraftDto({
    required this.id,
    required this.caption,
    required this.format,
    this.kind = 'property',
    this.topic,
    this.body,
    this.channels = const [],
    this.placement,
    this.imagePath,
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
    this.revision,
    this.editedAt,
    this.deletedAt,
  });

  factory DraftDto.fromJson(Map<String, dynamic> json) => _$DraftDtoFromJson(json);

  @override
  @JsonKey(includeToJson: false)
  final String id;
  final String caption;

  /// `quadrato`, `verticale` o `storia`.
  final String format;

  /// `property` o `topic`.
  final String kind;

  /// `curiosita`, `consigli_vendita`, `consigli_acquisto` o null.
  final String? topic;

  /// Testo breve sulla grafica (solo `topic`).
  final String? body;

  final List<String> channels;

  /// `feed`, `story` o null.
  final String? placement;

  /// La grafica nello Storage (bucket `media`):
  /// `<org>/personal/<user>/social_drafts/<id>.jpg`.
  @JsonKey(name: 'image_path')
  final String? imagePath;

  final String? title;
  final String? contract;
  final String? city;
  final String? area;
  final String? sqm;
  final String? rooms;
  final String? baths;
  final String? price;
  @JsonKey(name: 'price_period')
  final String? pricePeriod;
  @JsonKey(name: 'energy_class')
  final String? energyClass;
  @JsonKey(name: 'reference_code')
  final String? referenceCode;
  @JsonKey(name: 'cover_image_url')
  final String? coverImageUrl;
  @JsonKey(name: 'imported_source_url')
  final String? importedSourceUrl;
  @JsonKey(name: 'template_id')
  final String? templateId;
  @JsonKey(name: 'crop_x')
  final double? cropX;
  @JsonKey(name: 'crop_y')
  final double? cropY;
  @JsonKey(name: 'show_price')
  final bool? showPrice;
  @JsonKey(name: 'show_facts')
  final bool? showFacts;
  @JsonKey(name: 'post_kind')
  final String? postKind;
  @JsonKey(name: 'open_house_date')
  final String? openHouseDate;
  @JsonKey(name: 'open_house_start')
  final String? openHouseStart;
  @JsonKey(name: 'open_house_end')
  final String? openHouseEnd;
  @JsonKey(name: 'sold_in_days')
  final String? soldInDays;
  @JsonKey(name: 'brand_name')
  final String? brandName;
  @JsonKey(name: 'brand_role')
  final String? brandRole;
  @JsonKey(name: 'brand_contact')
  final String? brandContact;
  @JsonKey(name: 'signature_text')
  final String? signatureText;
  @JsonKey(name: 'portrait_url')
  final String? portraitUrl;
  @JsonKey(name: 'portrait_scale')
  final double? portraitScale;
  @JsonKey(name: 'portrait_x')
  final double? portraitX;
  @JsonKey(name: 'portrait_y')
  final double? portraitY;
  @JsonKey(name: 'logo_url')
  final String? logoUrl;
  @JsonKey(name: 'logo_on_dark')
  final bool? logoOnDark;

  /// `null` per una bozza mai inviata.
  @JsonKey(includeToJson: false)
  final int? revision;

  /// `updated_at` del server: solo per l'ordine dell'elenco.
  @JsonKey(name: 'updated_at', includeToJson: false)
  final String? editedAt;

  @JsonKey(name: 'deleted_at')
  final String? deletedAt;

  @override
  String? get updatedAt => revision?.toString();

  /// I campi che il client può scrivere (insert e update).
  Map<String, dynamic> toWrite() => _$DraftDtoToJson(this);
}
