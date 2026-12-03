import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:casacrew_home/l10n/home_localizations.dart';
import 'package:casacrew_home/src/presentation/tab_recent/uimodel/recent_state.dart';
import 'package:casacrew_home/src/presentation/tab_recent/uimodel/recent_ui_models.dart';
import 'package:casacrew_test_utils/casacrew_test_utils.dart';
import 'package:flutter/material.dart';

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
              expect(ui.kind.asText(context), 'Grafica immobile');
              expect(ui.subtitle.asText(context), 'Bozza da completare');
              return const SizedBox.shrink();
            },
          ),
        ),
      );
    });

    testWidgets('topic with title and date keeps draft data', (
      tester,
    ) async {
      final draft = Draft(
        id: '2',
        caption: 'Testo del post',
        format: DraftFormat.square,
        subject: const TopicSubject(title: 'Consigli per la casa'),
        editedAt: DateTime(2026, 12, 2),
      );
      final ui = const RecentData(
        status: RecentStatus.list,
      ).copyWith(featured: draft).featuredUi!;
      expect(ui.draft, same(draft));
      expect(ui.date, '02/12/2026');
      expect(ui.thumbnail, isNull);
      expect(ui.mediaFormat, CrewMediaFormat.square);
      await tester.pumpWidget(
        MaterialApp(
          locale: const Locale('en'),
          localizationsDelegates: HomeLocalizations.localizationsDelegates,
          supportedLocales: HomeLocalizations.supportedLocales,
          home: Builder(
            builder: (context) {
              expect(ui.title.asText(context), 'Consigli per la casa');
              expect(ui.kind.asText(context), 'Social content');
              return const SizedBox.shrink();
            },
          ),
        ),
      );
    });
  }
}

void main() => RecentUiModelsTest().run();
