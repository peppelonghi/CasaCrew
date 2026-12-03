// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'signature_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SignatureDto _$SignatureDtoFromJson(Map<String, dynamic> json) => SignatureDto(
  id: json['id'] as String,
  kind: json['kind'] as String,
  name: json['name'] as String?,
  role: json['role'] as String?,
  contact: json['contact'] as String?,
  signatureText: json['signature_text'] as String?,
  portraitRef: json['portrait_ref'] as String?,
  logoRef: json['logo_ref'] as String?,
  logoDarkRef: json['logo_dark_ref'] as String?,
  logoOnDark: json['logo_on_dark'] as bool?,
  revision: (json['revision'] as num?)?.toInt(),
);

Map<String, dynamic> _$SignatureDtoToJson(SignatureDto instance) =>
    <String, dynamic>{
      'kind': instance.kind,
      'name': instance.name,
      'role': instance.role,
      'contact': instance.contact,
      'signature_text': instance.signatureText,
      'portrait_ref': instance.portraitRef,
      'logo_ref': instance.logoRef,
      'logo_dark_ref': instance.logoDarkRef,
      'logo_on_dark': instance.logoOnDark,
    };
