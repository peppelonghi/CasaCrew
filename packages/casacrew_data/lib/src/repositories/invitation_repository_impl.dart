import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:injectable/injectable.dart';

import '../datasource/invitation/invitation_remote_client.dart';
import '../mappers/invitation_mapper.dart';

@LazySingleton(as: InvitationRepository)
class InvitationRepositoryImpl implements InvitationRepository {
  InvitationRepositoryImpl({required InvitationRemoteClient remoteClient})
    : _remoteClient = remoteClient;

  final InvitationRemoteClient _remoteClient;

  @override
  Future<Result<bool>> hasInvitation({
    required String organizationId,
    required String email,
  }) async {
    try {
      final exists = await _remoteClient.exists(
        organizationId: organizationId,
        email: email,
      );
      return Success(exists);
    } catch (e) {
      return Failure(GenericError(e.toString()));
    }
  }

  @override
  Future<Result<List<Invitation>>> getInvitations({
    required String organizationId,
  }) async {
    try {
      final dtos = await _remoteClient.fetchByOrganization(
        organizationId: organizationId,
      );
      return Success([for (final dto in dtos) dto.toDomain()]);
    } catch (e) {
      return Failure(GenericError(e.toString()));
    }
  }
}
