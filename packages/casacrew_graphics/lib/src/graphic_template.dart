import 'package:flutter/painting.dart';

/// Layout disegnati nell'app (stessi nomi della colonna `layout` su Supabase).
enum TemplateLayout { firma, fascia, classico }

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
    required this.fontFamily,
    required this.titleSize,
  });

  final TemplateLayout layout;
  final Color paper;
  final Color ink;
  final Color accent;

  /// Nome di un font Google (caricato con google_fonts).
  final String fontFamily;
  final double titleSize;
}
