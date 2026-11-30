import 'package:casacrew_local/casacrew_local.dart';
import 'package:casacrew_test_utils/casacrew_test_utils.dart';
import 'package:drift/native.dart';

/// Un database per utente: chi entra dopo non vede i dati di chi è uscito.
class UserDatabaseTest extends BaseTest {
  late UserDatabase database;
  late UserScopedLocalDataSource<DraftEntity> drafts;

  static const draft = DraftEntity(id: 'd1', caption: 'Villa di Mario', format: 'verticale');

  Future<List<String>> captions() async => (await drafts.watchAll().first).map((d) => d.caption).toList();

  @override
  void setUpEach() {
    database = UserDatabase(open: (_) => AppDatabase(NativeDatabase.memory()));
    drafts = UserScopedLocalDataSource(database, (db) => db.draftDao);
  }

  @override
  Future<void> tearDownEach() async {
    await database.close();
    await super.tearDownEach();
  }

  @override
  void tests() {
    test('ogni utente vede solo il suo database', () async {
      await database.open('mario');
      await drafts.save(draft);
      expect(await captions(), ['Villa di Mario']);

      await database.open('luca');

      expect(await captions(), isEmpty);
      expect(await drafts.pending(), isEmpty);
    });

    test("l'elenco osservato passa da solo al nuovo utente", () async {
      await database.open('mario');
      await drafts.save(draft);
      final seen = <List<String>>[];
      final subscription = drafts.watchAll().listen((rows) => seen.add(rows.map((d) => d.caption).toList()));
      await pump();

      await database.open('luca');
      await pump();
      await subscription.cancel();

      expect(seen.first, ['Villa di Mario']);
      expect(seen.last, isEmpty);
    });

    test('senza utente collegato non si scrive e si legge un elenco vuoto', () async {
      expect(await captions(), isEmpty);
      expect(await drafts.pending(), isEmpty);
      await expectLater(drafts.save(draft), throwsA(isA<NoUserDatabaseException>()));
    });
  }
}

void main() => UserDatabaseTest().run();
