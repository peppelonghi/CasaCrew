import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_graphics/casacrew_graphics.dart';
import 'package:casacrew_home/l10n/home_localizations_it.dart';
import 'package:casacrew_home/src/presentation/tab_studio/screen/studio_graphic_spec.dart';
import 'package:casacrew_home/src/presentation/tab_studio/uimodel/studio_state.dart';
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

class StudioGraphicSpecTest extends BaseTest {
  @override
  void tests() {
    final l10n = HomeLocalizationsIt();
    const base = StudioData(templates: [_template]);
    final property = base.copyWith(templateId: 't');

    test('un immobile disegna il ramo immobile', () {
      final spec = studioGraphicSpec(property, l10n: l10n)!;

      expect(spec.kind, DraftKind.property);
      expect(spec.post, isA<NewListingPost>());
    });

    test('Platinum classico ha la mongolfiera', () {
      final spec = studioGraphicSpec(property, l10n: l10n)!;
      expect(spec.badge, isNotNull);
    });
  }
}

void main() => StudioGraphicSpecTest().run();
