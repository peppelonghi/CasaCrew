import 'dart:typed_data';

import 'package:casacrew_network/casacrew_network.dart';
import 'package:injectable/injectable.dart';

/// Client remoto delle firme: tabella `agent_signatures` e bucket `media`.
abstract interface class SignatureRemoteClient implements SyncRemoteDataSource<SignatureDto> {
  String? get currentUserId;

  /// Carica i byte di un media su Storage
  /// (`{org}/personal/{user}/signatures/{section}/{slot}.{ext}`)
  /// e restituisce il percorso nello bucket `media`.
  Future<String> uploadMedia({
    required String section,
    required String slot,
    required String extension,
    required Uint8List bytes,
  });

  /// Scarica i byte di un media dal bucket `media` dato il suo percorso.
  Future<Uint8List> downloadMedia(String path);
}

@LazySingleton(as: SignatureRemoteClient)
class SignatureRemoteClientImpl implements SignatureRemoteClient {
  SignatureRemoteClientImpl(this._client);

  static const _table = 'agent_signatures';
  static const _mediaBucket = 'media';

  final SupabaseClient _client;

  late final SupabaseRevisionSyncRemoteDataSource<SignatureDto> _remote =
      SupabaseRevisionSyncRemoteDataSource<SignatureDto>(
    _client,
    table: _table,
    fromJson: SignatureDto.fromJson,
    toWrite: (row) => row.toWrite(),
  );

  @override
  String? get currentUserId => _client.auth.currentUser?.id;

  @override
  Future<List<SignatureDto>> fetchAll() async {
    _checkAccount();
    return _remote.fetchAll();
  }

  @override
  Future<SignatureDto?> fetch(String id) async {
    _checkAccount();
    return _remote.fetch(id);
  }

  @override
  Future<SaveResult<SignatureDto>> save(
    SignatureDto row, {
    required String? expectedUpdatedAt,
  }) async {
    _checkAccount();
    return _remote.save(row, expectedUpdatedAt: expectedUpdatedAt);
  }

  @override
  Future<String> uploadMedia({
    required String section,
    required String slot,
    required String extension,
    required Uint8List bytes,
  }) async {
    final userId = _userId();
    final orgId = await _organizationId(userId);
    final ext = extension.startsWith('.') ? extension.substring(1) : extension;
    final cleanExt = ext.isEmpty ? 'jpg' : ext;
    final path = '$orgId/personal/$userId/signatures/$section/$slot.$cleanExt';
    await _client.storage.from(_mediaBucket).uploadBinary(
          path,
          bytes,
          fileOptions: const FileOptions(upsert: true),
        );
    return path;
  }

  @override
  Future<Uint8List> downloadMedia(String path) async {
    _checkAccount();
    return _client.storage.from(_mediaBucket).download(path);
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

  Future<String> _organizationId(String userId) async {
    final row = await _client
        .from(SupabaseTables.memberships)
        .select(SupabaseColumns.organizationId)
        .eq(SupabaseColumns.userId, userId)
        .limit(1)
        .single();
    return row[SupabaseColumns.organizationId] as String;
  }
}
