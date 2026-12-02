import 'package:flutter/material.dart';
import '../atomic/crew_text.dart';
import '../particles/crew_glass.dart';
import '../theme/app_theme.dart';
import '../tokens/casacrew_icon_size.dart';
import '../tokens/casacrew_radius.dart';
import '../tokens/casacrew_spacing.dart';

/// Saved draft: graphic thumbnail, two-line caption, meta line and date.
class CrewDraftCard extends StatelessWidget {
  final ImageProvider? thumbnail;
  final Widget? badge;
  final String caption;
  final String meta;
  final String date;
  final VoidCallback? onTap;
  final List<Widget> actions;

  const CrewDraftCard({
    super.key,
    this.thumbnail,
    this.badge,
    required this.caption,
    required this.meta,
    required this.date,
    this.onTap,
    this.actions = const [],
  });

  static const double _thumbnailWidth = 88;
  static const double _thumbnailHeight = 110;

  @override
  Widget build(BuildContext context) {
    final crew = Theme.of(context).extension<CrewColors>() ?? CrewColors.dark;
    final placeholder = ColoredBox(
      color: crew.fieldFill,
      child: Icon(
        Icons.image_outlined,
        size: CasacrewIconSize.l,
        color: crew.textSecondary,
      ),
    );

    return CrewGlass(
      borderRadius: CasacrewRadius.brPanel,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: CasacrewRadius.brS,
                  child: SizedBox(
                    width: _thumbnailWidth,
                    height: _thumbnailHeight,
                    child: thumbnail == null
                        ? placeholder
                        : Image(
                            image: thumbnail!,
                            fit: BoxFit.cover,
                            errorBuilder: (_, _, _) => placeholder,
                          ),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (badge != null) ...[
                        badge!,
                        const SizedBox(height: CasacrewSpacing.kCasacrewSpacingXS),
                      ],
                      CrewText.titleSmall(
                        caption,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
                      CrewText.bodySmall(meta),
                      const SizedBox(height: CasacrewSpacing.kCasacrewSpacingXS),
                      CrewText.bodySmall(date),
                    ],
                  ),
                ),
                if (actions.isNotEmpty) ...[
                  const SizedBox(width: CasacrewSpacing.kCasacrewSpacingS),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: actions,
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
