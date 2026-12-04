import 'package:casacrew_data/casacrew_data.dart';
import 'package:casacrew_network/casacrew_network.dart';
import 'package:casacrew_test_utils/casacrew_test_utils.dart';

import 'support/test_boat.dart';

class ThreeWayMergeTest extends BaseTest {
  final fields = const TestBoatMapper().fields;
  final base = const TestBoat('1', 'R6');

  String baseJson([TestBoat? row]) => syncFieldsToJson(fields, row ?? base);

  @override
  void setUpEach() {}

  @override
  void tests() {
    group('threeWayMerge', () {
      test('campi diversi cambiati da me e dal collega si uniscono', () {
        final result = threeWayMerge(
          fields,
          baseJson(),
          mine: base.copyWith(name: 'R6 mio'),
          theirs: base.copyWith(capacity: 10),
        );

        final merged = (result as Merged<TestBoat>).row;
        expect(merged.name, 'R6 mio');
        expect(merged.capacity, 10);
      });

      test('lo stesso campo cambiato da entrambi è un conflitto', () {
        final result = threeWayMerge(
          fields,
          baseJson(),
          mine: base.copyWith(name: 'R6 mio'),
          theirs: base.copyWith(name: 'R6 del collega'),
        );

        expect((result as Conflicting<TestBoat>).fields, ['name']);
      });

      test('lo stesso valore scritto da entrambi non è un conflitto', () {
        final result = threeWayMerge(
          fields,
          baseJson(),
          mine: base.copyWith(name: 'R6 nuovo'),
          theirs: base.copyWith(name: 'R6 nuovo'),
        );

        expect(result, isA<Merged<TestBoat>>());
      });

      test(
        'senza base o con base illeggibile ogni differenza è un conflitto',
        () {
          for (final missing in [null, 'non json']) {
            final result = threeWayMerge(
              fields,
              missing,
              mine: base.copyWith(name: 'R6 mio'),
              theirs: base.copyWith(capacity: 10),
            );

            expect((result as Conflicting<TestBoat>).fields, [
              'name',
              'capacity',
            ]);
          }
        },
      );
    });

    group('rejectionReason', () {
      test('prende il nome del vincolo violato', () {
        expect(
          rejectionReason(
            'new row violates check constraint "social_draft_caption_length"',
          ),
          'social_draft_caption_length',
        );
      });

      test('senza vincolo prende la prima riga (codice del trigger)', () {
        expect(
          rejectionReason('social_draft_limit\nCONTEXT: PL/pgSQL function'),
          'social_draft_limit',
        );
      });
    });

    group('syncIssuesMessage', () {
      test('elenca rifiuti e conflitti', () {
        final message = syncIssuesMessage(
          const SyncIssuesException(
            conflicts: ['Villa al mare'],
            rejections: [Rejection('Attico', 'social_draft_limit')],
          ),
          reasonText: (reason) => reason == 'social_draft_limit'
              ? 'hai raggiunto il limite di bozze'
              : null,
        );

        expect(
          message,
          'Non accettato dal server: Attico (hai raggiunto il limite di bozze). '
          'Cambiato anche da qualcun altro: Villa al mare. '
          'Le tue modifiche sono conservate: vanno sistemate.',
        );
      });
    });
  }
}

void main() => ThreeWayMergeTest().run();
