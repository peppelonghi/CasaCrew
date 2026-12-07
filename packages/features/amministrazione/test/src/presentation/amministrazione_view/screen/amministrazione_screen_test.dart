import 'package:casacrew_amministrazione/l10n/amministrazione_localizations.dart';
import 'package:casacrew_amministrazione/src/presentation/amministrazione_view/event/amministrazione_event.dart';
import 'package:casacrew_amministrazione/src/presentation/amministrazione_view/screen/layouts/amministrazione_compact_layout.dart';
import 'package:casacrew_amministrazione/src/presentation/amministrazione_view/screen/layouts/amministrazione_expanded_layout.dart';
import 'package:casacrew_amministrazione/src/presentation/amministrazione_view/uimodel/amministrazione_state.dart';
import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_test_utils/casacrew_test_utils.dart';
import 'package:flutter/material.dart';

class AmministrazioneScreenTest extends BaseTest {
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
        localizationsDelegates: AmministrazioneLocalizations.localizationsDelegates,
        supportedLocales: AmministrazioneLocalizations.supportedLocales,
        home: Scaffold(body: layout),
      ),
    );
    await tester.pump();
  }

  @override
  void tests() {
    testWidgets('renders header, email field, organization dropdown and add CTA across breakpoints', (
      tester,
    ) async {
      const data = AmministrazioneData(
        organizations: [
          Organization(id: 'org-1', name: 'Casa Crew Roma'),
          Organization(id: 'org-2', name: 'Casa Crew Milano'),
        ],
        selectedOrganizationId: 'org-1',
      );

      for (final (size, layout) in [
        (
          const Size(390, 844),
          AmministrazioneCompactLayout(data: data, onIntent: (_) {}),
        ),
        (
          const Size(844, 390),
          AmministrazioneExpandedLayout(data: data, onIntent: (_) {}),
        ),
        (
          const Size(768, 1024),
          AmministrazioneExpandedLayout(data: data, onIntent: (_) {}),
        ),
        (
          const Size(1280, 800),
          AmministrazioneExpandedLayout(data: data, onIntent: (_) {}),
        ),
      ]) {
        await _pumpLayout(tester, size: size, layout: layout);
        expect(find.text('Invita un nuovo utente'), findsOneWidget);
        expect(find.text('NUOVO INVITO'), findsOneWidget);
        expect(find.text('Email utente'), findsOneWidget);
        expect(find.text('Casa Crew Roma'), findsOneWidget);
        expect(find.text('Aggiungi'), findsOneWidget);
      }
    });

    testWidgets('tapping Aggiungi dispatches AmministrazioneInviteSubmitted', (
      tester,
    ) async {
      AmministrazioneIntent? dispatched;
      const data = AmministrazioneData(
        organizations: [Organization(id: 'org-1', name: 'Casa Crew Roma')],
        selectedOrganizationId: 'org-1',
        email: 'mario@agenzia.it',
      );

      await _pumpLayout(
        tester,
        size: const Size(390, 844),
        layout: AmministrazioneCompactLayout(
          data: data,
          onIntent: (intent) => dispatched = intent,
        ),
      );

      await tester.tap(find.text('Aggiungi'));
      expect(dispatched, isA<AmministrazioneInviteSubmitted>());
    });
  }
}

void main() => AmministrazioneScreenTest().run();
