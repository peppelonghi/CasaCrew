import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:injectable/injectable.dart';

import '../datasource/organization/organization_remote_client.dart';
import '../mappers/organization_mapper.dart';

@LazySingleton(as: OrganizationRepository)
class OrganizationRepositoryImpl implements OrganizationRepository {
  OrganizationRepositoryImpl({required OrganizationRemoteClient remoteClient})
    : _remoteClient = remoteClient;

  final OrganizationRemoteClient _remoteClient;

  @override
  Future<Result<List<Organization>>> getOrganizations() async {
    try {
      final dtos = await _remoteClient.fetchAll();
      return Success([for (final dto in dtos) dto.toDomain()]);
    } catch (e) {
      return Failure(GenericError(e.toString()));
    }
  }

  @override
  Future<Result<void>> inviteUser({
    required String organizationId,
    required String email,
  }) async {
    try {
      await _remoteClient.createInvitation(
        organizationId: organizationId,
        email: email,
      );
      return const Success(null);
    } catch (e) {
      return Failure(GenericError(e.toString()));
    }
  }
}
