import 'package:flutter/material.dart';
import '../base/model/text_ui_model.dart';

/// MD3 typography role.
enum CasacrewTextRole { display, headline, title, body, label }

/// MD3 typography size within a role.
enum CasacrewTextSize { large, medium, small }

/// Atom — a themed [Text] bound to the MD3 type scale.
///
/// Accepts a [TextUiModel] so ViewModels can emit text without [BuildContext].
/// The string is resolved at render time via [TextUiModel.asText].
///
/// ```dart
/// // Plain string
/// CasacrewText(PlainTextUiModel('Hello'), role: CasacrewTextRole.title)
///
/// // Localized string — ViewModel doesn't need BuildContext
/// CasacrewText(ResourceTextUiModel<AppLocalizations>((l) => l.welcomeTitle))
///
/// // With transformation strategy
/// CasacrewText(PlainTextUiModel('hello', strategy: VisualizationStrategy.uppercase))
///
/// // Color override — always use a ColorScheme token
/// CasacrewText(
///   PlainTextUiModel('Muted'),
///   color: Theme.of(context).colorScheme.onSurfaceVariant,
/// )
/// ```
class CasacrewText extends StatelessWidget {
  final TextUiModel model;
  final CasacrewTextRole role;
  final CasacrewTextSize size;
  final List<Shadow>? shadows;

  /// Override the resolved color. Use a [ColorScheme] token, not a raw value.
  final Color? color;
  final TextAlign? textAlign;
  final int? maxLines;
  final TextOverflow? overflow;
  final TextDecoration? decoration;

  const CasacrewText(
    this.model, {
    this.shadows,
    super.key,
    this.role = CasacrewTextRole.body,
    this.size = CasacrewTextSize.medium,
    this.color,
    this.textAlign,
    this.maxLines,
    this.overflow,
    this.decoration,
  });

  TextStyle? _resolve(TextTheme t) => switch ((role, size)) {
    (CasacrewTextRole.display, CasacrewTextSize.large) => t.displayLarge,
    (CasacrewTextRole.display, CasacrewTextSize.medium) => t.displayMedium,
    (CasacrewTextRole.display, CasacrewTextSize.small) => t.displaySmall,
    (CasacrewTextRole.headline, CasacrewTextSize.large) => t.headlineLarge,
    (CasacrewTextRole.headline, CasacrewTextSize.medium) => t.headlineMedium,
    (CasacrewTextRole.headline, CasacrewTextSize.small) => t.headlineSmall,
    (CasacrewTextRole.title, CasacrewTextSize.large) => t.titleLarge,
    (CasacrewTextRole.title, CasacrewTextSize.medium) => t.titleMedium,
    (CasacrewTextRole.title, CasacrewTextSize.small) => t.titleSmall,
    (CasacrewTextRole.body, CasacrewTextSize.large) => t.bodyLarge,
    (CasacrewTextRole.body, CasacrewTextSize.medium) => t.bodyMedium,
    (CasacrewTextRole.body, CasacrewTextSize.small) => t.bodySmall,
    (CasacrewTextRole.label, CasacrewTextSize.large) => t.labelLarge,
    (CasacrewTextRole.label, CasacrewTextSize.medium) => t.labelMedium,
    (CasacrewTextRole.label, CasacrewTextSize.small) => t.labelSmall,
  };

  @override
  Widget build(BuildContext context) {
    final base = _resolve(Theme.of(context).textTheme);
    final style = (color != null || decoration != null)
        ? base?.copyWith(color: color, decoration: decoration)
        : base;

    return Text.rich(
      model.asSpan(context, style: style?.apply(shadows: shadows)),
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
    );
  }
}
