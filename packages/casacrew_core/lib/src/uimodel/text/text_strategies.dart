part of 'text_ui_model.dart';

abstract class TextTypeStrategy {
  const TextTypeStrategy();
  bool matches(String? input);
  TextUiModel create(String? input, {VisualizationStrategy strategy});
}

class _EmptyTextStrategy extends TextTypeStrategy {
  const _EmptyTextStrategy();
  @override
  bool matches(String? input) => input == null || input.isEmpty;
  @override
  TextUiModel create(
    String? input, {
    VisualizationStrategy strategy = VisualizationStrategy.noStrategy,
  }) => const EmptyTextModel();
}

class _PlainTextStrategy extends TextTypeStrategy {
  const _PlainTextStrategy();
  @override
  bool matches(String? input) => true;
  @override
  TextUiModel create(
    String? input, {
    VisualizationStrategy strategy = VisualizationStrategy.noStrategy,
  }) => PlainTextUiModel(input ?? '', strategy: strategy);
}
