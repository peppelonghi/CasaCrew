import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_network/casacrew_network.dart';

extension InvitationDtoMapper on InvitationDto {
  Invitation toDomain() => Invitation(
    id: id,
    organizationId: organizationId,
    email: email,
    role: role,
    expiresAt: expiresAt,
    acceptedAt: acceptedAt,
    createdAt: createdAt,
  );
}
