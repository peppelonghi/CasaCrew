import 'package:flutter/material.dart';
import '../atomic/crew_text.dart';
import '../components/crew_button.dart';
import '../theme/app_theme.dart';
import '../tokens/casacrew_border_width.dart';
import '../tokens/casacrew_radius.dart';

/// Option item for [CrewSegmentedControl] and [CrewFilterChips].
class CrewOptionItem<T> {
  final T value;
  final String label;

  const CrewOptionItem({required this.value, required this.label});
}

/// Single-choice pill segmented control for 2-4 options or view tabs (theme-aware).
class CrewSegmentedControl<T> extends StatelessWidget {
  final List<CrewOptionItem<T>> options;
  final T selected;
  final ValueChanged<T> onChanged;
  final String? semanticLabel;

  const CrewSegmentedControl({
    super.key,
    required this.options,
    required this.selected,
    required this.onChanged,
    this.semanticLabel,
  });

  @override
  Widget build(BuildContext context) {
    final crew = Theme.of(context).extension<CrewColors>() ?? CrewColors.dark;

    return Semantics(
      label: semanticLabel,
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: crew.fieldFill,
          borderRadius: CasacrewRadius.brPill,
          border: Border.all(
            color: crew.glassPanelBorder,
            width: CasacrewBorderWidth.kCasacrewBorderWidthThin,
          ),
        ),
        child: Row(
          children: [
            for (var i = 0; i < options.length; i++) ...[
              if (i > 0) const SizedBox(width: 4),
              Expanded(
                child: _SegmentButton(
                  label: options[i].label,
                  isSelected: options[i].value == selected,
                  onTap: () => onChanged(options[i].value),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _SegmentButton extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _SegmentButton({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final crew = Theme.of(context).extension<CrewColors>() ?? CrewColors.dark;

    return Semantics(
      selected: isSelected,
      button: true,
      label: label,
      child: Material(
        color: Colors.transparent,
        borderRadius: CasacrewRadius.brPill,
        child: InkWell(
          onTap: onTap,
          borderRadius: CasacrewRadius.brPill,
          child: Ink(
            height: 40,
            padding: const EdgeInsets.symmetric(horizontal: 6),
            decoration: BoxDecoration(
              color: isSelected
                  ? scheme.secondaryContainer
                  : Colors.transparent,
              borderRadius: CasacrewRadius.brPill,
              border: Border.all(
                color: isSelected
                    ? crew.glassPanelBorder
                    : Colors.transparent,
                width: CasacrewBorderWidth.kCasacrewBorderWidthThin,
              ),
            ),
            child: Center(
              child: CrewText.labelMedium(
                label,
                color: isSelected
                    ? scheme.onSecondaryContainer
                    : crew.textSecondary,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Multi-select filter chips with checkmark and optional reset button (theme-aware).
class CrewFilterChips<T> extends StatelessWidget {
  final List<CrewOptionItem<T>> options;
  final Set<T> selected;
  final ValueChanged<T> onToggle;
  final VoidCallback? onReset;
  final String resetLabel;

  const CrewFilterChips({
    super.key,
    required this.options,
    required this.selected,
    required this.onToggle,
    this.onReset,
    this.resetLabel = 'Azzera filtri',
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            for (final option in options)
              _FilterChip(
                label: option.label,
                isSelected: selected.contains(option.value),
                onTap: () => onToggle(option.value),
              ),
          ],
        ),
        if (onReset != null) ...[
          const SizedBox(height: 8),
          CrewButton(
            label: resetLabel,
            style: CrewButtonStyle.text,
            onPressed: onReset,
          ),
        ],
      ],
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _FilterChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final crew = Theme.of(context).extension<CrewColors>() ?? CrewColors.dark;
    final fg = isSelected ? scheme.onSecondaryContainer : scheme.onSurface;

    return Semantics(
      selected: isSelected,
      button: true,
      label: label,
      child: Material(
        color: Colors.transparent,
        borderRadius: CasacrewRadius.brPill,
        child: InkWell(
          onTap: onTap,
          borderRadius: CasacrewRadius.brPill,
          child: Ink(
            height: 36,
            padding: const EdgeInsets.symmetric(horizontal: 14),
            decoration: BoxDecoration(
              color: isSelected ? scheme.secondaryContainer : crew.glassPanel,
              borderRadius: CasacrewRadius.brPill,
              border: Border.all(
                color: isSelected ? crew.link : crew.glassPanelBorder,
                width: CasacrewBorderWidth.kCasacrewBorderWidthThin,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (isSelected) ...[
                  Icon(Icons.check_rounded, size: 15, color: fg),
                  const SizedBox(width: 6),
                ],
                CrewText.labelMedium(label, color: fg),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
