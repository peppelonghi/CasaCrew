import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_home/l10n/home_localizations.dart';
import 'package:casacrew_home/src/presentation/tab_agenda/event/agenda_event.dart';
import 'package:casacrew_home/src/presentation/tab_agenda/screen/layouts/agenda_compact_layout.dart';
import 'package:casacrew_home/src/presentation/tab_agenda/screen/layouts/agenda_expanded_layout.dart';
import 'package:casacrew_home/src/presentation/tab_agenda/uimodel/agenda_state.dart';
import 'package:casacrew_test_utils/casacrew_test_utils.dart';
import 'package:flutter/material.dart';

class AgendaScreenTest extends BaseTest {
  Future<void> _pumpLayout(
    WidgetTester tester, {
    required Size size,
    required Widget layout,
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.dark,
        locale: const Locale('it'),
        localizationsDelegates: HomeLocalizations.localizationsDelegates,
        supportedLocales: HomeLocalizations.supportedLocales,
        home: Scaffold(body: layout),
      ),
    );
    await tester.pump();
  }

  @override
  void tests() {
    testWidgets('disconnected state renders connect CTA across layouts', (
      tester,
    ) async {
      const data = AgendaData(status: AgendaStatus.disconnected);
      for (final (size, layout) in [
        (const Size(390, 844), AgendaCompactLayout(data: data, onIntent: (_) {})),
        (const Size(844, 390), AgendaExpandedLayout(data: data, onIntent: (_) {})),
        (const Size(768, 1024), AgendaExpandedLayout(data: data, onIntent: (_) {})),
        (const Size(1280, 800), AgendaExpandedLayout(data: data, onIntent: (_) {})),
      ]) {
        await _pumpLayout(tester, size: size, layout: layout);
        expect(find.text('Collega il tuo calendario'), findsOneWidget);
        expect(find.text('Collega calendario'), findsOneWidget);
      }
    });

    testWidgets('loaded state renders day groups in compact and expanded layouts', (
      tester,
    ) async {
      final data = AgendaData(
        status: AgendaStatus.loaded,
        events: [
          CalendarEvent(
            id: 'ev-1',
            title: 'Visita Villa',
            start: DateTime(2026, 12, 5, 10, 0),
            end: DateTime(2026, 12, 5, 11, 0),
            location: 'Catania',
          ),
          CalendarEvent(
            id: 'ev-2',
            title: 'Rogito',
            start: DateTime(2026, 12, 6, 15, 0),
            end: DateTime(2026, 12, 6, 16, 0),
          ),
          CalendarEvent(
            id: 'ev-3',
            title: 'Appuntamento con titolo molto lungo per verificare il wrapping su mobile',
            start: DateTime(2026, 12, 7, 9, 0),
            end: DateTime(2026, 12, 7, 10, 0),
          ),
        ],
      );

      for (final (size, layout) in [
        (const Size(390, 844), AgendaCompactLayout(data: data, onIntent: (_) {})),
        (const Size(844, 390), AgendaExpandedLayout(data: data, onIntent: (_) {})),
        (const Size(768, 1024), AgendaExpandedLayout(data: data, onIntent: (_) {})),
        (const Size(1280, 800), AgendaExpandedLayout(data: data, onIntent: (_) {})),
      ]) {
        await _pumpLayout(tester, size: size, layout: layout);
        expect(find.text('Visita Villa'), findsOneWidget);
        expect(find.text('Rogito'), findsOneWidget);
        expect(find.text('Scollega calendario'), findsOneWidget);
      }
    });

    testWidgets('error state renders retry button and dispatches refresh', (
      tester,
    ) async {
      AgendaIntent? dispatched;
      await _pumpLayout(
        tester,
        size: const Size(390, 844),
        layout: AgendaCompactLayout(
          data: const AgendaData(status: AgendaStatus.error),
          onIntent: (intent) => dispatched = intent,
        ),
      );

      await tester.tap(find.text('Riprova'));
      expect(dispatched, isA<AgendaRefreshRequested>());
    });
  }
}

void main() => AgendaScreenTest().run();
