import 'package:flutter/material.dart';
import 'package:casacrew_design_system/src/tokens/casacrew_spacing.dart';

enum CasacrewCardVariant { filled, outlined, elevated }

class CasacrewCard extends StatelessWidget {
  final CasacrewCardVariant variant;
  final Widget? header;
  final Widget? media;
  final Widget? content;
  final Widget? actions;
  final Widget? child;
  final EdgeInsetsGeometry padding;
  final BorderRadius borderRadius;
  final VoidCallback? onTap;
  final double? elevation;

  const CasacrewCard({
    super.key,
    this.variant = CasacrewCardVariant.filled,
    this.header,
    this.media,
    this.content,
    this.actions,
    this.child,
    this.padding = const EdgeInsets.all(CasacrewSpacing.kCasacrewSpacingL),
    this.borderRadius = const BorderRadius.all(
      Radius.circular(CasacrewSpacing.kCasacrewSpacingL),
    ),
    this.onTap,
    this.elevation,
  }) : assert(
         child == null ||
             (header == null && content == null && actions == null),
         'Use either child or the named slots (header/content/actions), not both.',
       );

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    final Color bgColor = switch (variant) {
      CasacrewCardVariant.filled => cs.surfaceContainerLow,
      CasacrewCardVariant.outlined => Colors.transparent,
      CasacrewCardVariant.elevated => cs.surfaceContainerLow,
    };

    final Border? border = variant == CasacrewCardVariant.outlined
        ? Border.all(color: cs.outlineVariant)
        : null;

    final List<BoxShadow>? shadows = variant == CasacrewCardVariant.elevated
        ? [
            BoxShadow(
              color: cs.shadow.withValues(alpha: 0.04), // Ultra soft shadow
              blurRadius: 24,
              offset: const Offset(0, 8),
            ),
          ]
        : null;

    final body = child != null
        ? Padding(padding: padding, child: child)
        : _buildSlots(padding);

    return Container(
      decoration: BoxDecoration(
        color: bgColor,
        border: border,
        borderRadius: borderRadius,
        boxShadow: shadows,
      ),
      clipBehavior: Clip.antiAlias,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: borderRadius,
          child: media == null
              ? body
              : Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [media!, body],
                ),
        ),
      ),
    );
  }

  Widget _buildSlots(EdgeInsetsGeometry padding) {
    final hasContent = header != null || content != null || actions != null;
    if (!hasContent) return const SizedBox.shrink();

    return Padding(
      padding: padding,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ?header,
          if (header != null && content != null) const SizedBox(height: 8),
          ?content,
          if (actions != null) ...[
            const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
            actions!,
          ],
        ],
      ),
    );
  }
}
