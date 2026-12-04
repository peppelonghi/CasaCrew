import 'package:casacrew_data/casacrew_data.dart';
import 'package:casacrew_local/casacrew_local.dart';
import 'package:casacrew_test_utils/casacrew_test_utils.dart';

import 'support/test_boat.dart';

const r6Id = 'b0a1c2d3-1111-4a00-8000-000000000006';
const r7Id = 'b0a1c2d3-1111-4a00-8000-000000000007';
const r8Id = 'b0a1c2d3-1111-4a00-8000-000000000008';
const oldId = 'b0a1c2d3-1111-4a00-8000-000000000099';

/// Il comportamento del motore di sync, provato su una tabella di prova.
class LocalFirstSyncTest extends BaseTest {
  late FakeBoatServer server;
  late InMemorySyncLocalDataSource<TestBoat> local;
  late LocalFirstSync<TestBoat, RemoteTestBoat> sync;

  static const r6 = TestBoat(r6Id, 'R6', capacity: 6);
  static const r7 = TestBoat(r7Id, 'R7', capacity: 7);

  RemoteTestBoat remote(
    String id,
    String name, {
    String? version = 'v1',
    String? deletedAt,
    int capacity = 8,
  }) => RemoteTestBoat(
    id,
    name,
    capacity: capacity,
    updatedAt: version,
    deletedAt: deletedAt,
  );

  Future<List<String>> names() async =>
      (await sync.watchAll().first).map((b) => b.name).toList();

  Future<TestBoat> found(String id) async => (await sync.find(id))!;

  /// R6 scaricato dal server (versione v1, 8 posti), poi modificato offline:
  /// resta `pending` in locale.
  Future<void> r6EditedOffline([String name = 'R6 mio']) async {
    server.rows = [remote(r6Id, 'R6')];
    await sync.refresh();
    server.offline = true;
    await sync.save((await found(r6Id)).copyWith(name: name));
    server.offline = false;
  }

  @override
  void setUpEach() {
    server = FakeBoatServer();
    local = testBoatLocal();
    sync = LocalFirstSync(local, server, const TestBoatMapper());
  }

