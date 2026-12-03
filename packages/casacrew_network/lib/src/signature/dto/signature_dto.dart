import 'package:json_annotation/json_annotation.dart';

import '../../sync/sync_remote_data_source.dart';

part 'signature_dto.g.dart';

/// Una riga di `agent_signatures` su Supabase: la firma di una sezione.
///
/// Per il sync la versione della riga è [revision] (vedi
/// `SupabaseRevisionSyncRemoteDataSource`): [updatedAt] la espone come testo.
@JsonSerializable()
class SignatureDto implements RemoteRow {
  const SignatureDto({
    required this.id,
    required this.kind,
    this.name,
    this.role,
    this.contact,
    this.signatureText,
    this.portraitRef,
    this.logoRef,
    this.logoDarkRef,
    this.logoOnDark,
    this.revision,
  });

  factory SignatureDto.fromJson(Map<String, dynamic> json) =>
      _$SignatureDtoFromJson(json);

  @override
  @JsonKey(includeToJson: false)
  final String id;

  /// `property` (Studio Grafiche) o `topic` (Contenuti social).
  final String kind;
  final String? name;
  final String? role;
  final String? contact;
  @JsonKey(name: 'signature_text')
  final String? signatureText;

  /// `demo:…` oppure il percorso nel bucket `media`.
  @JsonKey(name: 'portrait_ref')
  final String? portraitRef;
  @JsonKey(name: 'logo_ref')
  final String? logoRef;
  @JsonKey(name: 'logo_dark_ref')
  final String? logoDarkRef;
  @JsonKey(name: 'logo_on_dark')
  final bool? logoOnDark;

  /// `null` per una firma mai inviata.
  @JsonKey(includeToJson: false)
  final int? revision;

  @override
  String? get updatedAt => revision?.toString();

  /// I campi che il client può scrivere (insert e update).
  Map<String, dynamic> toWrite() => _$SignatureDtoToJson(this);
}
