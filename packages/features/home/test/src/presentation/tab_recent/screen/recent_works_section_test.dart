import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_home/l10n/home_localizations.dart';
import 'package:casacrew_home/src/presentation/tab_recent/event/recent_event.dart';
import 'package:casacrew_home/src/presentation/tab_recent/screen/sections/recent_works_section.dart';
import 'package:casacrew_home/src/presentation/tab_recent/uimodel/recent_state.dart';
import 'package:casacrew_test_utils/casacrew_test_utils.dart';
import 'package:flutter/material.dart';

Draft _draft(String id, String title) => Draft(
  id: id,
  caption: '',
  format: DraftFormat.vertical,
  subject: TopicSubject(title: title),
);

class RecentWorksSectionTest extends BaseTest {
  @override
  void tests() {
    late List<RecentIntent> intents;

    Future<void> pump(WidgetTester tester, RecentData data) async {
      intents = [];
      tester.view
        ..physicalSize = const Size(390, 2400)
        ..devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        MaterialApp(
          locale: const Locale('it'),
          localizationsDelegates: HomeLocalizations.localizationsDelegates,
          supportedLocales: HomeLocalizations.supportedLocales,
          home: Scaffold(
            body: SingleChildScrollView(
              child: RecentWorksSection(
                data: data,
                onIntent: intents.add,
                gridBuilder: (featured, tiles) =>
                    Column(children: [featured, ...tiles]),
              ),
            ),
          ),
        ),
      );
    }

    testWidgets('empty shows guided starter card and dispatches create', (
      tester,
    ) async {
      await pump(
        tester,
        const RecentData(works: RecentWorksState(status: RecentStatus.empty)),
      );

      expect(
        find.text('La tua prossima casa da raccontare.'),
        findsOneWidget,
      );
      await tester.tap(find.text('Crea'));

      expect(intents.single, isA<RecentNewWorkRequested>());
    });

    testWidgets('error offers a retry that retries works', (tester) async {
      await pump(
        tester,
        const RecentData(works: RecentWorksState(status: RecentStatus.error)),
      );

      expect(find.text('Non riesco a recuperare i lavori.'), findsOneWidget);
      await tester.tap(find.text('Riprova'));

      expect(intents.single, isA<RecentWorksRetryRequested>());
    });

    testWidgets('loading shows the spinner and message', (tester) async {
      await pump(tester, const RecentData());

      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      expect(find.text('Recupero i tuoi lavori…'), findsOneWidget);
    });

    testWidgets('list shows featured and tiles; tap opens the draft', (
      tester,
    ) async {
      final featured = _draft('1', 'Villa indipendente');
      await pump(
        tester,
        RecentData(
          works: RecentWorksState(
            status: RecentStatus.list,
            featured: featured,
            others: [_draft('2', 'Open house in centro')],
          ),
        ),
      );

      expect(find.byType(CrewRecentWorkTile), findsNWidgets(2));
      expect(find.text('Post verticale'), findsNWidgets(2));
      await tester.tap(find.text('Villa indipendente'));

      final intent = intents.single as RecentDraftResumeRequested;
      expect(intent.draft, same(featured));
    });
  }
}

void main() => RecentWorksSectionTest().run();
