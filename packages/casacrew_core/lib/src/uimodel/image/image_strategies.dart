part of '../image_ui_model.dart';

/// Interface for image type strategies.
abstract class ImageTypeStrategy {
  const ImageTypeStrategy();
  bool matches(String? input);
  ImageUiModel create(String? input);
}

class _PlaceholderStrategy extends ImageTypeStrategy {
  final IconData placeholder;
  const _PlaceholderStrategy(this.placeholder);

  @override
  bool matches(String? input) => input == null || input.isEmpty;

  @override
  ImageUiModel create(String? input) => IconImageModel(placeholder);
}

class _NetworkStrategy extends ImageTypeStrategy {
  const _NetworkStrategy();

  @override
  bool matches(String? input) {
    if (input == null) return false;
    final uri = Uri.tryParse(input);
    return uri != null && (uri.scheme == 'http' || uri.scheme == 'https');
  }

  @override
  ImageUiModel create(String? input) => URLImageModel(input!);
}

class _SvgStrategy extends ImageTypeStrategy {
  const _SvgStrategy();

  @override
  bool matches(String? input) => input?.toLowerCase().endsWith('.svg') ?? false;

  @override
  ImageUiModel create(String? input) => SvgImageModel(input!);
}

class _AssetStrategy extends ImageTypeStrategy {
  const _AssetStrategy();

  @override
  bool matches(String? input) => true;

  @override
  ImageUiModel create(String? input) => AssetImageModel(input ?? '');
}
