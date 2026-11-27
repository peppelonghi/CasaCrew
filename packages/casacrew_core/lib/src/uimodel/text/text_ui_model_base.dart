part of 'text_ui_model.dart';

/// Descrive un testo di presentazione che può viaggiare nello stato o in un effetto.
sealed class TextUiModel {
  final VisualizationStrategy strategy;
  final TextStyle? style;

  const TextUiModel({
    this.strategy = VisualizationStrategy.noStrategy,
    this.style,
  });

  static const empty = EmptyTextModel();

  static const List<TextTypeStrategy> _discoveryStrategies = [
    _EmptyTextStrategy(),
    _PlainTextStrategy(),
  ];

  factory TextUiModel.fromValue(
    String? value, {
    VisualizationStrategy strategy = VisualizationStrategy.noStrategy,
  }) {
    return _discoveryStrategies
        .firstWhere((s) => s.matches(value))
        .create(value, strategy: strategy);
  }

  String asText(BuildContext context);

  InlineSpan asSpan(BuildContext context, {TextStyle? style});

  @protected
  String applyStrategy(String text) => strategy.apply(text);
}
