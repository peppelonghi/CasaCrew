import 'package:json_annotation/json_annotation.dart';

part 'organization_dto.g.dart';

/// DTO for `public.organizations` rows from Supabase.
@JsonSerializable(createToJson: false)
class OrganizationDto {
  const OrganizationDto({
    required this.id,
    required this.name,
    this.slug,
  });

  final String id;
  final String name;
  final String? slug;

  factory OrganizationDto.fromJson(Map<String, dynamic> json) =>
      _$OrganizationDtoFromJson(json);
}
