import 'package:json_annotation/json_annotation.dart';

import '../../../sync/sync_remote_data_source.dart';

part 'profile_dto.g.dart';

/// Organizzazione collegata al profilo (`profiles.default_organization_id`).
@JsonSerializable(createToJson: false)
class ProfileOrganizationDto {
  const ProfileOrganizationDto({
    required this.id,
    required this.name,
    this.slug,
    this.accentColor,
  });

  factory ProfileOrganizationDto.fromJson(Map<String, dynamic> json) =>
      _$ProfileOrganizationDtoFromJson(json);

  final String id;
  final String name;
  final String? slug;
  @JsonKey(name: 'accent_color')
  final String? accentColor;
}

/// Una riga di `public.profiles` su Supabase, con la relativa `organizations`.
@JsonSerializable()
class ProfileDto implements RemoteRow {
  const ProfileDto({
    required this.userId,
    this.fullName,
    this.roleTitle,
    this.phone,
    this.contactLine,
    this.defaultOrganizationId,
    this.organization,
    this.updatedAt,
  });

  factory ProfileDto.fromJson(Map<String, dynamic> json) =>
      _$ProfileDtoFromJson(json);

  @override
  String get id => userId;

  @JsonKey(name: 'user_id', includeToJson: false)
  final String userId;

  @JsonKey(name: 'full_name')
  final String? fullName;

  @JsonKey(name: 'role_title')
  final String? roleTitle;

  final String? phone;

  @JsonKey(name: 'contact_line')
  final String? contactLine;

  @JsonKey(name: 'default_organization_id')
  final String? defaultOrganizationId;

  @JsonKey(name: 'organizations', includeToJson: false)
  final ProfileOrganizationDto? organization;

  @override
  @JsonKey(name: 'updated_at', includeToJson: false)
  final String? updatedAt;

  Map<String, dynamic> toJson() => _$ProfileDtoToJson(this);

  /// I campi scrivibili dal client (insert e update).
  Map<String, dynamic> toWrite() => toJson();
}
