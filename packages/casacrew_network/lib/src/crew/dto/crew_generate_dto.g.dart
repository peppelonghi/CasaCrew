// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'crew_generate_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CrewGenerateRequestDto _$CrewGenerateRequestDtoFromJson(
  Map<String, dynamic> json,
) => CrewGenerateRequestDto(
  requestId: json['request_id'] as String,
  draftId: json['draft_id'] as String,
  kind: json['kind'] as String,
  tone: json['tone'] as String,
  personaName: json['persona_name'] as String,
  personaCharacter: json['persona_character'] as String,
  clientName: json['client_name'] as String?,
);

Map<String, dynamic> _$CrewGenerateRequestDtoToJson(
  CrewGenerateRequestDto instance,
) => <String, dynamic>{
  'request_id': instance.requestId,
  'draft_id': instance.draftId,
  'kind': instance.kind,
  'tone': instance.tone,
  'persona_name': instance.personaName,
  'persona_character': instance.personaCharacter,
  'client_name': ?instance.clientName,
};

CrewGenerateResponseDto _$CrewGenerateResponseDtoFromJson(
  Map<String, dynamic> json,
) => CrewGenerateResponseDto(text: json['text'] as String);

Map<String, dynamic> _$CrewGenerateResponseDtoToJson(
  CrewGenerateResponseDto instance,
) => <String, dynamic>{'text': instance.text};
