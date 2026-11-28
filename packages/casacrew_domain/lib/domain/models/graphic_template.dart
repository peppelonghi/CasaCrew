import 'package:equatable/equatable.dart';

/// Layout di disegno della grafica. Il disegno vive nell'app: il template
/// dice solo quale layout usare (stessi valori della tabella `templates`).
enum GraphicTemplateLayout { firma, fascia, classico }

/// Font predefiniti (`font_preset` della tabella `templates`).
enum GraphicFontPreset { sans, serif, mono }

/// Template grafico: palette e impostazioni da applicare a un layout.
class GraphicTemplate extends Equatable {
  const GraphicTemplate({
    required this.id,
    required this.name,
    required this.description,
    required this.layout,
    required this.paper,
    required this.ink,
    required this.accent,
    required this.fontPreset,
    required this.titleSize,
  });

  final String id;
  final String name;
  final String description;
  final GraphicTemplateLayout layout;

  /// Colori in formato `#rrggbb`.
  final String paper;
  final String ink;
  final String accent;
  final GraphicFontPreset fontPreset;

  /// Dimensione del titolo (50–74).
  final int titleSize;

  @override
  List<Object?> get props => [id, name, description, layout, paper, ink, accent, fontPreset, titleSize];
}
