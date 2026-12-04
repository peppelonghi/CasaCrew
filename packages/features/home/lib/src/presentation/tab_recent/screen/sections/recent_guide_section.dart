import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:casacrew_home/l10n/home_localizations.dart';
import 'package:flutter/material.dart';

import '../../event/recent_event.dart';

/// "Un passo alla volta." banner for tutorials and Guides & Lab.
class RecentGuideSection extends StatelessWidget {
  const RecentGuideSection({
    super.key,
    required this.onIntent,
    this.isWide = false,
  });

  final void Function(RecentIntent intent) onIntent;
  final bool isWide;

  @override
  Widget build(BuildContext context) {
    final l10n = HomeLocalizations.of(context)!;
    const orb = CrewAvatar(icon: Icons.menu_book_outlined);

    final copy = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CrewText.titleMedium(l10n.recentGuideTitle),
        const SizedBox(height: CasacrewSpacing.kCasacrewSpacingXS),
        CrewText.bodyMedium(l10n.recentGuideBody),
      ],
    );

    final cta = CrewButton(
      label: l10n.recentGuideCta,
      style: CrewButtonStyle.secondary,
      onPressed: () => onIntent(const RecentGuideRequested()),
    );

    return Padding(
      padding: const EdgeInsets.only(top: CasacrewSpacing.kCasacrewSpacingXL),
      child: CrewGlass(
        borderRadius: CasacrewRadius.brPanel,
        padding: EdgeInsets.symmetric(
          horizontal: isWide
              ? CasacrewSpacing.kCasacrewSpacingL
              : CasacrewSpacing.kCasacrewSpacingM,
          vertical: CasacrewSpacing.kCasacrewSpacingM,
        ),
        child: isWide
            ? Row(
                children: [
                  orb,
                  const SizedBox(width: CasacrewSpacing.kCasacrewSpacingM),
                  Expanded(child: copy),
                  const SizedBox(width: CasacrewSpacing.kCasacrewSpacingM),
                  cta,
                ],
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      orb,
                      const SizedBox(width: CasacrewSpacing.kCasacrewSpacingM),
                      Expanded(child: copy),
                    ],
                  ),
                  const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
                  Padding(padding: const EdgeInsets.only(left: 60), child: cta),
                ],
              ),
      ),
    );
  }
}
