import 'package:flutter/painting.dart';

/// Output formats in exported image pixel dimensions.
enum GraphicFormat {
  vertical(Size(1080, 1350)),
  square(Size(1080, 1080)),
  story(Size(1080, 1920));

  const GraphicFormat(this.size);
  final Size size;
}
