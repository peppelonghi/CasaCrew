import 'package:casacrew_common/casacrew_common.dart';

import '../models/organization.dart';

/// Remote-only repository for organizations and user invitations.
abstract class OrganizationRepository {
  /// Fetches all organizations visible to the current user.
  Future<Result<List<Organization>>> getOrganizations();

  /// Invites [email] to join [organizationId] as an agent.
  Future<Result<void>> inviteUser({
    required String organizationId,
    required String email,
  });
}
