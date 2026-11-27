part of '../image_ui_model.dart';

/// Image from a remote URL.
class URLImageModel extends ImageUiModel {
  final String url;
  const URLImageModel(this.url);

  @override
  List<Object?> get props => [url];
}

/// Image from a local file path.
class PathImageModel extends ImageUiModel {
  final String path;
  const PathImageModel(this.path);

  @override
  List<Object?> get props => [path];
}

/// Image from an asset path.
class AssetImageModel extends ImageUiModel {
  final String path;
  const AssetImageModel(this.path);

  @override
  List<Object?> get props => [path];
}

/// Image from an SVG asset path.
class SvgImageModel extends ImageUiModel {
  final String path;
  const SvgImageModel(this.path);

  @override
  List<Object?> get props => [path];
}

/// Image from an IconData.
class IconImageModel extends ImageUiModel {
  final IconData icon;
  const IconImageModel(this.icon);

  @override
  List<Object?> get props => [icon];
}
