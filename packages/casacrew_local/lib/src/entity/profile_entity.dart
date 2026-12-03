import 'package:drift/drift.dart';

import '../sync/sync_meta.dart';
import '../sync/sync_table_columns.dart';
import '../sync/syncable_entity.dart';

/// Profilo dell'utente corrente su Drift (sincronizzato con `public.profiles`).
@DataClassName('ProfileRow')
class ProfileTable extends Table with SyncTableColumns {
  /// Coincide con `profiles.user_id`.
  TextColumn get id => text()();
  TextColumn get fullName => text().nullable()();
  TextColumn get roleTitle => text().nullable()();
  TextColumn get phone => text().nullable()();
  TextColumn get contactLine => text().nullable()();
  TextColumn get defaultOrganizationId => text().nullable()();
  TextColumn get organizationName => text().nullable()();
  TextColumn get organizationSlug => text().nullable()();
  TextColumn get organizationAccentColor => text().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Un profilo come lo usa il sync.
final class ProfileEntity with SyncableEntity<ProfileEntity> {
  const ProfileEntity({
    required this.id,
    this.fullName,
    this.roleTitle,
    this.phone,
    this.contactLine,
    this.defaultOrganizationId,
    this.organizationName,
    this.organizationSlug,
    this.organizationAccentColor,
    this.deletedAt,
    this.sync = const SyncMeta(),
  });

  @override
  final String id;
  final String? fullName;
  final String? roleTitle;
  final String? phone;
  final String? contactLine;
  final String? defaultOrganizationId;
  final String? organizationName;
  final String? organizationSlug;
  final String? organizationAccentColor;
  @override
  final String? deletedAt;
  @override
  final SyncMeta sync;

  @override
  ProfileEntity withSync(SyncMeta sync) => copyWith(sync: sync);

  ProfileEntity copyWith({
    Object? fullName = _unset,
    Object? roleTitle = _unset,
    Object? phone = _unset,
    Object? contactLine = _unset,
    Object? defaultOrganizationId = _unset,
    Object? organizationName = _unset,
    Object? organizationSlug = _unset,
    Object? organizationAccentColor = _unset,
    SyncMeta? sync,
  }) => ProfileEntity(
    id: id,
    fullName: identical(fullName, _unset) ? this.fullName : fullName as String?,
    roleTitle:
        identical(roleTitle, _unset) ? this.roleTitle : roleTitle as String?,
    phone: identical(phone, _unset) ? this.phone : phone as String?,
    contactLine: identical(contactLine, _unset)
        ? this.contactLine
        : contactLine as String?,
    defaultOrganizationId: identical(defaultOrganizationId, _unset)
        ? this.defaultOrganizationId
        : defaultOrganizationId as String?,
    organizationName: identical(organizationName, _unset)
        ? this.organizationName
        : organizationName as String?,
    organizationSlug: identical(organizationSlug, _unset)
        ? this.organizationSlug
        : organizationSlug as String?,
    organizationAccentColor: identical(organizationAccentColor, _unset)
        ? this.organizationAccentColor
        : organizationAccentColor as String?,
    deletedAt: deletedAt,
    sync: sync ?? this.sync,
  );
}

const Object _unset = Object();
