import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:casacrew_home/l10n/home_localizations.dart';
import 'package:flutter/material.dart';

class RecentHeaderSection extends StatelessWidget {
  const RecentHeaderSection({
    super.key,
    required this.onNewWork,
    this.isWide = false,
  });

  final VoidCallback onNewWork;
  final bool isWide;

  @override
  Widget build(BuildContext context) {
    final l10n = HomeLocalizations.of(context)!;
    final copy = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CrewText.labelSmall(l10n.recentEyebrow),
        const SizedBox(height: CasacrewSpacing.kCasacrewSpacingXS),
        CrewText.headlineLarge(l10n.recentHeading),
      ],
    );
    final action = CrewButton(
      label: l10n.recentNewWork,
      icon: Icons.add,
      style: CrewButtonStyle.primary,
      expand: true,
      onPressed: onNewWork,
    );

    if (!isWide) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          copy,
          const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
          action,
        ],
      );
    }
    return Row(
      children: [
        Expanded(child: copy),
        const SizedBox(width: CasacrewSpacing.kCasacrewSpacingL),
        SizedBox(width: CrewBreakpoints.headerActionWidth, child: action),
      ],
    );
  }
}
