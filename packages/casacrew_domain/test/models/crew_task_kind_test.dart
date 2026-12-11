import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('CrewTaskKind.of', () {
    test('Marketing ha due attività, Clienti e Visite tre', () {
      expect(CrewTaskKind.of(CrewRole.marketing), [
        CrewTaskKind.listing,
        CrewTaskKind.reelScript,
      ]);
      expect(CrewTaskKind.of(CrewRole.clients), hasLength(3));
      expect(CrewTaskKind.of(CrewRole.visits), hasLength(3));
    });

    test('la didascalia del post non è un\'attività del Team', () {
      expect(CrewTaskKind.socialPost.inTeam, isFalse);
      expect(CrewTaskKind.of(CrewRole.marketing), isNot(contains(CrewTaskKind.socialPost)));
    });

    test('le attività dei clienti, in ordine', () {
      expect(CrewTaskKind.of(CrewRole.clients), [
        CrewTaskKind.firstReply,
        CrewTaskKind.afterVisit,
        CrewTaskKind.priceRequest,
      ]);
    });
  });
}
