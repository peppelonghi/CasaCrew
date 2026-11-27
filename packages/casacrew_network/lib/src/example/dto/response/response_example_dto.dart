import 'package:json_annotation/json_annotation.dart';

part 'response_example_dto.g.dart';

/// Example response DTO. Run `dart run build_runner build --workspace` to (re)generate the `.g.dart` part.
@JsonSerializable()
class ResponseExampleDTO {
  final String id;
  final String name;

  const ResponseExampleDTO({required this.id, required this.name});

  factory ResponseExampleDTO.fromJson(Map<String, dynamic> json) =>
      _$ResponseExampleDTOFromJson(json);

  Map<String, dynamic> toJson() => _$ResponseExampleDTOToJson(this);
}
