import 'package:flutter/material.dart';
import '../atomic/crew_avatar.dart';
import '../atomic/crew_status_chip.dart';
import '../atomic/crew_text.dart';
import '../components/crew_icon_button.dart';
import '../particles/crew_glass.dart';
import '../theme/app_theme.dart';
import '../tokens/casacrew_border_width.dart';
import '../tokens/casacrew_radius.dart';
import '../tokens/casacrew_spacing.dart';

/// Circular profile avatar button used in mobile headers.
class CrewProfileButton extends StatelessWidget {
  final String initials;
  final String label;
  final VoidCallback onTap;

  const CrewProfileButton({
    super.key,
    required this.initials,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final crew = Theme.of(context).extension<CrewColors>() ?? CrewColors.dark;
    final hasInitials = initials.isNotEmpty;

    return Semantics(
      button: true,
      label: label,
      child: Material(
        color: Colors.transparent,
        shape: const CircleBorder(),
        child: InkWell(
          onTap: onTap,
          customBorder: const CircleBorder(),
          child: CrewAvatar(
            initials: hasInitials ? initials : null,
            icon: hasInitials ? null : Icons.person_outline_rounded,
            size: 40,
            borderColor: crew.link.withValues(alpha: 0.7),
            iconColor: scheme.onSurface,
          ),
        ),
      ),
    );
  }
}

/// Provides an optional trailing profile action for mobile headers.
class CrewHeaderProfileScope extends InheritedWidget {
  final Widget profileAction;

  const CrewHeaderProfileScope({
    super.key,
    required this.profileAction,
    required super.child,
  });

  static Widget? maybeOf(BuildContext context) => context
      .dependOnInheritedWidgetOfExactType<CrewHeaderProfileScope>()
      ?.profileAction;

  @override
  bool updateShouldNotify(CrewHeaderProfileScope oldWidget) =>
      profileAction != oldWidget.profileAction;
}

/// Section home header: brand mark, optional trailing action, Headline Large title, and context subtitle.
class CrewHomeHeader extends StatelessWidget {
  final String brand;
  final String title;
  final String? subtitle;
  final Widget? trailing;
  final String? eyebrow;
  final CrewStatusChip? statusChip;

  const CrewHomeHeader({
    super.key,
    this.brand = 'CASA CREW',
    required this.title,
    this.subtitle,
    this.trailing,
    this.eyebrow,
    this.statusChip,
  });

  @override
  Widget build(BuildContext context) {
    final profileAction = CrewHeaderProfileScope.maybeOf(context);
    return CrewGlass(
      borderRadius: CasacrewRadius.brPanel,
      padding: const EdgeInsets.all(14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CrewText.brand(brand),
              if (trailing != null || profileAction != null)
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ?trailing,
                    if (trailing != null && profileAction != null)
                      const SizedBox(width: CasacrewSpacing.kCasacrewSpacingS),
                    ?profileAction,
                  ],
                ),
            ],
          ),
          const SizedBox(height: 10),
          if (eyebrow != null) ...[
            CrewText.labelSmall(eyebrow!),
            const SizedBox(height: CasacrewSpacing.kCasacrewSpacingXS),
          ],
          CrewText.headlineLarge(title),
          if (subtitle != null) ...[
            const SizedBox(height: 3),
            CrewText.bodyMedium(subtitle!),
          ],
          if (statusChip != null) ...[
            const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
            statusChip!,
          ],
        ],
      ),
    );
  }
}

/// Uppercase section header with bottom hairline divider.
class CrewSectionHeader extends StatelessWidget {
  final String title;

  const CrewSectionHeader(this.title, {super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final crew = Theme.of(context).extension<CrewColors>() ?? CrewColors.dark;

    return Padding(
      padding: const EdgeInsets.only(
        top: CasacrewSpacing.kCasacrewSpacingL,
        bottom: CasacrewSpacing.kCasacrewSpacingS,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CrewText.brand(title.toUpperCase(), color: crew.textSecondary),
          const SizedBox(height: CasacrewSpacing.kCasacrewSpacingXS),
          Divider(
            height: CasacrewBorderWidth.kCasacrewBorderWidthThin,
            color: scheme.outlineVariant,
          ),
        ],
      ),
    );
  }
}

