import 'package:flutter/painting.dart';

/// I font dei template, gli stessi tre della vecchia app. Sono dentro l'app
/// (`assets/fonts/`) con metriche identiche agli originali di sistema, così
/// la grafica e la misura dei testi sono uguali su ogni dispositivo.
enum GraphicFont {
  /// Helvetica / Arial → Liberation Sans.
  sans('CrewSans'),

  /// Georgia → Gelasio.
  serif('CrewSerif'),

  /// Courier New → Liberation Mono.
  mono('CrewMono');

  const GraphicFont(this.family);

  /// Famiglia dichiarata nel pubspec di `casacrew_graphics`.
  final String family;
}

/// Layouts rendered by `casacrew_graphics`.
enum TemplateLayout { signature, band, classic }

/// Come disegnare una grafica: layout + palette + font.
/// I template arrivano dal repository: la feature li converte in questo.
///
/// Eccezione voluta alle regole del design system: colori e font
/// appartengono all'immagine esportata, non all'interfaccia.
class TemplateStyle {
  const TemplateStyle({
    required this.layout,
    required this.paper,
    required this.ink,
    required this.accent,
    required this.font,
    required this.titleSize,
  });

  final TemplateLayout layout;
  final Color paper;
  final Color ink;
  final Color accent;

  final GraphicFont font;
  final double titleSize;
}
