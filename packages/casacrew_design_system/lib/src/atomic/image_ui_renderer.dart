import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:casacrew_core/casacrew_core.dart';
import '../tokens/casacrew_border_width.dart';
import '../tokens/casacrew_icon_size.dart';

/// Converts an image source into a Flutter widget. The model does not render.
extension ImageUiRenderer on ImageUiModel {
  /// Costruisce il widget a partire dal modello, applicando le opzioni di layout.
  Widget buildWidget(
    BuildContext context, {
    double? width,
    double? height,
    BoxFit? fit,
    Color? color,
  }) {
    return switch (this) {
      URLImageModel(:final url) => CachedNetworkImage(
      imageUrl: url,
      width: width,
      height: height,
      fit: fit ?? BoxFit.cover,
      color: color,
      placeholder: (context, url) => _buildLoading(context),
      errorWidget: (context, url, error) => _buildError(context),
    ),
      PathImageModel(:final path) => Image.file(
      File(path),
      width: width,
      height: height,
      fit: fit ?? BoxFit.cover,
      color: color,
      colorBlendMode: color != null ? BlendMode.srcIn : null,
      errorBuilder: (context, error, stackTrace) => _buildError(context),
    ),
      AssetImageModel(:final path) => Image.asset(
      path,
      width: width,
      height: height,
      fit: fit ?? BoxFit.cover,
      color: color,
      colorBlendMode: color != null ? BlendMode.srcIn : null,
      errorBuilder: (context, error, stackTrace) => _buildError(context),
    ),
      SvgImageModel(:final path) => SvgPicture.asset(
      path,
      width: width,
      height: height,
      fit: fit ?? BoxFit.contain,
      colorFilter: color != null
          ? ColorFilter.mode(color, BlendMode.srcIn)
          : null,
    ),
      IconImageModel(:final icon) => Icon(icon, size: width ?? height ?? CasacrewIconSize.l, color: color),
    };
  }
}

Widget _buildLoading(BuildContext context) => Center(
  child: CircularProgressIndicator.adaptive(
    strokeWidth: CasacrewBorderWidth.kCasacrewBorderWidthMedium,
    valueColor: AlwaysStoppedAnimation(Theme.of(context).colorScheme.primary),
  ),
);

Widget _buildError(BuildContext context) => Icon(
  Icons.image_not_supported_outlined,
  color: Theme.of(context).colorScheme.outline,
  size: CasacrewIconSize.l,
);
