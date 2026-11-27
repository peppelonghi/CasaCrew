import 'package:flutter/material.dart';
import '../../casacrew_design_system.dart';

class CasacrewExpandableCard extends StatefulWidget {
  final IconData icon;
  final TextUiModel title;
  final List<Widget> children;
  final VoidCallback? onEdit;

  const CasacrewExpandableCard({
    super.key,
    required this.icon,
    required this.title,
    required this.children,
    this.onEdit,
  });

  @override
  State<CasacrewExpandableCard> createState() =>
      _CasacrewExpandableCardState();
}

class _CasacrewExpandableCardState extends State<CasacrewExpandableCard> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.only(
        bottom: CasacrewSpacing.kCasacrewSpacingM,
      ),
      child: CasacrewCard(
        variant: CasacrewCardVariant.elevated,
        elevation: CasacrewElevation.kCasacrewElevationCard,
        padding: EdgeInsets.zero,
        content: Theme(
          data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
          child: ExpansionTile(
            onExpansionChanged: (expanded) {
              setState(() {
                _isExpanded = expanded;
              });
            },
            leading: Icon(widget.icon, color: colorScheme.primary, size: 24),
            title: CasacrewText(
              widget.title,
              role: CasacrewTextRole.body,
              size: CasacrewTextSize.medium,
              color: colorScheme.onSurface,
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (widget.onEdit != null)
                  IconButton(
                    icon: Icon(
                      Icons.edit_outlined,
                      color: colorScheme.primary,
                      size: 20,
                    ),
                    onPressed: widget.onEdit,
                    constraints: const BoxConstraints(),
                    padding: const EdgeInsets.symmetric(
                      horizontal: CasacrewSpacing.kCasacrewSpacingS,
                    ),
                  ),
                AnimatedRotation(
                  turns: _isExpanded ? 0.5 : 0.0,
                  duration: const Duration(milliseconds: 200),
                  child: Icon(
                    Icons.expand_more_rounded,
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
            childrenPadding: const EdgeInsets.only(
              left: CasacrewSpacing.kCasacrewSpacingXXL,
              right: CasacrewSpacing.kCasacrewSpacingXXL,
              bottom: CasacrewSpacing.kCasacrewSpacingM,
            ),
            children: widget.children,
          ),
        ),
      ),
    );
  }
}
