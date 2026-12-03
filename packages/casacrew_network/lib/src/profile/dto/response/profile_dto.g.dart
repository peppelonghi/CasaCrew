// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ProfileOrganizationDto _$ProfileOrganizationDtoFromJson(
  Map<String, dynamic> json,
) => ProfileOrganizationDto(
  id: json['id'] as String,
  name: json['name'] as String,
  slug: json['slug'] as String?,
  accentColor: json['accent_color'] as String?,
);

ProfileDto _$ProfileDtoFromJson(Map<String, dynamic> json) => ProfileDto(
  userId: json['user_id'] as String,
  fullName: json['full_name'] as String?,
  roleTitle: json['role_title'] as String?,
  phone: json['phone'] as String?,
  contactLine: json['contact_line'] as String?,
  defaultOrganizationId: json['default_organization_id'] as String?,
  organization: json['organizations'] == null
      ? null
      : ProfileOrganizationDto.fromJson(
          json['organizations'] as Map<String, dynamic>,
        ),
  updatedAt: json['updated_at'] as String?,
);

Map<String, dynamic> _$ProfileDtoToJson(ProfileDto instance) =>
    <String, dynamic>{
      'full_name': instance.fullName,
      'role_title': instance.roleTitle,
      'phone': instance.phone,
      'contact_line': instance.contactLine,
      'default_organization_id': instance.defaultOrganizationId,
    };
