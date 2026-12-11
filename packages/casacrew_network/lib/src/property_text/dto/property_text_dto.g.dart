// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'property_text_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PropertyTextRequestDto _$PropertyTextRequestDtoFromJson(
  Map<String, dynamic> json,
) => PropertyTextRequestDto(
  requestId: json['request_id'] as String,
  draftId: json['draft_id'] as String,
  kind: json['kind'] as String,
  tone: json['tone'] as String,
  personaName: json['persona_name'] as String,
  personaCharacter: json['persona_character'] as String,
  clientName: json['client_name'] as String?,
);

Map<String, dynamic> _$PropertyTextRequestDtoToJson(
  PropertyTextRequestDto instance,
) => <String, dynamic>{
  'request_id': instance.requestId,
  'draft_id': instance.draftId,
  'kind': instance.kind,
  'tone': instance.tone,
  'persona_name': instance.personaName,
  'persona_character': instance.personaCharacter,
  'client_name': ?instance.clientName,
};

PropertyTextResponseDto _$PropertyTextResponseDtoFromJson(
  Map<String, dynamic> json,
) => PropertyTextResponseDto(text: json['text'] as String);

Map<String, dynamic> _$PropertyTextResponseDtoToJson(
  PropertyTextResponseDto instance,
) => <String, dynamic>{'text': instance.text};
