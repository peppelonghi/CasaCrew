import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:casacrew_home/l10n/home_localizations.dart';
import 'package:flutter/material.dart';

/// Card mostrata nella sezione firma quando l'utente non ha ancora salvato
/// una firma nel profilo, con rimando diretto alla configurazione.
class MissingSignatureCard extends StatelessWidget {
  const MissingSignatureCard({
    super.key,
    required this.onCreateSignature,
  });

  final VoidCallback onCreateSignature;

  @override
  Widget build(BuildContext context) {
    final l10n = HomeLocalizations.of(context)!;
    return CrewGlass(
      borderRadius: CasacrewRadius.brPanel,
      padding: const EdgeInsets.all(CasacrewSpacing.kCasacrewSpacingM),
      child: CrewEmptyState(
        icon: Icons.badge_outlined,
        title: l10n.studioMissingSignatureTitle,
        message: l10n.studioMissingSignatureMessage,
        actionLabel: l10n.studioCreateSignatureButton,
        onAction: onCreateSignature,
      ),
    );
  }
}
