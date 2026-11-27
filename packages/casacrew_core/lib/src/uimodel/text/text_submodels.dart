part of 'text_ui_model.dart';

/// Descrive un testo già disponibile, per esempio un nome inserito dall’utente.
class PlainTextUiModel extends TextUiModel {
  final String text;
  const PlainTextUiModel(this.text, {super.strategy, super.style});
  @override
  String asText(BuildContext context) => applyStrategy(text);
  @override
  InlineSpan asSpan(BuildContext context, {TextStyle? style}) {
    final mergedStyle = style?.merge(this.style) ?? this.style;
    return TextSpan(text: asText(context), style: mergedStyle);
  }
}

/// Rappresenta l’assenza di testo senza usare un valore nullo.
class EmptyTextModel extends TextUiModel {
  const EmptyTextModel() : super(strategy: VisualizationStrategy.noStrategy);
  @override
  String asText(BuildContext context) => "";
  @override
  InlineSpan asSpan(BuildContext context, {TextStyle? style}) =>
      TextSpan(text: "", style: style);
}

/// Rappresenta un testo da risolvere usando le risorse della lingua attiva.
class ResourceTextUiModel<T> extends TextUiModel {
  final String Function(T) resolver;
  const ResourceTextUiModel(this.resolver, {super.strategy, super.style});
  @override
  String asText(BuildContext context) {
    final l10n = Localizations.of<T>(context, T);
    if (l10n == null) return "L10N MISSING: $T";
    return applyStrategy(resolver(l10n));
  }

  @override
  InlineSpan asSpan(BuildContext context, {TextStyle? style}) {
    final mergedStyle = style?.merge(this.style) ?? this.style;
    return TextSpan(text: asText(context), style: mergedStyle);
  }
}

/// Combina più modelli di testo mantenendo l’ordine dei frammenti.
class RichTextUiModel extends TextUiModel {
  final List<TextUiModel> children;
  const RichTextUiModel(this.children, {super.strategy, super.style});
  @override
  String asText(BuildContext context) =>
      children.map((c) => c.asText(context)).join();
  @override
  InlineSpan asSpan(BuildContext context, {TextStyle? style}) {
    final mergedStyle = style?.merge(this.style) ?? this.style;
    return TextSpan(
      style: mergedStyle,
      children: children.map((c) => c.asSpan(context)).toList(),
    );
  }
}
