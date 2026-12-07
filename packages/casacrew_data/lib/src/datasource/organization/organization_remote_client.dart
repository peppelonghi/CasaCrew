import 'package:casacrew_network/casacrew_network.dart';
import 'package:injectable/injectable.dart';

/// Remote datasource for `public.organizations` and `public.invitations`.
abstract class OrganizationRemoteClient {
  Future<List<OrganizationDto>> fetchAll();

  Future<void> createInvitation({
    required String organizationId,
    required String email,
  });
}

@LazySingleton(as: OrganizationRemoteClient)
class OrganizationRemoteClientImpl implements OrganizationRemoteClient {
  OrganizationRemoteClientImpl(this._client);

  static const _table = 'organizations';
  static const _selectColumns = 'id, name, slug';
  static const _createInvitationRpc = 'create_invitation';

  final SupabaseClient _client;

  @override
  Future<List<OrganizationDto>> fetchAll() async {
    final rows = await _client
        .from(_table)
        .select(_selectColumns)
        .order('name', ascending: true);
    return [
      for (final row in rows) OrganizationDto.fromJson(row),
    ];
  }

  @override
  Future<void> createInvitation({
    required String organizationId,
    required String email,
  }) async {
    await _client.rpc<String>(
      _createInvitationRpc,
      params: {
        'p_org': organizationId,
        'p_email': email.trim().toLowerCase(),
        'p_role': 'agent',
      },
    );
  }
}
