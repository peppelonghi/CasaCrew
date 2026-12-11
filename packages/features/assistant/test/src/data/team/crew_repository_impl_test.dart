import 'package:casacrew_assistant/src/data/team/crew_repository_impl.dart';
import 'package:casacrew_assistant/src/data/team/crew_local_datasource.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  CrewRepositoryImpl repo() => CrewRepositoryImpl(localDataSource: CrewLocalDataSourceImpl());

  test('parte da Mia, Leo e Nico', () async {
    final crew = (await repo().watchAll().first).dataOrNull!;
    expect(crew.map((m) => m.name), ['Mia', 'Leo', 'Nico']);
  });

  test('save aggiorna il membro con lo stesso ruolo', () async {
    final r = repo();
    final saved = await r.save(
      const CrewMember(role: CrewRole.clients, name: '  Lea ', character: Character.precise),
    );
    expect(saved.isSuccess, isTrue);
    final crew = (await r.watchAll().first).dataOrNull!;
    expect(crew[1].name, 'Lea');
    expect(crew[1].character, Character.precise);
    expect(crew, hasLength(3));
  });

  test('nome vuoto: errore e squadra invariata', () async {
    final r = repo();
    final saved = await r.save(
      const CrewMember(role: CrewRole.clients, name: ' ', character: Character.precise),
    );
    expect(saved.isFailure, isTrue);
    expect((await r.watchAll().first).dataOrNull![1].name, 'Leo');
  });
}
