part of '../image_ui_model.dart';

/// A sealed class representing an image source.
sealed class ImageUiModel extends Equatable {
  const ImageUiModel();

  /// Segnaposto quando l'input è null o vuoto: un'icona, così non serve
  /// nessun asset nel progetto.
  static const IconData _defaultPlaceholder = Icons.image_outlined;

  /// Encapsulated registry of strategies for image type discovery.
  /// The order is important: Placeholder and Network win over generic Asset.
  static const List<ImageTypeStrategy> _discoveryStrategies = [
    _PlaceholderStrategy(_defaultPlaceholder),
    _NetworkStrategy(),
    _SvgStrategy(),
    _AssetStrategy(),
  ];

  /// Creates the appropriate [ImageUiModel] using the Strategy Pattern.
  /// Zero-If implementation: logic is delegated to the strategies registry.
  factory ImageUiModel.fromPathOrUrl(String? input) {
    return _discoveryStrategies
        .firstWhere((strategy) => strategy.matches(input))
        .create(input);
  }

  @override
  List<Object?> get props => [];
}
