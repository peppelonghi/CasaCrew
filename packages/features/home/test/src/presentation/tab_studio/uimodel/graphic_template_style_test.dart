import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_graphics/casacrew_graphics.dart';
import 'package:casacrew_home/src/presentation/tab_studio/uimodel/graphic_template_style.dart';
import 'package:casacrew_test_utils/casacrew_test_utils.dart';

GraphicTemplate _template(GraphicTemplateLayout layout, GraphicFontPreset font) => GraphicTemplate(
  id: 't',
  name: 'T',
  description: '',
  layout: layout,
  paper: '#051b50',
  ink: '#FFFFFF',
  accent: '#e5231f',
  fontPreset: font,
  titleSize: 64,
);

class GraphicTemplateStyleTest extends BaseTest {
  @override
  void tests() {
    test('converte layout, colori hex, font e titolo', () {
      final style = templateStyle(_template(GraphicTemplateLayout.classico, GraphicFontPreset.serif));

      expect(style.layout, TemplateLayout.classico);
      expect(style.paper.toARGB32(), 0xFF051B50);
      expect(style.ink.toARGB32(), 0xFFFFFFFF);
      expect(style.fontFamily, 'Lora');
      expect(style.titleSize, 64);
    });

    test('tutti i layout sono disegnabili', () {
      expect(isTemplateRenderable(_template(GraphicTemplateLayout.classico, GraphicFontPreset.sans)), isTrue);
      expect(isTemplateRenderable(_template(GraphicTemplateLayout.firma, GraphicFontPreset.sans)), isTrue);
      expect(isTemplateRenderable(_template(GraphicTemplateLayout.fascia, GraphicFontPreset.sans)), isTrue);
    });
  }
}

void main() => GraphicTemplateStyleTest().run();
