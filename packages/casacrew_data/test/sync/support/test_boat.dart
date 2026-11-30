import 'package:casacrew_data/casacrew_data.dart';
import 'package:casacrew_local/casacrew_local.dart';
import 'package:casacrew_network/casacrew_network.dart';

/// Tabella di prova dei test del sync: il motore è uguale per tutte, si prova
/// una volta sola su questa.
final class TestBoat with SyncableEntity<TestBoat> {
  const TestBoat(this.id, this.name, {this.capacity = 8, this.deletedAt, this.sync = const SyncMeta()});

  @override
  final String id;
  final String name;
  final int capacity;
  @override
  final String? deletedAt;
  @override
  final SyncMeta sync;

  @override
  TestBoat withSync(SyncMeta sync) => TestBoat(id, name, capacity: capacity, deletedAt: deletedAt, sync: sync);

  TestBoat copyWith({String? name, int? capacity}) =>
      TestBoat(id, name ?? this.name, capacity: capacity ?? this.capacity, deletedAt: deletedAt, sync: sync);
}

final class RemoteTestBoat implements RemoteRow {
  const RemoteTestBoat(this.id, this.name, {this.capacity = 8, this.updatedAt, this.deletedAt});

  @override
  final String id;
  final String name;
  final int capacity;
  @override
  final String? updatedAt;
  final String? deletedAt;

  RemoteTestBoat withVersion(String version) =>
      RemoteTestBoat(id, name, capacity: capacity, updatedAt: version, deletedAt: deletedAt);
}

final class TestBoatMapper implements SyncMapper<TestBoat, RemoteTestBoat> {
  const TestBoatMapper();

  @override
  RemoteTestBoat toRemote(TestBoat entity) => RemoteTestBoat(
        entity.id,
        entity.name,
        capacity: entity.capacity,
        updatedAt: entity.updatedAt,
        deletedAt: entity.deletedAt,
      );

  @override
  TestBoat toEntity(RemoteTestBoat remote) => TestBoat(
        remote.id,
        remote.name,
        capacity: remote.capacity,
        deletedAt: remote.deletedAt,
        sync: SyncMeta(updatedAt: remote.updatedAt),
      );

  @override
  String label(TestBoat entity) => entity.name;

  @override
  List<SyncField<TestBoat>> get fields => [
        SyncField('name', (b) => b.name, (into, from) => into.copyWith(name: from.name)),
        SyncField('capacity', (b) => b.capacity, (into, from) => into.copyWith(capacity: from.capacity)),
        SyncField(
          'deletedAt',
          (b) => b.deletedAt,
          (into, from) => TestBoat(into.id, into.name, capacity: into.capacity, deletedAt: from.deletedAt, sync: into.sync),
        ),
      ];
}

/// Righe locali in memoria, in ordine di nome.
InMemorySyncLocalDataSource<TestBoat> testBoatLocal() => InMemorySyncLocalDataSource<TestBoat>(
      (a, b) {
        final byName = a.name.toLowerCase().compareTo(b.name.toLowerCase());
        return byName != 0 ? byName : a.id.compareTo(b.id);
      },
    );

class OfflineException implements Exception {
  const OfflineException();
}

/// Server finto con stato, come quello vero: una regola violata rifiuta; una
/// riga con versione nota si scrive solo se sul server è ancora a quella
/// versione (altrimenti conflitto); la riga salvata compare nel prossimo
/// scarico, con una nuova versione.
class FakeBoatServer implements SyncRemoteDataSource<RemoteTestBoat> {
  List<RemoteTestBoat> rows = [];
  bool offline = false;
  bool alwaysConflict = false;
  String? Function(RemoteTestBoat row) rejectIf = (_) => null;
  int saveCalls = 0;
  final sent = <RemoteTestBoat>[];
  final expectedVersions = <String?>[];

  void _checkNetwork() {
    if (offline) throw const OfflineException();
  }

  @override
  Future<List<RemoteTestBoat>> fetchAll() async {
    _checkNetwork();
    return rows;
  }

  @override
  Future<RemoteTestBoat?> fetch(String id) async {
    _checkNetwork();
    return rows.where((r) => r.id == id).firstOrNull;
  }

  @override
  Future<SaveResult<RemoteTestBoat>> save(RemoteTestBoat row, {required String? expectedUpdatedAt}) async {
    _checkNetwork();
    saveCalls++;
    final reason = rejectIf(row);
    if (reason != null) return SaveRejected(reason);
    final current = rows.where((r) => r.id == row.id).firstOrNull;
    if (alwaysConflict || (expectedUpdatedAt != null && current?.updatedAt != expectedUpdatedAt)) {
      return const SaveConflict();
    }
    sent.add(row);
    expectedVersions.add(expectedUpdatedAt);
    final stored = row.withVersion('v${sent.length}');
    rows = [...rows.where((r) => r.id != row.id), stored];
    return SavedRow(stored);
  }
}
