import 'package:casacrew_common/casacrew_common.dart';

import '../models/invitation.dart';

/// Repository interface for `public.invitations` operations (remote-only).
abstract class InvitationRepository {
  Future<Result<bool>> hasInvitation({
    required String organizationId,
    required String email,
  });

  Future<Result<List<Invitation>>> getInvitations({
    required String organizationId,
  });
}
