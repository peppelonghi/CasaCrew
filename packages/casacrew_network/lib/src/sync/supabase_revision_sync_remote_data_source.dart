import 'package:supabase_flutter/supabase_flutter.dart';

import 'supabase_rejections.dart';
import 'supabase_sync_remote_data_source.dart';
import 'sync_remote_data_source.dart';

/// Una tabella Supabase di Casa Crew sincronizzata: la versione della riga è
/// `revision`, gestita da `app.bump_revision()` (il client manda quella letta;
/// se nel frattempo è cambiata l'update fallisce con `40001`).
///
/// Differenze da [SupabaseSyncRemoteDataSource]:
/// - una riga nuova va in `insert` (l'upsert chiederebbe il permesso di
///   update su colonne come `organization_id`, che il client non ha). Se la
///   risposta si perde e l'invio si ripete, la chiave duplicata vuol dire che
///   la riga c'è già: si rilegge e vale come salvata;
/// - RLS che blocca (es. paywall) = rifiuto [writeNotAllowed], non un errore
///   da riprovare all'infinito.
class SupabaseRevisionSyncRemoteDataSource<R extends RemoteRow> implements SyncRemoteDataSource<R> {
  SupabaseRevisionSyncRemoteDataSource(
    this._client, {
    required this.table,
    required this.fromJson,
    required this.toWrite,
    this.insertExtras,
  });

  /// Rifiuto quando la RLS non lascia scrivere (abbonamento, permessi).
  static const writeNotAllowed = 'write_not_allowed';

  final SupabaseClient _client;
  final String table;
  final R Function(Map<String, dynamic> json) fromJson;

  /// I campi scrivibili dal client, senza `id` e `revision`.
  final Map<String, dynamic> Function(R row) toWrite;

  /// Campi in più solo per l'insert (es. `organization_id`).
  final Future<Map<String, dynamic>> Function()? insertExtras;

  @override
  Future<List<R>> fetchAll() async {
    final rows = await _client.from(table).select();
    return rows.map(fromJson).toList();
  }

  @override
  Future<R?> fetch(String id) async {
    final row = await _client.from(table).select().eq(SupabaseSyncColumns.id, id).maybeSingle();
    return row == null ? null : fromJson(row);
  }

  @override
  Future<SaveResult<R>> save(R row, {required String? expectedUpdatedAt}) async {
    try {
      if (expectedUpdatedAt == null) {
        final extras = insertExtras == null ? const <String, dynamic>{} : await insertExtras!();
        final inserted = await _client
            .from(table)
            .insert({...toWrite(row), ...extras, SupabaseSyncColumns.id: row.id})
            .select()
            .single();
        return SavedRow(fromJson(inserted));
      }
      final rows = await _client
          .from(table)
          .update({...toWrite(row), 'revision': int.parse(expectedUpdatedAt)})
          .eq(SupabaseSyncColumns.id, row.id)
          .select();
      final updated = rows.firstOrNull;
      if (updated != null) return SavedRow(fromJson(updated));
      // Nessuna riga toccata: cancellata davvero sul server (conflitto) o la
      // RLS non lascia scrivere.
      return await fetch(row.id) == null ? SaveConflict<R>() : SaveRejected<R>(writeNotAllowed);
    } on PostgrestException catch (e) {
      if (e.code == '40001') return SaveConflict<R>();
      if (e.code == '42501') return SaveRejected<R>(writeNotAllowed);
      if (e.code == 'PGRST116') {
        return await fetch(row.id) == null ? SaveConflict<R>() : SaveRejected<R>(writeNotAllowed);
      }
      if (e.code == '23505' && expectedUpdatedAt == null) {
        final existing = await fetch(row.id);
        if (existing != null) return SavedRow(existing);
      }
      final reason = rejectionReasonOrNull(e);
      if (reason == null) rethrow;
      return SaveRejected<R>(reason);
    }
  }
}