/// Auth screen header: brand mark (`CASA CREW`), Headline Large heading, and subtitle.
class CrewAuthHeader extends StatelessWidget {
  final String brand;
  final String heading;
  final String subtitle;

  const CrewAuthHeader({
    super.key,
    this.brand = 'CASA CREW',
    required this.heading,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: CasacrewSpacing.kCasacrewSpacingXS,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          CrewText.brand(brand),
          const SizedBox(height: CasacrewSpacing.kCasacrewSpacingXS),
          CrewText.headlineLarge(heading),
          const SizedBox(height: CasacrewSpacing.kCasacrewSpacingXS),
          CrewText.bodyMedium(subtitle),
        ],
      ),
    );
  }
}

/// Detail and multi-step flow app bar in glass style.
class CrewAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final VoidCallback? onLeadingPressed;
  final IconData leadingIcon;
  final String leadingSemanticLabel;
  final List<Widget> actions;
  final CrewStatusChip? statusChip;
  final String? flowContextLabel;
  final List<String>? flowSteps;
  final int currentStepIndex;

  const CrewAppBar({
    super.key,
    this.title,
    this.onLeadingPressed,
    this.leadingIcon = Icons.arrow_back_rounded,
    this.leadingSemanticLabel = 'Indietro',
    this.actions = const [],
    this.statusChip,
  }) : flowContextLabel = null,
       flowSteps = null,
       currentStepIndex = 0;

  const CrewAppBar.flow({
    super.key,
    required String this.title,
    required String this.flowContextLabel,
    required List<String> this.flowSteps,
    required this.currentStepIndex,
    this.onLeadingPressed,
    this.leadingIcon = Icons.close_rounded,
    this.leadingSemanticLabel = 'Chiudi',
  }) : actions = const [],
       statusChip = null;

  @override
  Size get preferredSize {
    final hasTitle = title != null && title!.isNotEmpty;
    final hasFlow = flowSteps != null && flowSteps!.isNotEmpty;
    if (!hasTitle && statusChip == null && !hasFlow) {
      return const Size.fromHeight(72);
    }
    var height = 80.0;
    if (statusChip != null) height += 38;
    if (hasTitle) height += 42;
    if (hasFlow) height += 36;
    return Size.fromHeight(height);
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final crew = Theme.of(context).extension<CrewColors>() ?? CrewColors.dark;
    final isFlow = flowSteps != null;
    final hasTitle = title != null && title!.isNotEmpty;

    return SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                CrewIconButton(
                  icon: leadingIcon,
                  semanticLabel: leadingSemanticLabel,
                  onPressed: onLeadingPressed,
                ),
                if (flowContextLabel != null) ...[
                  const SizedBox(width: 10),
                  Expanded(child: CrewText.bodyMedium(flowContextLabel!)),
                ] else ...[
                  const Spacer(),
                  for (var i = 0; i < actions.length; i++) ...[
                    if (i > 0) const SizedBox(width: 10),
                    actions[i],
                  ],
                ],
              ],
            ),
            if (statusChip != null) ...[
              const SizedBox(height: 10),
              statusChip!,
            ],
            if (hasTitle) ...[
              SizedBox(height: statusChip != null ? 6 : 10),
              CrewText.headlineSmall(title!),
            ],
            if (isFlow && flowSteps!.isNotEmpty) ...[
              const SizedBox(height: 10),
              Row(
                children: [
                  for (var i = 0; i < flowSteps!.length; i++) ...[
                    if (i > 0) const SizedBox(width: 6),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            height: 4,
                            decoration: BoxDecoration(
                              color: i <= currentStepIndex
                                  ? crew.link
                                  : scheme.outlineVariant,
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                          const SizedBox(height: 6),
                          CrewText.labelSmall(
                            flowSteps![i],
                            color: i == currentStepIndex
                                ? scheme.onSurface
                                : crew.textSecondary,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
