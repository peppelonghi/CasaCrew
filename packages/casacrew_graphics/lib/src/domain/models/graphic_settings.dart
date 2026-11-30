import 'package:flutter/painting.dart';

import 'graphic_format.dart';

/// Framing and visibility options for a graphic.
class GraphicSettings {
  const GraphicSettings({
    this.format = GraphicFormat.vertical,
    this.cropX = 50,
    this.cropY = 50,
    this.showPrice = true,
    this.showFacts = true,
  });

  final GraphicFormat format;

  /// 0–100: which part of the photo to show when cropped.
  final double cropX;
  final double cropY;
  final bool showPrice;
  final bool showFacts;

  Alignment get photoAlignment => Alignment(cropX / 50 - 1, cropY / 50 - 1);
}
