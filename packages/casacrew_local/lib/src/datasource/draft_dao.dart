import 'package:drift/drift.dart';

import '../database/app_database.dart';
import '../entity/draft_entity.dart';
import '../sync/sync_local_data_source.dart';
import '../sync/sync_meta.dart';

part 'draft_dao.g.dart';

/// Le bozze social su Drift, con lo stesso comportamento di
/// `InMemorySyncLocalDataSource` (quello coperto dai test del sync).
@DriftAccessor(tables: [DraftTable])
class DraftDao extends DatabaseAccessor<AppDatabase>
    with _$DraftDaoMixin
    implements SyncLocalDataSource<DraftEntity> {
  DraftDao(super.db);

  @override
  Stream<List<DraftEntity>> watchAll() => (select(draftTable)
        ..where((t) => t.deletedAt.isNull())
        ..orderBy([(t) => OrderingTerm.desc(t.editedAt), (t) => OrderingTerm.asc(t.id)]))
      .watch()
      .map((rows) => rows.map(_toEntity).toList());

  @override
  Future<List<DraftEntity>> findAll(Iterable<String> ids) async {
    final rows = await (select(draftTable)..where((t) => t.id.isIn(ids) & t.deletedAt.isNull())).get();
    return rows.map(_toEntity).toList();
  }

  @override
  Future<void> save(DraftEntity row) => into(draftTable).insertOnConflictUpdate(_toCompanion(row));

  @override
  Future<List<DraftEntity>> pending() async {
    final rows = await (select(draftTable)..where((t) => t.pending.equals(true))).get();
    return rows.map(_toEntity).toList();
  }

  @override
  Future<void> markSynced(String id, {String? updatedAt, String? base}) =>
      (update(draftTable)..where((t) => t.id.equals(id))).write(DraftTableCompanion(
        updatedAt: Value(updatedAt),
        syncBase: Value(base),
        pending: const Value(false),
        syncIssue: const Value(null),
        syncIssueReason: const Value(null),
        syncTheirs: const Value(null),
      ));

  @override
  Future<void> remove(String id) => (delete(draftTable)..where((t) => t.id.equals(id))).go();

  /// Le righe protette (in attesa o con un problema) non si toccano; un elenco
  /// vuoto non cancella nulla. La grafica locale resta: dal server non arriva.
  @override
  Future<void> mirrorRemote(List<DraftEntity> rows) => transaction(() async {
        final protectedRows = await (select(draftTable)
              ..where((t) => t.pending.equals(true) | t.syncIssue.isNotNull()))
            .get();
        final protectedIds = {for (final r in protectedRows) r.id};
        for (final row in rows) {
          if (!protectedIds.contains(row.id)) {
            await into(draftTable).insertOnConflictUpdate(_toCompanion(row));
          }
        }
        if (rows.isEmpty) return;
        final incoming = [for (final r in rows) r.id];
        await (delete(draftTable)
              ..where((t) => t.id.isNotIn(incoming) & t.pending.equals(false) & t.syncIssue.isNull()))
            .go();
      });

  DraftEntity _toEntity(DraftRow row) => DraftEntity(
        id: row.id,
        caption: row.caption,
        format: row.format,
        kind: row.kind,
        topic: row.topic,
        body: row.body,
        channels: row.channels.isEmpty ? const [] : row.channels.split(','),
        placement: row.placement,
        imagePath: row.imagePath,
        image: row.image,
        title: row.title,
        contract: row.contract,
        city: row.city,
        area: row.area,
        sqm: row.sqm,
        rooms: row.rooms,
        baths: row.baths,
        price: row.price,
        pricePeriod: row.pricePeriod,
        energyClass: row.energyClass,
        referenceCode: row.referenceCode,
        coverImageUrl: row.coverImageUrl,
        importedSourceUrl: row.importedSourceUrl,
        templateId: row.templateId,
        cropX: row.cropX,
        cropY: row.cropY,
        showPrice: row.showPrice,
        showFacts: row.showFacts,
        postKind: row.postKind,
        openHouseDate: row.openHouseDate,
        openHouseStart: row.openHouseStart,
        openHouseEnd: row.openHouseEnd,
        soldInDays: row.soldInDays,
        brandName: row.brandName,
        brandRole: row.brandRole,
        brandContact: row.brandContact,
        signatureText: row.signatureText,
        portraitUrl: row.portraitUrl,
        portraitScale: row.portraitScale,
        portraitX: row.portraitX,
        portraitY: row.portraitY,
        logoUrl: row.logoUrl,
        logoOnDark: row.logoOnDark,
        editedAt: row.editedAt,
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

  /// Senza grafica (bozza scaricata) la colonna `image` non si scrive: resta
  /// quella già sul dispositivo.
  DraftTableCompanion _toCompanion(DraftEntity e) => DraftTableCompanion(
        id: Value(e.id),
        caption: Value(e.caption),
        channels: Value(e.channels.join(',')),
        format: Value(e.format),
        kind: Value(e.kind),
        topic: Value(e.topic),
        body: Value(e.body),
        placement: Value(e.placement),
        imagePath: Value(e.imagePath),
        image: e.image == null ? const Value.absent() : Value(e.image),
        title: Value(e.title),
        contract: Value(e.contract),
        city: Value(e.city),
        area: Value(e.area),
        sqm: Value(e.sqm),
        rooms: Value(e.rooms),
        baths: Value(e.baths),
        price: Value(e.price),
        pricePeriod: Value(e.pricePeriod),
        energyClass: Value(e.energyClass),
        referenceCode: Value(e.referenceCode),
        coverImageUrl: Value(e.coverImageUrl),
        importedSourceUrl: Value(e.importedSourceUrl),
        templateId: Value(e.templateId),
        cropX: Value(e.cropX),
        cropY: Value(e.cropY),
        showPrice: Value(e.showPrice),
        showFacts: Value(e.showFacts),
        postKind: Value(e.postKind),
        openHouseDate: Value(e.openHouseDate),
        openHouseStart: Value(e.openHouseStart),
        openHouseEnd: Value(e.openHouseEnd),
        soldInDays: Value(e.soldInDays),
        brandName: Value(e.brandName),
        brandRole: Value(e.brandRole),
        brandContact: Value(e.brandContact),
        signatureText: Value(e.signatureText),
        portraitUrl: Value(e.portraitUrl),
        portraitScale: Value(e.portraitScale),
        portraitX: Value(e.portraitX),
        portraitY: Value(e.portraitY),
        logoUrl: Value(e.logoUrl),
        logoOnDark: Value(e.logoOnDark),
        editedAt: Value(e.editedAt),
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
