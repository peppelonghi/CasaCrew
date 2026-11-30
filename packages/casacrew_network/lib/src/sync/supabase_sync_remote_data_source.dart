import 'package:supabase_flutter/supabase_flutter.dart';

import 'sync_remote_data_source.dart';
import 'supabase_rejections.dart';

/// Una tabella Supabase sincronizzata. Basta dire come leggere una riga
/// ([fromJson]) e cosa scrivere ([toWrite]): il resto è uguale per tutte.
///
/// La tabella deve avere `id` (uuid generato dal client), `updated_at`
/// aggiornato da trigger a ogni scrittura, `deleted_at` per le cancellazioni
/// e le policy RLS sull'utente.
class SupabaseSyncRemoteDataSource<R extends RemoteRow> implements SyncRemoteDataSource<R> {
  SupabaseSyncRemoteDataSource(
    this._client, {
    required this.table,
    required this.fromJson,
    required this.toWrite,
  });

  final SupabaseClient _client;
  final String table;
  final R Function(Map<String, dynamic> json) fromJson;

  /// I campi da scrivere: `id` compreso, `updated_at` e `updated_by` esclusi
  /// (li decide il server).
  final Map<String, dynamic> Function(R row) toWrite;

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

  /// Una riga mai inviata ([expectedUpdatedAt] `null`) va in upsert, così un
  /// secondo invio dopo una risposta persa non fallisce; una modifica passa
  /// solo se la riga è ancora alla versione scaricata, altrimenti l'update non
  /// tocca righe ed è un [SaveConflict]. Un rifiuto del database è un
  /// [SaveRejected]; ogni altro errore resta un'eccezione.
  @override
  Future<SaveResult<R>> save(R row, {required String? expectedUpdatedAt}) async {
    final Map<String, dynamic>? saved;
    try {
      saved = expectedUpdatedAt == null
          ? await _client.from(table).upsert(toWrite(row)).select().single()
          : await _client
              .from(table)
              .update(toWrite(row))
              .eq(SupabaseSyncColumns.id, row.id)
              .eq(SupabaseSyncColumns.updatedAt, expectedUpdatedAt)
              .select()
              .maybeSingle();
    } on PostgrestException catch (e) {
      final reason = rejectionReasonOrNull(e);
      if (reason == null) rethrow;
      return SaveRejected(reason);
    }
    return saved == null ? SaveConflict<R>() : SavedRow(fromJson(saved));
  }
}

/// Le colonne comuni delle tabelle sincronizzate, lato Supabase.
abstract final class SupabaseSyncColumns {
  static const id = 'id';
  static const updatedAt = 'updated_at';
  static const updatedBy = 'updated_by';
  static const deletedAt = 'deleted_at';
}
