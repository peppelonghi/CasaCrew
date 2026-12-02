import 'package:casacrew_graphics/casacrew_graphics.dart';

/// Pixel dimensions of a selected/imported property photo.
class ImageResolutionInfo {
  final int width;
  final int height;

  const ImageResolutionInfo({required this.width, required this.height});

  /// True when the photo is smaller than [format]'s target pixel dimensions
  /// and will be upscaled, potentially losing sharpness.
  bool isUpscaledFor(GraphicFormat format) =>
      width < format.size.width || height < format.size.height;
}
