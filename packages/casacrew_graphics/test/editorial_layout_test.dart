import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_graphics/casacrew_graphics.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

// Nei test i font del package non sono caricati: ogni carattere è largo
// quanto la sua dimensione, quindi le misure sono esatte e verificano la
// logica di `drawEditorial`, non il font.
TemplateStyle _template(TemplateLayout layout) => TemplateStyle(
  layout: layout,
  paper: const Color(0xFF051B50),
  ink: const Color(0xFFFFFFFF),
  accent: const Color(0xFFE5231F),
  font: GraphicFont.sans,
  titleSize: 68,
);

GraphicSpec _spec({
  String title = 'Una casa',
  String body = 'Un consiglio utile.',
  String signature = 'Marco Rossi\nAgente immobiliare',
  TemplateLayout layout = TemplateLayout.classic,
  GraphicFormat format = GraphicFormat.vertical,
}) => GraphicSpec(
  template: _template(layout),
  data: ListingData(title: title),
  brand: AgentBrand(signatureText: signature),
  settings: GraphicSettings(format: format),
  kind: DraftKind.topic,
  copy: GraphicCopy(heading: 'CURIOSITÀ', body: body),
);

void main() {
  test('un post corto resta alla dimensione del template', () {
    final measure = measureEditorial(_spec());
    expect(measure.overflow, isNull);
    expect(measure.layout.titleSize, 68);
    expect(measure.layout.titleRows, ['UNA CASA']);
    expect(measure.layout.signatureRows, ['Marco Rossi', 'Agente immobiliare']);
  });

  test('il titolo scende di dimensione per stare in 4 righe', () {
    final measure = measureEditorial(_spec(title: 'aaaa ' * 20, body: ''));
    expect(measure.overflow, isNull);
    expect(measure.layout.titleSize, lessThan(68));
    expect(
      measure.layout.titleSize,
      greaterThanOrEqualTo(EditorialMetrics.minTitleSize),
    );
    expect(measure.layout.titleRows.length, lessThanOrEqualTo(4));
  });

  test('un titolo che non sta nemmeno a 36 px blocca, come la vecchia app', () {
    expect(
      measureEditorial(_spec(title: 'W' * 90)).overflow,
      EditorialOverflow.text,
    );
    expect(graphicTextFit(_spec(title: 'W' * 90)).overflow, isNotNull);
  });

  test('un testo oltre 8 righe blocca', () {
    expect(
      measureEditorial(_spec(body: 'aaaa\n' * 9)).overflow,
      EditorialOverflow.text,
    );
  });

  test('una firma oltre 4 righe blocca', () {
    expect(
      measureEditorial(_spec(signature: 'a\nb\nc\nd\ne')).overflow,
      EditorialOverflow.signature,
    );
  });

  test('una firma troppo larga blocca', () {
    expect(
      measureEditorial(_spec(signature: 'W' * 60)).overflow,
      EditorialOverflow.signature,
    );
    expect(
      graphicTextFit(_spec(signature: 'W' * 60)).overflow,
      GraphicOverflow.signature,
    );
  });

  test('senza firma il testo arriva fino al margine', () {
    final measure = measureEditorial(_spec(signature: ''));
    expect(measure.overflow, isNull);
    expect(measure.layout.signatureRows, isEmpty);
  });

  for (final layout in TemplateLayout.values) {
    for (final format in GraphicFormat.values) {
      testWidgets('disegna ${layout.name} ${format.name} anche senza foto', (
        tester,
      ) async {
        await tester.pumpWidget(
          Directionality(
            textDirection: TextDirection.ltr,
            child: Center(
              child: SizedBox(
                width: 300,
                child: GraphicPreview(
                  spec: _spec(layout: layout, format: format),
                ),
              ),
            ),
          ),
        );
        expect(tester.takeException(), isNull);
        expect(find.text('CURIOSITÀ'), findsOneWidget);
        expect(find.text('UNA CASA'), findsOneWidget);
      });
    }
  }
}