  @override
  void tests() {
    test('il salvataggio va in locale e parte subito', () async {
      await sync.save(r6);

      expect(await names(), ['R6']);
      expect(server.sent.map((b) => b.name), ['R6']);
      expect(await local.pending(), isEmpty);
      expect((await found(r6Id)).updatedAt, 'v1');
    });

    test('senza rete il salvataggio resta pending e non fallisce', () async {
      server.offline = true;

      await sync.save(r6);

      expect(await names(), ['R6']);
      expect((await local.pending()).map((b) => b.name), ['R6']);
    });

    test(
      'refresh invia i pending, poi scarica e nasconde i cancellati',
      () async {
        server.offline = true;
        await sync.save(r6);
        server.offline = false;
        server.rows = [
          remote(r7Id, 'R7 Tourer'),
          remote(oldId, 'Vecchio', deletedAt: '2026-11-01T10:00:00Z'),
        ];

        await sync.refresh();

        expect(server.sent.map((b) => b.name), ['R6']);
        expect(await local.pending(), isEmpty);
        expect(await names(), ['R6', 'R7 Tourer']);
      },
    );

    test(
      'lo scarico non sovrascrive una modifica locale non ancora inviata',
      () async {
        server.offline = true;
        await sync.save(r6);

        await local.mirrorRemote([
          r6.copyWith(name: 'Nome vecchio dal server'),
        ]);

        expect(await names(), ['R6']);
      },
    );

    test(
      'la seconda modifica parte con la versione restituita dalla prima',
      () async {
        await sync.save(r6);
        await sync.save(r6.copyWith(name: 'R6 bis'));

        expect(server.expectedVersions, [null, 'v1']);
        expect(await names(), ['R6 bis']);
      },
    );

    test('lo scarico tiene la copia del server come syncBase', () async {
      server.rows = [remote(r7Id, 'R7 Tourer')];

      await sync.refresh();

      expect((await found(r7Id)).syncBase, contains('"name":"R7 Tourer"'));
    });

    test('la riga salvata tiene la copia del server come syncBase', () async {
      await sync.save(r6);

      expect((await found(r6Id)).syncBase, contains('"name":"R6"'));
    });

    test('un conflitto su campi diversi si unisce e si reinvia', () async {
      await r6EditedOffline('R6 mio');
      server.rows = [
        remote(r6Id, 'R6', capacity: 10, version: 'v2'),
      ]; // il collega cambia i posti

      await sync.refresh();

      expect(server.sent.single.name, 'R6 mio');
      expect(server.sent.single.capacity, 10);
      expect(server.expectedVersions, ['v2']);
      final row = await found(r6Id);
      expect(row.name, 'R6 mio');
      expect(row.capacity, 10);
      expect(row.pending, isFalse);
      expect(row.syncIssue, isNull);
    });

    test(
      'un conflitto sullo stesso campo tiene la mia modifica e segna la riga',
      () async {
        await r6EditedOffline('R6 mio');
        server.rows = [remote(r6Id, 'R6 del collega', version: 'v2')];

        final error = await expectSyncIssues(sync.refresh());

        expect(error.conflicts, ['R6 mio']);
        expect(error.rejections, isEmpty);
        final row = await found(r6Id);
        expect(
          row.name,
          'R6 mio',
        ); // la modifica dell'utente non si perde, nemmeno dopo lo scarico
        expect(row.syncIssue, SyncIssueCode.conflict);
        expect(row.syncTheirs, contains('"name":"R6 del collega"'));
        expect(await local.pending(), isEmpty);
        expect(server.sent, isEmpty);
      },
    );

    test(
      'un salvataggio in conflitto sullo stesso campo fallisce e tiene la mia modifica',
      () async {
        server.rows = [remote(r6Id, 'R6')];
        await sync.refresh();
        server.rows = [
          remote(r6Id, 'R6 del collega', version: 'v2'),
        ]; // cambia dopo il mio scarico

        await expectSyncIssues(
          sync.save((await found(r6Id)).copyWith(name: 'R6 mio')),
        );

        expect(await names(), ['R6 mio']);
        expect((await found(r6Id)).syncIssue, SyncIssueCode.conflict);
      },
    );

    test('senza base ogni differenza è un conflitto', () async {
      server.offline = true;
      await sync.save(r6); // mai scaricata: nessuna base
      server.offline = false;
      server.rows = [remote(r6Id, 'R6 del collega', version: 'v2')];
      final row = await found(r6Id);
      await local.save(
        row.withSync(row.sync.copyWith(updatedAt: 'v1')),
      ); // come se il server l'avesse già

      await expectSyncIssues(sync.refresh());

      expect((await found(r6Id)).syncIssue, SyncIssueCode.conflict);
    });

    test(
      "l'unione si ferma dopo tre tentativi e lascia la riga pending",
      () async {
        await r6EditedOffline('R6 mio');
        server.rows = [remote(r6Id, 'R6', capacity: 10, version: 'v2')];
        server.alwaysConflict = true; // il server cambia di continuo
        server.saveCalls = 0;

        await sync.refresh(); // non lancia: la riga riparte al prossimo refresh

        expect(server.saveCalls, 3);
        expect((await local.pending()).map((b) => b.name), ['R6 mio']);
      },
    );

    test('una riga rifiutata tiene la mia modifica con il motivo', () async {
      server.rejectIf = (_) => 'boat_capacity';

      final error = await expectSyncIssues(sync.save(r6));

      expect(error.rejections, [const Rejection('R6', 'boat_capacity')]);
      final row = await found(r6Id);
      expect(row.name, 'R6');
      expect(row.syncIssue, SyncIssueCode.rejected);
      expect(row.syncIssueReason, 'boat_capacity');
      expect(await local.pending(), isEmpty);
    });

    test(
      'modificare una riga rifiutata azzera il problema e la reinvia',
      () async {
        server.rejectIf = (_) => 'boat_capacity';
        await expectSyncIssues(sync.save(r6));
        server.rejectIf = (_) => null;

        await sync.save(r6.copyWith(name: 'R6 corretto'));

        expect(server.sent.map((b) => b.name), ['R6 corretto']);
        expect((await found(r6Id)).syncIssue, isNull);
      },
    );

    test('una riga rifiutata non blocca le altre', () async {
      server.offline = true;
      await sync.save(r6);
      await sync.save(r7);
      server.offline = false;
      server.rejectIf = (row) => row.name == 'R6' ? 'boat_capacity' : null;

      await expectSyncIssues(sync.refresh());

      expect(server.sent.map((b) => b.name), ['R7']);
      expect((await found(r6Id)).syncIssue, SyncIssueCode.rejected);
    });

    test('una riga cancellata sul server sparisce in locale', () async {
      server.rows = [remote(r7Id, 'R7'), remote(r8Id, 'R8')];
      await sync.refresh();
      expect(await names(), ['R7', 'R8']);

      server.rows = [remote(r8Id, 'R8')];
      await sync.refresh();

      expect(await names(), ['R8']);
    });

    test('un elenco vuoto dal server non svuota il locale', () async {
      server.rows = [remote(r7Id, 'R7')];
      await sync.refresh();

      server.rows =
          []; // es. accesso rifiutato: il server risponde con zero righe
      await sync.refresh();

      expect(await names(), ['R7']);
    });

    test(
      'una riga pending sopravvive se il server non ce l\'ha ancora',
      () async {
        server.offline = true;
        await sync.save(r6);

        await local.mirrorRemote([
          const TestBoatMapper().toEntity(remote(r7Id, 'R7')),
        ]);

        expect(await names(), ['R6', 'R7']);
      },
    );

    test(
      'se il refresh fallisce i dati locali restano e l\'errore arriva',
      () async {
        await sync.save(r6);
        server.offline = true;

        await expectLater(sync.refresh(), throwsA(isA<OfflineException>()));

        expect(await names(), ['R6']);
      },
    );

    test('find restituisce la riga locale', () async {
      await sync.save(r6);

      expect((await sync.find(r6Id))?.name, 'R6');
      expect(await sync.find(oldId), isNull);
    });
  }

  /// Attende [future], che deve fallire con [SyncIssuesException], e la
  /// restituisce.
  Future<SyncIssuesException> expectSyncIssues(Future<void> future) async {
    try {
      await future;
    } on SyncIssuesException catch (e) {
      return e;
    }
    fail('Attesa una SyncIssuesException');
  }
}

void main() => LocalFirstSyncTest().run();
