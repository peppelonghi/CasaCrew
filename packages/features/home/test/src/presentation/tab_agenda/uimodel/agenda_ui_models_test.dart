import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_home/l10n/home_localizations.dart';
import 'package:casacrew_home/src/presentation/tab_agenda/uimodel/agenda_ui_models.dart';
import 'package:casacrew_test_utils/casacrew_test_utils.dart';
import 'package:flutter/material.dart';

Future<void> _inItalian(
  WidgetTester tester,
  void Function(BuildContext context) check,
) => tester.pumpWidget(
  MaterialApp(
    locale: const Locale('it'),
    localizationsDelegates: HomeLocalizations.localizationsDelegates,
    supportedLocales: HomeLocalizations.supportedLocales,
    home: Builder(
      builder: (context) {
        check(context);
        return const SizedBox.shrink();
      },
    ),
  ),
);

class AgendaUiModelsTest extends BaseTest {
  @override
  void tests() {
    testWidgets('groups events into Today, Tomorrow and formatted dates', (
      tester,
    ) async {
      final now = DateTime(2026, 12, 5, 9, 0);
      final events = [
        CalendarEvent(
          id: '1',
          title: 'Visita appartamento',
          start: DateTime(2026, 12, 5, 10, 30),
          end: DateTime(2026, 12, 5, 11, 15),
          location: 'Catania',
          calendarName: 'principale',
        ),
        CalendarEvent(
          id: '2',
          title: 'Scadenza mandato',
          start: DateTime(2026, 12, 6),
          end: DateTime(2026, 12, 7),
          isAllDay: true,
        ),
        CalendarEvent(
          id: '3',
          title: 'Rogito notarile',
          start: DateTime(2026, 12, 10, 16, 0),
          end: DateTime(2026, 12, 10, 17, 0),
        ),
      ];

      final groups = events.toDayGroups(now: now);

      expect(groups, hasLength(3));
      await _inItalian(tester, (context) {
        expect(groups[0].dateLabel.asText(context), 'Oggi');
        expect(groups[0].events.single.timeLabel.asText(context), '10:30 – 11:15');
        expect(groups[0].events.single.subtitle, 'Catania · principale');

        expect(groups[1].dateLabel.asText(context), 'Domani');
        expect(groups[1].events.single.timeLabel.asText(context), 'Tutto il giorno');

        expect(groups[2].dateLabel.asText(context), '10/12/2026');
      });
    });
  }
}

void main() => AgendaUiModelsTest().run();
