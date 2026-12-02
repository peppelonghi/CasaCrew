import 'package:casacrew_graphics/casacrew_graphics.dart';
import 'package:casacrew_graphics/src/presentation/templates/graphic_text_fit.dart';
import 'package:flutter/painting.dart';
import 'package:flutter_test/flutter_test.dart';

// Nei test Flutter i font del package non sono caricati: il motore usa il
// font di test, dove ogni carattere è largo quanto la sua dimensione. Le
// misure qui sotto sono quindi esatte e verificano la logica, non il font.
const _classic = TemplateStyle(
  layout: TemplateLayout.classic,
  paper: Color(0xFF051B50),
  ink: Color(0xFFFFFFFF),
  accent: Color(0xFFE5231F),
  font: GraphicFont.sans,
  titleSize: 68,
);

GraphicTextFit _fit({required String title, String body = ''}) =>
    fitGraphicText(
      _classic,
      graphicTextBoxes(_classic, canvasWidth: 1080, hasPortrait: false),
      title: title,
      body: body,
    );

void main() {
  // Classico senza ritratto: larghezza 760, titolo 49 px su 2 righe,
  // testo 25 px su 4 righe.
  final base = graphicTextBoxes(
    _classic,
    canvasWidth: 1080,
    hasPortrait: false,
  );

  test('un titolo corto resta alla dimensione del template', () {
    final fit = _fit(title: 'VILLA');
    expect(fit.titleSize, base.title.fontSize);
    expect(fit.overflow, isNull);
  });

  test('un titolo lungo si rimpicciolisce prima di dare errore', () {
    final fit = _fit(title: 'AAAA BBBB CCCC DDDD EEEE FFFF GGGG');
    expect(fit.titleSize, lessThan(base.title.fontSize));
    expect(fit.titleSize, greaterThanOrEqualTo(graphicMinTitleSize));
    expect(fit.overflow, isNull);
  });

  test('un titolo che non sta nemmeno al minimo è troppo lungo', () {
    final fit = _fit(title: 'AAAA ' * 20);
    expect(fit.overflow, GraphicOverflow.title);
  });

  test('un testo breve oltre le sue righe è troppo lungo', () {
    final fit = _fit(title: 'CONSIGLI', body: 'AAAA ' * 30);
    expect(fit.overflow, GraphicOverflow.body);
  });

  test('il testo breve vuoto va bene', () {
    expect(_fit(title: 'CONSIGLI').overflow, isNull);
  });

  test('il ritratto restringe lo spazio del titolo', () {
    final withPortrait = graphicTextBoxes(
      _classic,
      canvasWidth: 1080,
      hasPortrait: true,
    );
    expect(withPortrait.title.width, lessThan(base.title.width));
  });
}
