import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_graphics/casacrew_graphics.dart';
import 'package:casacrew_home/l10n/home_localizations.dart';
import 'package:flutter/material.dart';

/// Galleria dei template, comune a Studio Grafiche e Contenuti social.
/// [thumbnailFor] disegna la miniatura di un template (null = non ancora
/// disegnabile, "In arrivo").
class StudioTemplateGallery extends StatelessWidget {
  const StudioTemplateGallery({
    super.key,
    required this.templates,
    required this.selectedId,
    required this.failed,
    required this.thumbnailFor,
    required this.onSelected,
    required this.onRetry,
  });

  final List<GraphicTemplate> templates;
  final String selectedId;
  final bool failed;
  final GraphicSpec? Function(GraphicTemplate template) thumbnailFor;
  final ValueChanged<String> onSelected;
  final VoidCallback onRetry;

  Widget _card(HomeLocalizations l10n, GraphicTemplate template) {
    final thumbnail = thumbnailFor(template);
    final available = thumbnail != null;
    final selected = selectedId == template.id;
    return CrewMediaCard(
      media: thumbnail != null
          ? Center(child: GraphicPreview(spec: thumbnail))
          : null,
      badgeLabel: !available
          ? l10n.studioTemplateComingSoon
          : selected
          ? l10n.studioTemplateSelected
          : null,
      badgeTone: selected ? CrewStatusTone.success : CrewStatusTone.neutral,
      title: template.name,
      subtitle: template.description,
      isSelected: selected,
      onTap: available && !selected ? () => onSelected(template.id) : null,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = HomeLocalizations.of(context)!;
    if (failed) {
      return CrewErrorState(
        title: l10n.studioTemplatesErrorTitle,
        message: l10n.studioTemplatesErrorMessage,
        retryLabel: l10n.studioRetry,
        onRetry: onRetry,
      );
    }
    if (templates.isEmpty) return const CrewLoading();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (var i = 0; i < templates.length; i++) ...[
                  if (i > 0)
                    const SizedBox(width: CasacrewSpacing.kCasacrewSpacingM),
                  SizedBox(
                    width: CrewBreakpoints.mediaCardWidth,
                    child: _card(l10n, templates[i]),
                  ),
                ],
              ],
            ),
          ),
        ),
        const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
        CrewGlass(
          borderRadius: CasacrewRadius.brPanel,
          padding: const EdgeInsets.all(CasacrewSpacing.kCasacrewSpacingM),
          child: CrewText.bodySmall(l10n.studioTemplateHint),
        ),
      ],
    );
  }
}
