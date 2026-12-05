import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_home/l10n/home_localizations.dart';
import 'package:casacrew_home/src/presentation/tab_recent/uimodel/recent_state.dart';
import 'package:casacrew_home/src/presentation/tab_recent/uimodel/recent_ui_models.dart';
import 'package:casacrew_test_utils/casacrew_test_utils.dart';
import 'package:flutter/material.dart';

const _draft = Draft(
  id: '1',
  caption: '',
  format: DraftFormat.vertical,
  subject: TopicSubject(title: 'Villa indipendente'),
);

/// Resolves localized texts in Italian and hands them to [check].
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

class RecentUiModelsTest extends BaseTest {
  @override
  void tests() {
    testWidgets('property without title or caption uses localized fallbacks', (
      tester,
    ) async {
      const draft = Draft(
        id: '1',
        caption: ' ',
        format: DraftFormat.vertical,
        subject: PropertySubject(),
      );
      final ui = draft.toRecentUiModel();
      await tester.pumpWidget(
        MaterialApp(
          locale: const Locale('it'),
          localizationsDelegates: HomeLocalizations.localizationsDelegates,
          supportedLocales: HomeLocalizations.supportedLocales,
          home: Builder(
            builder: (context) {
              expect(
                ui.title.asText(context),
                'La tua prossima grafica immobiliare',
              );
              expect(ui.meta.asText(context), 'Post verticale');
              return const SizedBox.shrink();
            },
          ),
        ),
      );
    });

    testWidgets('topic with title and date keeps draft data', (tester) async {
      final draft = Draft(
        id: '2',
        caption: 'Testo del post',
        format: DraftFormat.square,
        subject: const TopicSubject(title: 'Consigli per la casa'),
        channels: const {DraftChannel.instagram, DraftChannel.facebook},
        editedAt: DateTime(2026, 12, 2),
      );
      final ui = RecentData(
        works: RecentWorksState(status: RecentStatus.list, featured: draft),
      ).featuredUi!;
      expect(ui.draft, same(draft));
      expect(ui.date, '02/12/2026');
      expect(ui.thumbnail, isNull);
      await tester.pumpWidget(
        MaterialApp(
          locale: const Locale('en'),
          localizationsDelegates: HomeLocalizations.localizationsDelegates,
          supportedLocales: HomeLocalizations.supportedLocales,
          home: Builder(
            builder: (context) {
              expect(ui.title.asText(context), 'Consigli per la casa');
              expect(
                ui.meta.asText(context),
                'Instagram · Facebook Page · Square post',
              );
              return const SizedBox.shrink();
            },
          ),
        ),
      );
    });
    testWidgets('loading maps to a loading state with its message', (
      tester,
    ) async {
      final ui = const RecentData().worksUi as RecentWorksStateUiModel;
      expect(ui.kind, CrewStateKind.loading);
      expect(ui.retryLabel, isNull);
      await _inItalian(tester, (context) {
        expect(ui.message.asText(context), 'Recupero i tuoi lavori…');
      });
    });

    testWidgets('empty maps to an empty state without retry', (tester) async {
      final ui =
          const RecentData(
                works: RecentWorksState(status: RecentStatus.empty),
              ).worksUi
              as RecentWorksStateUiModel;
      expect(ui.kind, CrewStateKind.empty);
      expect(ui.retryLabel, isNull);
      await _inItalian(tester, (context) {
        expect(
          ui.message.asText(context),
          'Nessun lavoro recente. Salva una bozza dallo Studio o dai '
          'Contenuti social e la ritrovi qui.',
        );
      });
    });

    testWidgets('error without works maps to an error state with retry', (
      tester,
    ) async {
      final ui =
          const RecentData(
                works: RecentWorksState(status: RecentStatus.error),
              ).worksUi
              as RecentWorksStateUiModel;
      expect(ui.kind, CrewStateKind.error);
      await _inItalian(tester, (context) {
        expect(ui.message.asText(context), 'Non riesco a recuperare i lavori.');
        expect(ui.retryLabel!.asText(context), 'Riprova');
      });
    });

    testWidgets('error with cached works keeps the grid and adds a notice', (
      tester,
    ) async {
      final ui =
          const RecentData(
                works: RecentWorksState(
                  status: RecentStatus.error,
                  featured: _draft,
                  others: [_draft],
                ),
              ).worksUi
              as RecentWorksListUiModel;
      expect(ui.featured!.draft, same(_draft));
      expect(ui.others, hasLength(1));
      await _inItalian(tester, (context) {
        expect(ui.notice!.asText(context), 'Non riesco a recuperare i lavori.');
      });
    });

    test('list maps to the grid without notice', () {
      final ui =
          const RecentData(
                works: RecentWorksState(
                  status: RecentStatus.list,
                  featured: _draft,
                ),
              ).worksUi
              as RecentWorksListUiModel;
      expect(ui.featured!.draft, same(_draft));
      expect(ui.others, isEmpty);
      expect(ui.notice, isNull);
    });

    testWidgets('every draft kind has a chooser label and icon', (
      tester,
    ) async {
      expect(DraftKind.property.newWorkIcon, Icons.photo_outlined);
      expect(DraftKind.topic.newWorkIcon, Icons.edit_note_outlined);
      await _inItalian(tester, (context) {
        expect(
          DraftKind.property.newWorkLabel.asText(context),
          'Una grafica immobiliare',
        );
        expect(
          DraftKind.topic.newWorkLabel.asText(context),
          'Un contenuto social',
        );
      });
    });

    testWidgets('connected agenda formats CalendarEvent into UI labels', (
      tester,
    ) async {
      final state = RecentAgendaState(
        status: RecentAgendaStatus.connected,
        nextEvent: CalendarEvent(
          id: 'ev-1',
          title: 'Visita',
          start: DateTime(2026, 12, 4, 15, 30),
          end: DateTime(2026, 12, 4, 16, 15),
          location: 'Catania',
          calendarName: 'principale',
        ),
      );
      final ui = state.agendaUi;

      expect(ui.dateLabel, '04/12/2026');
      expect(ui.sourceLabel, 'Google Calendar · principale');
      await _inItalian(tester, (context) {
        expect(ui.title!.asText(context), '15:30 · Visita');
        expect(ui.message.asText(context), '15:30 – 16:15 · Catania');
      });
    });
  }
}

void main() => RecentUiModelsTest().run();
