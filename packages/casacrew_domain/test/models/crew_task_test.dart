import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:flutter_test/flutter_test.dart';

const _home = PropertySubject(title: 'Trilocale con terrazzo', city: 'Catania');

void main() {
  group('CrewTaskKind.of', () {
    test('ogni ruolo ha tre attività', () {
      for (final role in CrewRole.values) {
        expect(CrewTaskKind.of(role), hasLength(3));
      }
    });

    test('le attività dei clienti, in ordine', () {
      expect(CrewTaskKind.of(CrewRole.clients), [
        CrewTaskKind.firstReply,
        CrewTaskKind.afterVisit,
        CrewTaskKind.priceRequest,
      ]);
    });
  });

  group('CrewTask', () {
    test('ogni comando dichiara il suo tipo', () {
      const tasks = <CrewTask>[
        ListingTask(draftId: 'd1', property: _home, tone: Character.brilliant),
        SocialPostTask(draftId: 'd1', property: _home, tone: Character.brilliant),
        ReelScriptTask(draftId: 'd1', property: _home, tone: Character.brilliant),
        FirstReplyTask(draftId: 'd1', property: _home, tone: Character.empathetic, clientName: 'Russo'),
        AfterVisitTask(draftId: 'd1', property: _home, tone: Character.empathetic, clientName: 'Russo'),
        PriceRequestTask(draftId: 'd1', property: _home, tone: Character.empathetic, clientName: 'Russo'),
        VisitSheetTask(draftId: 'd1', property: _home, tone: Character.precise),
        PitchTask(draftId: 'd1', property: _home, tone: Character.precise),
        BuyerQuestionsTask(draftId: 'd1', property: _home, tone: Character.precise, clientName: 'Russo'),
      ];
      expect(tasks.map((t) => t.kind).toSet(), CrewTaskKind.values.toSet());
    });

    test('il nome del cliente conta nel confronto', () {
      const a = FirstReplyTask(draftId: 'd1', property: _home, tone: Character.precise, clientName: 'Russo');
      const b = FirstReplyTask(draftId: 'd1', property: _home, tone: Character.precise, clientName: 'Greco');
      expect(a, isNot(b));
    });

    test('stesso immobile e tono, tipo diverso: comandi diversi', () {
      const a = ListingTask(draftId: 'd1', property: _home, tone: Character.precise);
      const b = PitchTask(draftId: 'd1', property: _home, tone: Character.precise);
      expect(a, isNot(b));
    });
  });

  group('CrewTask.of', () {
    test('crea il comando del tipo chiesto', () {
      for (final kind in CrewTaskKind.values) {
        final task = CrewTask.of(kind, draftId: 'd1', property: _home, tone: Character.precise, clientName: 'Russo');
        expect(task.kind, kind);
      }
    });

    test('needsClient coincide con ClientTask', () {
      for (final kind in CrewTaskKind.values) {
        final task = CrewTask.of(kind, draftId: 'd1', property: _home, tone: Character.precise);
        expect(task is ClientTask, kind.needsClient, reason: kind.name);
      }
    });
  });

  test('copyWith non cambia il ruolo', () {
    const leo = CrewMember(role: CrewRole.clients, name: 'Leo', character: Character.empathetic);
    final edited = leo.copyWith(name: 'Lea', character: Character.precise);
    expect(edited.role, CrewRole.clients);
    expect(edited.name, 'Lea');
    expect(edited.character, Character.precise);
  });
}
