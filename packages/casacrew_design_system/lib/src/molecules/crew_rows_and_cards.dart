import 'package:flutter/material.dart';
import '../atomic/crew_avatar.dart';
import '../atomic/crew_status_chip.dart';
import '../atomic/crew_text.dart';
import '../particles/crew_glass.dart';
import '../theme/app_theme.dart';
import '../tokens/casacrew_border_width.dart';
import '../tokens/casacrew_radius.dart';
import '../tokens/casacrew_spacing.dart';
import '../tokens/casacrew_icon_size.dart';

/// List row item with leading avatar/icon, title, subtitle, and optional status chip or chevron.
class CrewListRow extends StatelessWidget {
  final String title;
  final String? subtitle;
  final Widget? leading;
  final Widget? trailing;
  final VoidCallback? onTap;
  final bool showChevron;

  const CrewListRow({
    super.key,
    required this.title,
    this.subtitle,
    this.leading,
    this.trailing,
    this.onTap,
    this.showChevron = true,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final crew = Theme.of(context).extension<CrewColors>() ?? CrewColors.dark;
    final effectiveTrailing = trailing ??
        (showChevron && onTap != null
            ? Icon(
                Icons.chevron_right_rounded,
                size: 18,
                color: crew.textSecondary,
              )
            : null);

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Row(
            children: [
              if (leading != null) ...[
                leading!,
                const SizedBox(width: 12),
              ],
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CrewText.titleMedium(
                      title,
                      color: scheme.onSurface,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    if (subtitle != null) ...[
                      const SizedBox(height: 3),
                      CrewText.bodySmall(
                        subtitle!,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ],
                ),
              ),
              if (effectiveTrailing != null) ...[
                const SizedBox(width: 12),
                effectiveTrailing,
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// Groups multiple [CrewListRow]s inside a single [CrewGlass] panel with hairline dividers.
class CrewListPanel extends StatelessWidget {
  final List<Widget> children;
  final CrewGlassLevel level;

  const CrewListPanel({
    super.key,
    required this.children,
    this.level = CrewGlassLevel.panel,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return CrewGlass(
      level: level,
      borderRadius: CasacrewRadius.brPanel,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var i = 0; i < children.length; i++) ...[
            if (i > 0)
              Divider(
                height: 1,
                thickness: 1,
                color: scheme.outlineVariant,
              ),
            children[i],
          ],
        ],
      ),
    );
  }
}

/// Key-value row with left label and right tabular-figure value.
class CrewKeyValueRow extends StatelessWidget {
  final String label;
  final String value;
  final bool showTopDivider;

  const CrewKeyValueRow({
    super.key,
    required this.label,
    required this.value,
    this.showTopDivider = true,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final crew = Theme.of(context).extension<CrewColors>() ?? CrewColors.dark;

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        border: showTopDivider
            ? Border(
                top: BorderSide(
                  color: scheme.outlineVariant,
                  width: CasacrewBorderWidth.kCasacrewBorderWidthThin,
                ),
              )
            : null,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: CrewText.bodyMedium(
              label,
              color: crew.textSecondary,
            ),
          ),
          const SizedBox(width: 12),
          CrewText.bodyMedium(
            value,
            color: scheme.onSurface,
            tabularFigures: true,
          ),
        ],
      ),
    );
  }
}

/// Media card for recent items, gallery, and templates.
enum CrewMediaFormat { square, vertical, story }

class CrewMediaCard extends StatelessWidget {
  final Widget? media;
  final String? badgeLabel;
  final CrewStatusTone badgeTone;
  final String title;
  final String? subtitle;
  final String? priceOrMetric;
  final Widget? action;
  final bool detailsOnMedia;
  final CrewMediaFormat mediaFormat;
  final bool isSelected;
  final VoidCallback? onTap;

