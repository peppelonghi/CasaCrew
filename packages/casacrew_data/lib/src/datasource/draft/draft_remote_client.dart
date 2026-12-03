import 'dart:typed_data';

import 'package:casacrew_common/casacrew_common.dart';
import 'package:casacrew_local/casacrew_local.dart' show UserDatabase;
import 'package:casacrew_network/casacrew_network.dart';
import 'package:injectable/injectable.dart';

/// Le bozze social su Supabase (`social_drafts`) e le loro grafiche nello
/// Storage: `media/<org>/personal/<user>/social_drafts/<draftId>_<tag>.jpg`.
abstract class DraftRemoteClient implements SyncRemoteDataSource<DraftDto> {
  /// Carica la grafica della bozza [draftId] e restituisce il percorso nello
  /// Storage. Ricaricare la stessa bozza sovrascrive lo stesso file.
  Future<String> uploadImage(String draftId, Uint8List image);

  /// Scarica dallo Storage la grafica salvata in [path].
  Future<Uint8List> downloadImage(String path);

  /// Rimuove dallo Storage la grafica salvata in [path].
  Future<void> deleteImage(String path);
}

@LazySingleton(as: DraftRemoteClient)
class DraftRemoteClientImpl implements DraftRemoteClient {
  DraftRemoteClientImpl(this._client, this._database);

  static const _socialDrafts = 'social_drafts';
  static const _mediaBucket = 'media';

  final SupabaseClient _client;
  final UserDatabase _database;
  late final _table = SupabaseRevisionSyncRemoteDataSource<DraftDto>(
    _client,
    table: _socialDrafts,
    fromJson: DraftDto.fromJson,
    toWrite: (row) => row.toWrite(),
    insertExtras: () async => {SupabaseColumns.organizationId: await _organizationId()},
  );
  ({String userId, String organizationId})? _membership;

  @override
  Future<List<DraftDto>> fetchAll() {
    _checkAccount();
    return _table.fetchAll();
  }

  @override
  Future<DraftDto?> fetch(String id) {
    _checkAccount();
    return _table.fetch(id);
  }

  @override
  Future<SaveResult<DraftDto>> save(DraftDto row, {required String? expectedUpdatedAt}) {
    _checkAccount();
    return _table.save(row, expectedUpdatedAt: expectedUpdatedAt);
  }

  @override
  Future<String> uploadImage(String draftId, Uint8List image) async {
    _checkAccount();
    final userId = _userId();
    final organizationId = await _organizationId();
    final isPng = image.length > 4 && image[0] == 0x89 && image[1] == 0x50;
    final tag = _imageTag(image);
    final path = '$organizationId/personal/$userId/social_drafts/${draftId}_$tag.${isPng ? 'png' : 'jpg'}';
    // Stesso contenuto -> stesso percorso (upsert); contenuto diverso -> nuovo tag.
    await _client.storage.from(_mediaBucket).uploadBinary(
          path,
          image,
          fileOptions: FileOptions(contentType: isPng ? 'image/png' : 'image/jpeg', upsert: true),
        );
    return path;
  }

  @override
  Future<Uint8List> downloadImage(String path) {
    _checkAccount();
    return _client.storage.from(_mediaBucket).download(path);
  }

  @override
  Future<void> deleteImage(String path) async {
    _checkAccount();
    await _client.storage.from(_mediaBucket).remove([path]);
  }

  /// Tag deterministico dei byte (FNV-1a 32-bit + lunghezza, sicuro anche su Web).
  static String _imageTag(Uint8List bytes) {
    var hash = 0x811c9dc5;
    for (final b in bytes) {
      hash ^= b;
      hash = (hash * 0x01000193) & 0xffffffff;
    }
    return '${hash.toRadixString(16).padLeft(8, '0')}${bytes.length.toRadixString(16)}';
  }

  /// Il database aperto deve essere dell'utente collegato a Supabase: se
  /// sono diversi (cambio utente in corso) non si invia né si scarica niente,
  /// così le modifiche di uno non finiscono a nome dell'altro.
  void _checkAccount() {
    final user = _client.auth.currentUser;
    if (user == null || user.id != _database.userId) throw const AccountChangedException();
  }

  String _userId() {
    final user = _client.auth.currentUser;
    if (user == null) throw const SessionExpiredError();
    return user.id;
  }

  /// L'agenzia dell'utente, letta una volta per sessione.
  Future<String> _organizationId() async {
    final userId = _userId();
    final cached = _membership;
    if (cached != null && cached.userId == userId) return cached.organizationId;
    final row = await _client
        .from(SupabaseTables.memberships)
        .select(SupabaseColumns.organizationId)
        .eq(SupabaseColumns.userId, userId)
        .limit(1)
        .single();
    final organizationId = row[SupabaseColumns.organizationId] as String;
    _membership = (userId: userId, organizationId: organizationId);
    return organizationId;
  }
}

/// L'utente collegato a Supabase non è quello del database aperto: il sync
/// aspetta che `SyncScheduler` apra il database giusto.
class AccountChangedException implements Exception {
  const AccountChangedException();

  @override
  String toString() => 'Account cambiato: sync sospeso finché non si apre il database giusto.';
}
