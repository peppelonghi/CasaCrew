import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_graphics/casacrew_graphics.dart';
import 'package:casacrew_home/l10n/home_localizations_it.dart';
import 'package:casacrew_home/src/presentation/tab_post/screen/post_graphic_spec.dart';
import 'package:casacrew_home/src/presentation/tab_post/uimodel/post_state.dart';
import 'package:casacrew_test_utils/casacrew_test_utils.dart';

const _template = GraphicTemplate(
  id: 't',
  name: 'T',
  description: '',
  layout: GraphicTemplateLayout.classico,
  paper: '#051b50',
  ink: '#FFFFFF',
  accent: '#e5231f',
  fontPreset: GraphicFontPreset.sans,
  titleSize: 64,
);

class PostGraphicSpecTest extends BaseTest {
  @override
  void tests() {
    final l10n = HomeLocalizationsIt();
    final post = const PostData(templates: [_template]).copyWith(
      templateId: 't',
    );

    test('un argomento senza testo resta un argomento', () {
      final spec = postGraphicSpec(
        post.copyWith(title: 'Curiosità sulle ville', body: ''),
        l10n: l10n,
      )!;

      expect(spec.kind, DraftKind.topic);
      expect(spec.copy.body, isEmpty);
      expect(spec.copy.heading, 'CURIOSITÀ');
      expect(spec.post, isNull);
      expect(spec.data.city, isEmpty);
      expect(spec.settings.showPrice, isFalse);
      expect(spec.settings.showFacts, isFalse);
    });

    test('withFormat conserva il tipo', () {
      final spec = postGraphicSpec(post, l10n: l10n)!.withFormat(
        GraphicFormat.story,
      );

      expect(spec.kind, DraftKind.topic);
    });

    test('come la vecchia app: niente mongolfiera', () {
      expect(postGraphicSpec(post, l10n: l10n)!.badge, isNull);
    });

    test('senza foto la grafica si disegna lo stesso', () {
      final spec = postGraphicSpec(
        post.copyWith(draft: post.draft.copyWith(subject: const TopicSubject(title: 'Idee'))),
        l10n: l10n,
      );
      expect(spec, isNotNull);
      expect(spec!.photo, isNull);
    });
  }
}

void main() => PostGraphicSpecTest().run();
