import 'package:drift/drift.dart';

/// Le colonne di sync comuni, da aggiungere a ogni tabella Drift
/// sincronizzata:
///
/// ```dart
/// class SocialDrafts extends Table with SyncTableColumns {
///   TextColumn get id => text()();
///   TextColumn get caption => text()();
///   @override
///   Set<Column> get primaryKey => {id};
/// }
/// ```
///
/// La sorgente locale Drift legge e scrive questi campi in un `SyncMeta` e
/// implementa `SyncLocalDataSource` con lo stesso comportamento di
/// `InMemorySyncLocalDataSource` (in particolare `mirrorRemote`).
mixin SyncTableColumns on Table {
  TextColumn get updatedAt => text().nullable()();
  TextColumn get updatedBy => text().nullable()();
  TextColumn get deletedAt => text().nullable()();
  BoolColumn get pending => boolean().withDefault(const Constant(false))();
  TextColumn get syncBase => text().nullable()();
  TextColumn get syncIssue => text().nullable()();
  TextColumn get syncIssueReason => text().nullable()();
  TextColumn get syncTheirs => text().nullable()();
}
