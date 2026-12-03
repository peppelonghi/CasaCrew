import 'package:casacrew_network/casacrew_network.dart';
import 'package:injectable/injectable.dart';

/// Client remoto del profilo utente (`public.profiles` + `public.organizations`).
abstract interface class ProfileRemoteClient
    implements SyncRemoteDataSource<ProfileDto> {
  String? get currentUserId;
}

@LazySingleton(as: ProfileRemoteClient)
class ProfileRemoteClientImpl implements ProfileRemoteClient {
  ProfileRemoteClientImpl(this._client);

  static const _table = 'profiles';
  static const _selectColumns =
      '*, organizations(id, name, slug, accent_color)';

  final SupabaseClient _client;

  @override
  String? get currentUserId => _client.auth.currentUser?.id;

  @override
  Future<List<ProfileDto>> fetchAll() async {
    final userId = _userId();
    final row = await _client
        .from(_table)
        .select(_selectColumns)
        .eq('user_id', userId)
        .maybeSingle();
    return row == null ? const [] : [ProfileDto.fromJson(row)];
  }

  @override
  Future<ProfileDto?> fetch(String id) async {
    _checkAccount();
    final row = await _client
        .from(_table)
        .select(_selectColumns)
        .eq('user_id', id)
        .maybeSingle();
    return row == null ? null : ProfileDto.fromJson(row);
  }

  @override
  Future<SaveResult<ProfileDto>> save(
    ProfileDto row, {
    required String? expectedUpdatedAt,
  }) async {
    _checkAccount();
    try {
      if (expectedUpdatedAt == null) {
        final inserted = await _client
            .from(_table)
            .insert({...row.toWrite(), 'user_id': row.userId})
            .select(_selectColumns)
            .single();
        return SavedRow(ProfileDto.fromJson(inserted));
      }
      final updated = await _client
          .from(_table)
          .update(row.toWrite())
          .eq('user_id', row.userId)
          .eq('updated_at', expectedUpdatedAt)
          .select(_selectColumns)
          .maybeSingle();
      if (updated != null) return SavedRow(ProfileDto.fromJson(updated));
      return const SaveConflict<ProfileDto>();
    } on PostgrestException catch (e) {
      if (e.code == '42501') {
        return const SaveRejected<ProfileDto>(
          SupabaseRevisionSyncRemoteDataSource.writeNotAllowed,
        );
      }
      if (e.code == '23505' && expectedUpdatedAt == null) {
        final existing = await fetch(row.userId);
        if (existing != null) return SavedRow(existing);
      }
      rethrow;
    }
  }

  void _checkAccount() {
    if (_client.auth.currentUser == null) {
      throw StateError('Nessuna sessione attiva su Supabase');
    }
  }

  String _userId() {
    final userId = _client.auth.currentUser?.id;
    if (userId == null) {
      throw StateError('Nessuna sessione attiva su Supabase');
    }
    return userId;
  }
}