  const CrewMediaCard({
    super.key,
    this.media,
    this.badgeLabel,
    this.badgeTone = CrewStatusTone.neutral,
    required this.title,
    this.subtitle,
    this.priceOrMetric,
    this.action,
    this.detailsOnMedia = false,
    this.mediaFormat = CrewMediaFormat.vertical,
    this.isSelected = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final crew = Theme.of(context).extension<CrewColors>() ?? CrewColors.dark;

    return CrewGlass(
      borderRadius: CasacrewRadius.brPanel,
      borderColor: isSelected ? crew.link : null,
      child: InkWell(
        onTap: onTap,
        child: detailsOnMedia
            ? AspectRatio(
                aspectRatio: _mediaAspectRatio,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    media ?? _fallbackMedia(showIcon: true),
                    if (badgeLabel != null)
                      Positioned(
                        top: CasacrewSpacing.kCasacrewSpacingM,
                        right: CasacrewSpacing.kCasacrewSpacingM,
                        child: CrewStatusChip(
                          label: badgeLabel!,
                          tone: badgeTone,
                          showDot: false,
                          backgroundColor: crew.glassOverlay,
                        ),
                      ),
                    Align(
                      alignment: Alignment.bottomCenter,
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(
                          CasacrewSpacing.kCasacrewSpacingM,
                        ),
                        color: Theme.of(context)
                            .colorScheme
                            .scrim
                            .withValues(alpha: 0.94),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: _details(onMedia: true),
                        ),
                      ),
                    ),
                  ],
                ),
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(
                    height: 128,
                    width: double.infinity,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        media ?? _fallbackMedia(),
                        if (badgeLabel != null)
                          Positioned(
                            top: 12,
                            right: 12,
                            child: CrewStatusChip(
                              label: badgeLabel!,
                              tone: badgeTone,
                              showDot: false,
                              backgroundColor: crew.glassOverlay,
                            ),
                          ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: _details(onMedia: false),
                    ),
                  ),
                ],
              ),
      ),
    );
  }

  double get _mediaAspectRatio => switch (mediaFormat) {
    CrewMediaFormat.square => 1,
    CrewMediaFormat.vertical => 4 / 5,
    CrewMediaFormat.story => 9 / 16,
  };

  Widget _fallbackMedia({bool showIcon = false}) => Container(
    decoration: const BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [Color(0xFF35507F), Color(0xFF1B2438)],
      ),
    ),
    child: showIcon
        ? const Center(
            child: Icon(
              Icons.image_outlined,
              size: CasacrewIconSize.xxl,
              color: Colors.white,
            ),
          )
        : null,
  );

  List<Widget> _details({required bool onMedia}) => [
    CrewText.titleMedium(
      title,
      color: onMedia ? Colors.white : null,
      maxLines: onMedia ? 2 : null,
      overflow: onMedia ? TextOverflow.ellipsis : null,
    ),
    if (subtitle != null) ...[
      const SizedBox(height: CasacrewSpacing.kCasacrewSpacingXS),
      CrewText.bodySmall(
        subtitle!,
        color: onMedia ? Colors.white : null,
        maxLines: onMedia ? 2 : null,
        overflow: onMedia ? TextOverflow.ellipsis : null,
      ),
    ],
    if (priceOrMetric != null) ...[
      const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
      CrewText.titleMedium(
        priceOrMetric!,
        tabularFigures: true,
        color: onMedia ? Colors.white : null,
      ),
    ],
    if (action != null) ...[
      const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
      action!,
    ],
  ];
}

/// Highlight card showing what matters now with a single next action.
class CrewHighlightCard extends StatelessWidget {
  final String kicker;
  final String title;
  final String? subtitle;
  final String? actionLabel;
  final VoidCallback? onActionPressed;

  const CrewHighlightCard({
    super.key,
    required this.kicker,
    required this.title,
    this.subtitle,
    this.actionLabel,
    this.onActionPressed,
  });

  @override
  Widget build(BuildContext context) {
    final crew = Theme.of(context).extension<CrewColors>() ?? CrewColors.dark;

    return CrewGlass(
      borderRadius: CasacrewRadius.brPanel,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          CrewText.labelMedium(kicker, color: crew.link),
          const SizedBox(height: 5),
          CrewText.titleMedium(title),
          if (subtitle != null) ...[
            const SizedBox(height: 5),
            CrewText.bodySmall(subtitle!),
          ],
          if (actionLabel != null && onActionPressed != null) ...[
            const SizedBox(height: 10),
            GestureDetector(
              onTap: onActionPressed,
              child: CrewText.labelLarge(
                actionLabel!,
                color: crew.link,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// Tone options for [CrewInlineNotice].
enum CrewNoticeTone { info, warning, error }

/// Contextual inline notice displayed next to related content.
class CrewInlineNotice extends StatelessWidget {
  final String message;
  final CrewNoticeTone tone;

  const CrewInlineNotice({
    super.key,
    required this.message,
    this.tone = CrewNoticeTone.info,
  });

  @override
  Widget build(BuildContext context) {
    final crew = Theme.of(context).extension<CrewColors>() ?? CrewColors.dark;
    final palette = switch (tone) {
      CrewNoticeTone.info => crew.info,
      CrewNoticeTone.warning => crew.warning,
      CrewNoticeTone.error => crew.danger,
    };

    return CrewGlass(
      borderRadius: CasacrewRadius.brNotice,
      borderColor: palette.border,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: CrewText.bodyMedium(
        message,
        color: palette.fg,
      ),
    );
  }
}

/// Action card for launching a tool or admin section.
class CrewActionCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final String actionLabel;
  final VoidCallback? onTap;

  const CrewActionCard({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    this.actionLabel = 'Apri →',
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final crew = Theme.of(context).extension<CrewColors>() ?? CrewColors.dark;

    return CrewGlass(
      borderRadius: CasacrewRadius.brPanel,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              CrewAvatar(icon: icon),
              const SizedBox(height: 12),
              CrewText.titleMedium(title),
              const SizedBox(height: 3),
              CrewText.bodySmall(subtitle),
              const SizedBox(height: 12),
              CrewText.labelLarge(
                actionLabel,
                color: crew.link,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
