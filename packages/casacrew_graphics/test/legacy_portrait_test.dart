import 'package:casacrew_graphics/casacrew_graphics.dart';
import 'package:casacrew_graphics/src/presentation/templates/graphic_parts.dart';
import 'package:flutter/painting.dart';
import 'package:flutter_test/flutter_test.dart';

// Valori calcolati con `portraitBox` della vecchia app (lib/portrait-layout.ts).
void main() {
  const canvas = Size(1080, 1350);
  const box = Rect.fromLTWH(680, 670, 388, 680);
  const image = Size(896, 1344);

  test('ai valori di partenza: in basso al centro del box', () {
    final r = legacyPortraitRect(
      image: image,
      box: box,
      canvas: canvas,
      layout: const PortraitLayout(),
    );
    // fit = min(388/896, 680/1344) = 0.4330…
    expect(r.width, closeTo(388, 0.01));
    expect(r.height, closeTo(582, 0.01));
    expect(r.left, closeTo(680, 0.01));
    expect(r.bottom, closeTo(1350, 0.01));
  });

  test('scala e spostamento restano dentro la grafica', () {
    final r = legacyPortraitRect(
      image: image,
      box: box,
      canvas: canvas,
      layout: const PortraitLayout(scale: 200, x: 100, y: -100),
    );
    expect(r.left, greaterThanOrEqualTo(0));
    expect(r.top, closeTo(0, 0.01));
    expect(r.right, closeTo(canvas.width, 0.01));
    expect(r.bottom, lessThanOrEqualTo(canvas.height));
  });
}
