part of 'text_ui_model.dart';

sealed class VisualizationStrategy {
  const VisualizationStrategy();

  String apply(String text);

  static const noStrategy = _NoStrategy();
  static const uppercase = _UppercaseStrategy();
  static const lowercase = _LowercaseStrategy();
  static const titleCase = _TitleCaseStrategy();
  static const capitalize = _CapitalizeStrategy();
  static const obfuscated = _ObfuscatedStrategy();
}

class _NoStrategy extends VisualizationStrategy {
  const _NoStrategy();
  @override
  String apply(String text) => text;
}

class _UppercaseStrategy extends VisualizationStrategy {
  const _UppercaseStrategy();
  @override
  String apply(String text) => text.toUpperCase();
}

class _LowercaseStrategy extends VisualizationStrategy {
  const _LowercaseStrategy();
  @override
  String apply(String text) => text.toLowerCase();
}

class _TitleCaseStrategy extends VisualizationStrategy {
  const _TitleCaseStrategy();
  @override
  String apply(String text) => text
      .split(' ')
      .map((w) {
        if (w.isEmpty) return '';
        return '${w[0].toUpperCase()}${w.substring(1).toLowerCase()}';
      })
      .join(' ');
}

class _CapitalizeStrategy extends VisualizationStrategy {
  const _CapitalizeStrategy();
  @override
  String apply(String text) =>
      text.isNotEmpty ? '${text[0].toUpperCase()}${text.substring(1)}' : '';
}

class _ObfuscatedStrategy extends VisualizationStrategy {
  const _ObfuscatedStrategy();
  @override
  String apply(String text) => text.replaceAll(RegExp(r'.'), '*');
}
