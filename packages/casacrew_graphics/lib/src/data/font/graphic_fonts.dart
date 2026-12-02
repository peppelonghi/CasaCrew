import 'package:flutter/services.dart';

import '../../domain/models/graphic_template.dart';

/// Package che contiene i font: serve a `TextStyle.package`.
const String graphicsPackage = 'casacrew_graphics';

/// Il font del template non si può caricare: la grafica non va disegnata.
class GraphicFontUnavailable implements Exception {
  const GraphicFontUnavailable(this.font, [this.cause]);

  final GraphicFont font;
  final Object? cause;

  String get message => 'Font del template non disponibile.';

  @override
  String toString() => 'GraphicFontUnavailable(${font.name}): $cause';
}

/// Carica i font dei template prima di disegnare o misurare, come
/// `resolveFont` della vecchia app: o il font è pronto, o errore esplicito.
/// Mai un font di riserva.
///
/// Ogni font si carica una volta; se fallisce si riprova alla chiamata dopo.
abstract final class GraphicFonts {
  static final Map<GraphicFont, Future<void>> _loaded = {};

  /// File Regular (400) e Bold (700), come i pesi della vecchia app.
  static List<String> files(GraphicFont font) => switch (font) {
    GraphicFont.sans => const [
      'LiberationSans-Regular.ttf',
      'LiberationSans-Bold.ttf',
    ],
    GraphicFont.serif => const ['Gelasio-Regular.ttf', 'Gelasio-Bold.ttf'],
    GraphicFont.mono => const [
      'LiberationMono-Regular.ttf',
      'LiberationMono-Bold.ttf',
    ],
  };

  /// Pronto quando [font] è registrato nel motore. Lancia
  /// [GraphicFontUnavailable] se i file non si possono caricare.
  static Future<void> ensureLoaded(GraphicFont font, {AssetBundle? bundle}) {
    return _loaded[font] ??= _load(font, bundle ?? rootBundle).catchError((
      Object error,
    ) {
      _loaded.remove(font);
      throw GraphicFontUnavailable(font, error);
    });
  }

  static Future<void> _load(GraphicFont font, AssetBundle bundle) async {
    final loader = FontLoader('packages/$graphicsPackage/${font.family}');
    for (final file in files(font)) {
      loader.addFont(
        bundle.load('packages/$graphicsPackage/assets/fonts/$file'),
      );
    }
    await loader.load();
  }
}
