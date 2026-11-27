import 'package:flutter/material.dart';
import '../../casacrew_design_system.dart';

class CasacrewOptionItem {
  final TextUiModel label;
  final String icon; // Can be emoji or local asset
  final bool isSelected;
  final VoidCallback? onTap;

  const CasacrewOptionItem({
    required this.label,
    required this.icon,
    required this.isSelected,
    this.onTap,
  });
}

class CasacrewOptionSelector extends StatelessWidget {
  final List<CasacrewOptionItem> options;

  const CasacrewOptionSelector({super.key, required this.options});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: options.map((option) {
        return GestureDetector(
          onTap: option.onTap,
          behavior: HitTestBehavior.opaque,
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(
                  CasacrewSpacing.kCasacrewSpacingM,
                ),
                decoration: BoxDecoration(
                  color: option.isSelected
                      ? colorScheme.primary.withValues(alpha: 0.1)
                      : colorScheme.surfaceContainerHighest.withValues(
                          alpha: 0.3,
                        ),
                  borderRadius: BorderRadius.circular(
                    CasacrewSpacing.kCasacrewSpacingM,
                  ),
                  border: Border.all(
                    color: option.isSelected
                        ? colorScheme.primary
                        : Colors.transparent,
                    width: 1.5,
                  ),
                ),
                child: Text(option.icon, style: const TextStyle(fontSize: 24)),
              ),
              const SizedBox(height: CasacrewSpacing.kCasacrewSpacingXS),
              CasacrewText(
                option.label,
                role: CasacrewTextRole.label,
                size: CasacrewTextSize.small,
                color: option.isSelected
                    ? colorScheme.primary
                    : colorScheme.onSurfaceVariant,
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}
