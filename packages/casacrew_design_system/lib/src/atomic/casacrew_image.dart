import 'image_ui_renderer.dart';
import 'package:casacrew_core/casacrew_core.dart';
import 'package:flutter/material.dart';

/// A standard image widget for the Casacrew design system.
/// Supports assets, network images, and SVGs through [ImageUiModel].
class CasacrewImage extends StatelessWidget {
  final ImageUiModel image;
  final double? width;
  final double? height;
  final BoxFit fit;
  final BorderRadius? borderRadius;
  final Color? color;

  const CasacrewImage({
    super.key,
    required this.image,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.borderRadius,
    this.color,
  });

  /// Factory for assets (automatically detects if it's an SVG or standard image).
  factory CasacrewImage.asset(
    String path, {
    Key? key,
    double? width,
    double? height,
    BoxFit fit = BoxFit.cover,
    BorderRadius? borderRadius,
    Color? color,
  }) {
    return CasacrewImage(
      key: key,
      image: ImageUiModel.fromPathOrUrl(path),
      width: width,
      height: height,
      fit: fit,
      borderRadius: borderRadius,
      color: color,
    );
  }

  /// Factory for network images.
  factory CasacrewImage.network(
    String url, {
    Key? key,
    double? width,
    double? height,
    BoxFit fit = BoxFit.cover,
    BorderRadius? borderRadius,
    Color? color,
  }) {
    return CasacrewImage(
      key: key,
      image: URLImageModel(url),
      width: width,
      height: height,
      fit: fit,
      borderRadius: borderRadius,
      color: color,
    );
  }

  @override
  Widget build(BuildContext context) {
    // Delegate rendering to the model (Polymorphism)
    Widget content = image.buildWidget(
      context,
      width: width,
      height: height,
      fit: fit,
      color: color,
    );

    if (borderRadius != null) {
      content = ClipRRect(borderRadius: borderRadius!, child: content);
    }

    return content;
  }
}
