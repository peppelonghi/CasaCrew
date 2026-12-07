import 'package:casacrew_network/casacrew_network.dart';
import 'package:injectable/injectable.dart';

/// Remote datasource for `public.invitations`.
abstract class InvitationRemoteClient {
  Future<bool> exists({
    required String organizationId,
    required String email,
  });

  Future<List<InvitationDto>> fetchByOrganization({
    required String organizationId,
  });
}

@LazySingleton(as: InvitationRemoteClient)
class InvitationRemoteClientImpl implements InvitationRemoteClient {
  InvitationRemoteClientImpl(this._client);

  static const _table = 'invitations';
  static const _selectColumns =
      'id, organization_id, email, role, expires_at, accepted_at, created_at';

  final SupabaseClient _client;

  @override
  Future<bool> exists({
    required String organizationId,
    required String email,
  }) async {
    final rows = await _client
        .from(_table)
        .select('id')
        .eq('organization_id', organizationId)
        .eq('email', email.trim().toLowerCase())
        .limit(1);
    return rows.isNotEmpty;
  }

  @override
  Future<List<InvitationDto>> fetchByOrganization({
    required String organizationId,
  }) async {
    final rows = await _client
        .from(_table)
        .select(_selectColumns)
        .eq('organization_id', organizationId)
        .order('created_at', ascending: false);
    return [
      for (final row in rows) InvitationDto.fromJson(row),
    ];
  }
}
