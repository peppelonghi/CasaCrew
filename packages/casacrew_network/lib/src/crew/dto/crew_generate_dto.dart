import 'package:json_annotation/json_annotation.dart';

part 'crew_generate_dto.g.dart';

/// Richiesta a `POST /functions/v1/crew-generate`.
///
/// Niente dati dell'immobile: il server li legge dalla bozza [draftId] con la
/// RLS dell'utente. Valori dei campi come i nomi degli enum del dominio
/// (`CrewTaskKind.name`, `Character.name`).
@JsonSerializable(fieldRename: FieldRename.snake, includeIfNull: false)
class CrewGenerateRequestDto {
  const CrewGenerateRequestDto({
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

  factory CrewGenerateRequestDto.fromJson(Map<String, dynamic> json) =>
      _$CrewGenerateRequestDtoFromJson(json);

  Map<String, dynamic> toJson() => _$CrewGenerateRequestDtoToJson(this);
}

/// Risposta di `crew-generate`: il testo scritto dall'AI.
@JsonSerializable()
class CrewGenerateResponseDto {
  const CrewGenerateResponseDto({required this.text});

  final String text;

  factory CrewGenerateResponseDto.fromJson(Map<String, dynamic> json) =>
      _$CrewGenerateResponseDtoFromJson(json);

  Map<String, dynamic> toJson() => _$CrewGenerateResponseDtoToJson(this);
}
