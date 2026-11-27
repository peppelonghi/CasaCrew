import 'package:json_annotation/json_annotation.dart';

part 'request_example_dto.g.dart';

/// Example request DTO. Run `dart run build_runner build --workspace` to (re)generate the `.g.dart` part.
@JsonSerializable()
class RequestExampleDTO {
  final String name;

  const RequestExampleDTO({required this.name});

  factory RequestExampleDTO.fromJson(Map<String, dynamic> json) =>
      _$RequestExampleDTOFromJson(json);

  Map<String, dynamic> toJson() => _$RequestExampleDTOToJson(this);
}
