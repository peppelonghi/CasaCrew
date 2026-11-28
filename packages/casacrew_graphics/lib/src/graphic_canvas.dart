import 'package:flutter/widgets.dart';

import 'graphic_models.dart';
import 'graphic_template.dart';
import 'templates/fascia_graphic.dart';
import 'templates/firma_graphic.dart';
import 'templates/platinum_classic_graphic.dart';

/// Tutto quello che serve per disegnare una grafica.
class GraphicSpec {
  const GraphicSpec({
    required this.template,
    required this.data,
    required this.brand,
    required this.settings,
    required this.photo,
    this.post,
    this.badge,
  });

  final TemplateStyle template;
  final ListingData data;
  final AgentBrand brand;
  final GraphicSettings settings;
  final ImageProvider photo;
  final PostSettings? post;
  final ImageProvider? badge;

  GraphicSpec withFormat(GraphicFormat format) => GraphicSpec(
    template: template,
    data: data,
    brand: brand,
    settings: GraphicSettings(
      format: format,
      cropX: settings.cropX,
      cropY: settings.cropY,
      showPrice: settings.showPrice,
      showFacts: settings.showFacts,
    ),
    photo: photo,
    post: post,
    badge: badge,
  );

  /// Immagini da caricare prima dell'export.
  List<ImageProvider> get images => [
    photo,
    if (brand.logo != null) brand.logo!,
    if (brand.portrait != null) brand.portrait!,
    ?badge,
  ];
}

/// Tutti i layout supportati da [GraphicCanvas].
bool isLayoutAvailable(TemplateLayout layout) => true;

/// La grafica a dimensione reale (1080 × altezza del formato).
/// È lo stesso widget usato per anteprima ed export.
class GraphicCanvas extends StatelessWidget {
  const GraphicCanvas({super.key, required this.spec});
  final GraphicSpec spec;

  @override
  Widget build(BuildContext context) => switch (spec.template.layout) {
    TemplateLayout.classico => PlatinumClassicGraphic(
      template: spec.template,
      data: spec.data,
      brand: spec.brand,
      settings: spec.settings,
      photo: spec.photo,
      post: spec.post,
      badge: spec.badge,
    ),
    TemplateLayout.firma => FirmaGraphic(
      template: spec.template,
      data: spec.data,
      brand: spec.brand,
      settings: spec.settings,
      photo: spec.photo,
      post: spec.post,
      badge: spec.badge,
    ),
    TemplateLayout.fascia => FasciaGraphic(
      template: spec.template,
      data: spec.data,
      brand: spec.brand,
      settings: spec.settings,
      photo: spec.photo,
      post: spec.post,
      badge: spec.badge,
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
