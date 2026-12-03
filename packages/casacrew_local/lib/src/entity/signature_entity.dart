import 'package:drift/drift.dart';

import '../sync/sync_meta.dart';
import '../sync/sync_table_columns.dart';
import '../sync/syncable_entity.dart';

/// Le firme dell'agente sul dispositivo, una per sezione. Le colonne di sync
/// arrivano da [SyncTableColumns]; `updatedAt` contiene la `revision` del
/// server.
@DataClassName('SignatureRow')
class SignatureTable extends Table with SyncTableColumns {
  TextColumn get id => text()();

  /// `property` (Studio Grafiche) o `topic` (Contenuti social).
  TextColumn get kind => text()();
  TextColumn get name => text().nullable()();
  TextColumn get role => text().nullable()();
  TextColumn get contact => text().nullable()();
  TextColumn get signatureText => text().nullable()();

  /// Come sul server: `demo:…`, il percorso nello Storage, oppure (finché non
  /// è caricato) il riferimento sul dispositivo.
  TextColumn get portraitRef => text().nullable()();
  RealColumn get portraitScale => real().nullable()();
  RealColumn get portraitX => real().nullable()();
  RealColumn get portraitY => real().nullable()();
  TextColumn get logoRef => text().nullable()();
  TextColumn get logoDarkRef => text().nullable()();
  BoolColumn get logoOnDark => boolean().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}

/// Una firma come la usa il sync.
final class SignatureEntity with SyncableEntity<SignatureEntity> {
  const SignatureEntity({
    required this.id,
    required this.kind,
    this.name,
    this.role,
    this.contact,
    this.signatureText,
    this.portraitRef,
    this.portraitScale,
    this.portraitX,
    this.portraitY,
    this.logoRef,
    this.logoDarkRef,
    this.logoOnDark,
    this.deletedAt,
    this.sync = const SyncMeta(),
  });

  @override
  final String id;
  final String kind;
  final String? name;
  final String? role;
  final String? contact;
  final String? signatureText;
  final String? portraitRef;
  final double? portraitScale;
  final double? portraitX;
  final double? portraitY;
  final String? logoRef;
  final String? logoDarkRef;
  final bool? logoOnDark;
  @override
  final String? deletedAt;
  @override
  final SyncMeta sync;

  @override
  SignatureEntity withSync(SyncMeta sync) => copyWith(sync: sync);

  SignatureEntity copyWith({
    String? kind,
    Object? name = _unset,
    Object? role = _unset,
    Object? contact = _unset,
    Object? signatureText = _unset,
    Object? portraitRef = _unset,
    Object? portraitScale = _unset,
    Object? portraitX = _unset,
    Object? portraitY = _unset,
    Object? logoRef = _unset,
    Object? logoDarkRef = _unset,
    Object? logoOnDark = _unset,
    SyncMeta? sync,
  }) => SignatureEntity(
    id: id,
    kind: kind ?? this.kind,
    name: identical(name, _unset) ? this.name : name as String?,
    role: identical(role, _unset) ? this.role : role as String?,
    contact: identical(contact, _unset) ? this.contact : contact as String?,
    signatureText: identical(signatureText, _unset)
        ? this.signatureText
        : signatureText as String?,
    portraitRef: identical(portraitRef, _unset)
        ? this.portraitRef
        : portraitRef as String?,
    portraitScale: identical(portraitScale, _unset)
        ? this.portraitScale
        : portraitScale as double?,
    portraitX: identical(portraitX, _unset)
        ? this.portraitX
        : portraitX as double?,
    portraitY: identical(portraitY, _unset)
        ? this.portraitY
        : portraitY as double?,
    logoRef: identical(logoRef, _unset) ? this.logoRef : logoRef as String?,
    logoDarkRef: identical(logoDarkRef, _unset)
        ? this.logoDarkRef
        : logoDarkRef as String?,
    logoOnDark: identical(logoOnDark, _unset)
        ? this.logoOnDark
        : logoOnDark as bool?,
    deletedAt: deletedAt,
    sync: sync ?? this.sync,
  );
}

const Object _unset = Object();

