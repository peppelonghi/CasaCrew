import 'package:flutter/material.dart';
import '../atomic/crew_text.dart';
import '../theme/app_theme.dart';

/// Glass-themed checkbox with 44dp minimum touch target and inline label.
class CrewCheckbox extends StatelessWidget {
  final bool value;
  final ValueChanged<bool>? onChanged;
  final String label;
  final bool enabled;

  const CrewCheckbox({
    super.key,
    required this.value,
    required this.onChanged,
    required this.label,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final isEnabled = enabled && onChanged != null;
    final labelColor = isEnabled
        ? scheme.onSurface
        : scheme.onSurface.withValues(alpha: 0.38);

    return Semantics(
      checked: value,
      enabled: isEnabled,
      label: label,
      child: InkWell(
        onTap: isEnabled ? () => onChanged!(!value) : null,
        borderRadius: BorderRadius.circular(CrewShape.field),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: CrewShape.minTouch),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                width: 22,
                height: 22,
                child: Checkbox(
                  value: value,
                  onChanged: isEnabled
                      ? (checked) => onChanged!(checked ?? false)
                      : null,
                  activeColor: scheme.primary,
                  checkColor: scheme.onPrimary,
                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: CrewText.bodyMedium(
                  label,
                  color: labelColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
