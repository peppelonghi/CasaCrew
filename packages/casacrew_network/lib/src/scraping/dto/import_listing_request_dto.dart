import 'package:json_annotation/json_annotation.dart';

part 'import_listing_request_dto.g.dart';

/// Request payload for `POST /functions/v1/import-listing`.
@JsonSerializable()
class ImportListingRequestDto {
  final String url;

  const ImportListingRequestDto({required this.url});

  factory ImportListingRequestDto.fromJson(Map<String, dynamic> json) =>
      _$ImportListingRequestDtoFromJson(json);

  Map<String, dynamic> toJson() => _$ImportListingRequestDtoToJson(this);
}
