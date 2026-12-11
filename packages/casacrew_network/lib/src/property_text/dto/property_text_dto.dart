import 'package:json_annotation/json_annotation.dart';

part 'property_text_dto.g.dart';

/// Richiesta a `POST /functions/v1/write-property-text`.
///
/// Niente dati dell'immobile: il server li legge dalla bozza [draftId] con la
/// RLS dell'utente. Valori dei campi come i nomi degli enum del dominio
/// (`CrewTaskKind.name`, `Character.name`).
@JsonSerializable(fieldRename: FieldRename.snake, includeIfNull: false)
class PropertyTextRequestDto {
  const PropertyTextRequestDto({
    required this.requestId,
    required this.draftId,
    required this.kind,
    required this.tone,
    required this.personaName,
    required this.personaCharacter,
    this.clientName,
  });

  /// Uuid nuovo a ogni richiesta: il server non addebita due volte la stessa.
  final String requestId;
  final String draftId;
  final String kind;
  final String tone;
  final String personaName;
  final String personaCharacter;
  final String? clientName;

  factory PropertyTextRequestDto.fromJson(Map<String, dynamic> json) =>
      _$PropertyTextRequestDtoFromJson(json);

  Map<String, dynamic> toJson() => _$PropertyTextRequestDtoToJson(this);
}

/// Risposta di `write-property-text`: il testo scritto dall'AI.
@JsonSerializable()
class PropertyTextResponseDto {
  const PropertyTextResponseDto({required this.text});

  final String text;

  factory PropertyTextResponseDto.fromJson(Map<String, dynamic> json) =>
      _$PropertyTextResponseDtoFromJson(json);

  Map<String, dynamic> toJson() => _$PropertyTextResponseDtoToJson(this);
}
