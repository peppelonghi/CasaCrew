import 'package:flutter/widgets.dart';

import '../../domain/models/graphic_spec.dart';
import '../../domain/models/graphic_template.dart';
import '../templates/band_graphic.dart';
import '../templates/platinum_classic_graphic.dart';
import '../templates/signature_graphic.dart';

/// All layouts supported by [GraphicCanvas].
bool isLayoutAvailable(TemplateLayout layout) => true;

/// Real-size graphic (1080 × format height), shared by preview and export.
class GraphicCanvas extends StatelessWidget {
  const GraphicCanvas({super.key, required this.spec});
  final GraphicSpec spec;

  @override
  Widget build(BuildContext context) => switch (spec.template.layout) {
    TemplateLayout.classic => PlatinumClassicGraphic(
      template: spec.template,
      data: spec.data,
      brand: spec.brand,
      settings: spec.settings,
      photo: spec.photo,
      post: spec.post,
      badge: spec.badge,
      copy: spec.copy,
    ),
    TemplateLayout.signature => SignatureGraphic(
      template: spec.template,
      data: spec.data,
      brand: spec.brand,
      settings: spec.settings,
      photo: spec.photo,
      post: spec.post,
      badge: spec.badge,
      copy: spec.copy,
    ),
    TemplateLayout.band => BandGraphic(
      template: spec.template,
      data: spec.data,
      brand: spec.brand,
      settings: spec.settings,
      photo: spec.photo,
      post: spec.post,
      badge: spec.badge,
      copy: spec.copy,
    ),
  };
}

/// Anteprima: la grafica reale rimpicciolita per stare nello spazio disponibile.
/// Va messa dentro CrewPreviewCard.
class GraphicPreview extends StatelessWidget {
  const GraphicPreview({super.key, required this.spec});
  final GraphicSpec spec;

  @override
  Widget build(BuildContext context) {
    final size = spec.settings.format.size;
    return AspectRatio(
      aspectRatio: size.width / size.height,
      child: FittedBox(
        fit: BoxFit.contain,
        child: SizedBox.fromSize(
          size: size,
          child: GraphicCanvas(spec: spec),
        ),
      ),
    );
  }
}
