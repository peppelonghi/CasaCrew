import 'package:drift/drift.dart';

import '../database/app_database.dart';
import '../entity/profile_entity.dart';
import '../sync/sync_local_data_source.dart';
import '../sync/sync_meta.dart';

part 'profile_dao.g.dart';

/// Il profilo su Drift, con lo stesso contratto degli altri DAO sincronizzati.
@DriftAccessor(tables: [ProfileTable])
class ProfileDao extends DatabaseAccessor<AppDatabase>
    with _$ProfileDaoMixin
    implements SyncLocalDataSource<ProfileEntity> {
  ProfileDao(super.db);

  @override
  Stream<List<ProfileEntity>> watchAll() => (select(profileTable)
        ..where((t) => t.deletedAt.isNull()))
      .watch()
      .map((rows) => rows.map(_toEntity).toList());

  @override
  Future<List<ProfileEntity>> findAll(Iterable<String> ids) async {
    final rows = await (select(profileTable)
          ..where((t) => t.id.isIn(ids) & t.deletedAt.isNull()))
        .get();
    return rows.map(_toEntity).toList();
  }

  @override
  Future<void> save(ProfileEntity row) =>
      into(profileTable).insertOnConflictUpdate(_toCompanion(row));

  @override
  Future<List<ProfileEntity>> pending() async {
    final rows = await (select(profileTable)..where((t) => t.pending.equals(true))).get();
    return rows.map(_toEntity).toList();
  }

  @override
  Future<void> markSynced(String id, {String? updatedAt, String? base}) =>
      (update(profileTable)..where((t) => t.id.equals(id))).write(ProfileTableCompanion(
        updatedAt: Value(updatedAt),
        syncBase: Value(base),
        pending: const Value(false),
        syncIssue: const Value(null),
        syncIssueReason: const Value(null),
        syncTheirs: const Value(null),
      ));

  @override
  Future<void> remove(String id) => (delete(profileTable)..where((t) => t.id.equals(id))).go();

  @override
  Future<void> mirrorRemote(List<ProfileEntity> rows) => transaction(() async {
        final protectedRows = await (select(profileTable)
              ..where((t) => t.pending.equals(true) | t.syncIssue.isNotNull()))
            .get();
        final protectedIds = {for (final r in protectedRows) r.id};
        for (final row in rows) {
          if (!protectedIds.contains(row.id)) {
            await into(profileTable).insertOnConflictUpdate(_toCompanion(row));
          }
        }
        if (rows.isEmpty) return;
        final incoming = [for (final r in rows) r.id];
        await (delete(profileTable)
              ..where((t) => t.id.isNotIn(incoming) & t.pending.equals(false) & t.syncIssue.isNull()))
            .go();
      });

  ProfileEntity _toEntity(ProfileRow row) => ProfileEntity(
        id: row.id,
        fullName: row.fullName,
        roleTitle: row.roleTitle,
        phone: row.phone,
        contactLine: row.contactLine,
        defaultOrganizationId: row.defaultOrganizationId,
        organizationName: row.organizationName,
        organizationSlug: row.organizationSlug,
        organizationAccentColor: row.organizationAccentColor,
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

  ProfileTableCompanion _toCompanion(ProfileEntity e) => ProfileTableCompanion(
        id: Value(e.id),
        fullName: Value(e.fullName),
        roleTitle: Value(e.roleTitle),
        phone: Value(e.phone),
        contactLine: Value(e.contactLine),
        defaultOrganizationId: Value(e.defaultOrganizationId),
        organizationName: Value(e.organizationName),
        organizationSlug: Value(e.organizationSlug),
        organizationAccentColor: Value(e.organizationAccentColor),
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
