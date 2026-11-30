import 'package:flutter/widgets.dart';

import 'agent_brand.dart';
import 'graphic_copy.dart';
import 'graphic_format.dart';
import 'graphic_settings.dart';
import 'graphic_template.dart';
import 'listing_data.dart';
import 'post_settings.dart';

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
    this.copy = const GraphicCopy(),
  });

  final TemplateStyle template;
  final ListingData data;
  final AgentBrand brand;
  final GraphicSettings settings;
  final ImageProvider photo;
  final PostSettings? post;
  final ImageProvider? badge;
  final GraphicCopy copy;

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
    copy: copy,
  );

  /// Immagini da caricare prima dell'export.
  List<ImageProvider> get images => [
    photo,
    if (brand.logo != null) brand.logo!,
    if (brand.portrait != null) brand.portrait!,
    ?badge,
  ];
}
