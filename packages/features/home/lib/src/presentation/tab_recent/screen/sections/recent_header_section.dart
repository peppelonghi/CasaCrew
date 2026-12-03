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
        const SizedBox(height: CasacrewSpacing.kCasacrewSpacingXS),
        CrewText.bodyMedium(l10n.recentSubtitle),
      ],
    );
    final action = CrewButton(
      label: l10n.recentNewWork,
      icon: Icons.add,
      style: CrewButtonStyle.primary,
      expand: !isWide,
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
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: copy),
        const SizedBox(width: CasacrewSpacing.kCasacrewSpacingL),
        Padding(
          padding: const EdgeInsets.only(top: CasacrewSpacing.kCasacrewSpacingS),
          child: action,
        ),
      ],
    );
  }
}
