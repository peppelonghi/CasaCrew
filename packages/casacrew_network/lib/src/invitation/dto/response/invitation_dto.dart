import 'package:json_annotation/json_annotation.dart';

part 'invitation_dto.g.dart';

/// DTO for `public.invitations` rows from Supabase.
@JsonSerializable()
class InvitationDto {
  const InvitationDto({
    required this.id,
    required this.organizationId,
    required this.email,
    required this.role,
    required this.expiresAt,
    required this.createdAt,
    this.acceptedAt,
  });

  @JsonKey(name: 'id')
  final String id;

  @JsonKey(name: 'organization_id')
  final String organizationId;

  @JsonKey(name: 'email')
  final String email;

  @JsonKey(name: 'role')
  final String role;

  @JsonKey(name: 'expires_at')
  final DateTime expiresAt;

  @JsonKey(name: 'accepted_at')
  final DateTime? acceptedAt;

  @JsonKey(name: 'created_at')
  final DateTime createdAt;

  factory InvitationDto.fromJson(Map<String, dynamic> json) =>
      _$InvitationDtoFromJson(json);

  Map<String, dynamic> toJson() => _$InvitationDtoToJson(this);
}
