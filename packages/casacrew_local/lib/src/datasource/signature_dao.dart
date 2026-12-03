import 'package:drift/drift.dart';

import '../database/app_database.dart';
import '../entity/signature_entity.dart';
import '../sync/sync_local_data_source.dart';
import '../sync/sync_meta.dart';

part 'signature_dao.g.dart';

/// Le firme su Drift, con lo stesso comportamento di
/// `InMemorySyncLocalDataSource` (quello coperto dai test del sync).
@DriftAccessor(tables: [SignatureTable])
class SignatureDao extends DatabaseAccessor<AppDatabase>
    with _$SignatureDaoMixin
    implements SyncLocalDataSource<SignatureEntity> {
  SignatureDao(super.db);

  @override
  Stream<List<SignatureEntity>> watchAll() => (select(signatureTable)
        ..where((t) => t.deletedAt.isNull())
        ..orderBy([(t) => OrderingTerm.asc(t.kind)]))
      .watch()
      .map((rows) => rows.map(_toEntity).toList());

  @override
  Future<List<SignatureEntity>> findAll(Iterable<String> ids) async {
    final rows = await (select(signatureTable)
          ..where((t) => t.id.isIn(ids) & t.deletedAt.isNull()))
        .get();
    return rows.map(_toEntity).toList();
  }

  @override
  Future<void> save(SignatureEntity row) =>
      into(signatureTable).insertOnConflictUpdate(_toCompanion(row));

  @override
  Future<List<SignatureEntity>> pending() async {
    final rows = await (select(signatureTable)..where((t) => t.pending.equals(true))).get();
    return rows.map(_toEntity).toList();
  }

  @override
  Future<void> markSynced(String id, {String? updatedAt, String? base}) =>
      (update(signatureTable)..where((t) => t.id.equals(id))).write(SignatureTableCompanion(
        updatedAt: Value(updatedAt),
        syncBase: Value(base),
        pending: const Value(false),
        syncIssue: const Value(null),
        syncIssueReason: const Value(null),
        syncTheirs: const Value(null),
      ));

  @override
  Future<void> remove(String id) => (delete(signatureTable)..where((t) => t.id.equals(id))).go();

  /// Le righe protette (in attesa o con un problema) non si toccano; un elenco
  /// vuoto non cancella nulla.
  @override
  Future<void> mirrorRemote(List<SignatureEntity> rows) => transaction(() async {
        final protectedRows = await (select(signatureTable)
              ..where((t) => t.pending.equals(true) | t.syncIssue.isNotNull()))
            .get();
        final protectedIds = {for (final r in protectedRows) r.id};
        for (final row in rows) {
          if (!protectedIds.contains(row.id)) {
            await into(signatureTable).insertOnConflictUpdate(_toCompanion(row));
          }
        }
        if (rows.isEmpty) return;
        final incoming = [for (final r in rows) r.id];
        await (delete(signatureTable)
              ..where((t) => t.id.isNotIn(incoming) & t.pending.equals(false) & t.syncIssue.isNull()))
            .go();
      });

  SignatureEntity _toEntity(SignatureRow row) => SignatureEntity(
        id: row.id,
        kind: row.kind,
        name: row.name,
        role: row.role,
        contact: row.contact,
        signatureText: row.signatureText,
        portraitRef: row.portraitRef,
        portraitScale: row.portraitScale,
        portraitX: row.portraitX,
        portraitY: row.portraitY,
        logoRef: row.logoRef,
        logoDarkRef: row.logoDarkRef,
        logoOnDark: row.logoOnDark,
        deletedAt: row.deletedAt,
        sync: SyncMeta(
          updatedAt: row.updatedAt,
          pending: row.pending,
          base: row.syncBase,
          issue: row.syncIssue,
          issueReason: row.syncIssueReason,
          theirs: row.syncTheirs,
          updatedBy: row.updatedBy,
        ),
      );

  SignatureTableCompanion _toCompanion(SignatureEntity e) => SignatureTableCompanion(
        id: Value(e.id),
        kind: Value(e.kind),
        name: Value(e.name),
        role: Value(e.role),
        contact: Value(e.contact),
        signatureText: Value(e.signatureText),
        portraitRef: Value(e.portraitRef),
        portraitScale: Value(e.portraitScale),
        portraitX: Value(e.portraitX),
        portraitY: Value(e.portraitY),
        logoRef: Value(e.logoRef),
        logoDarkRef: Value(e.logoDarkRef),
        logoOnDark: Value(e.logoOnDark),
        deletedAt: Value(e.deletedAt),
        updatedAt: Value(e.updatedAt),
        updatedBy: Value(e.updatedBy),
        pending: Value(e.pending),
        syncBase: Value(e.syncBase),
        syncIssue: Value(e.syncIssue),
        syncIssueReason: Value(e.syncIssueReason),
        syncTheirs: Value(e.syncTheirs),
      );
}
