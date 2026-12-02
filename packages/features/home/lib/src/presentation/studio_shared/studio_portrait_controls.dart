import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_home/l10n/home_localizations.dart';
import 'package:flutter/material.dart';

import 'signature_edit.dart';

/// "Regola il ritratto": dimensione e posizione, comune ai due tab
/// (vecchia app: `PortraitControls`).
class StudioPortraitControls extends StatelessWidget {
  const StudioPortraitControls({
    super.key,
    required this.signature,
    required this.onChanged,
    required this.onReset,
  });

  final DraftSignature signature;
  final ValueChanged<SignatureEdit> onChanged;
  final VoidCallback onReset;

  @override
  Widget build(BuildContext context) {
    final l10n = HomeLocalizations.of(context)!;
    final scale = signature.portraitScale ?? 100;
    final x = signature.portraitX ?? 0;
    final y = signature.portraitY ?? 0;
    return CrewGlass(
      borderRadius: CasacrewRadius.brPanel,
      padding: const EdgeInsets.all(CasacrewSpacing.kCasacrewSpacingM),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          CrewText.titleMedium(l10n.studioPortraitAdjustTitle),
          const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
          CrewSlider(
            label: l10n.studioPortraitScaleLabel,
            valueLabel: l10n.studioPercentValue(scale.round()),
            value: scale,
            min: 50,
            max: 200,
            onChanged: (v) => onChanged(SignatureEdit(portraitScale: v)),
          ),
          CrewSlider(
            label: l10n.studioPortraitXLabel,
            valueLabel: l10n.studioPercentValue(x.round()),
            value: x,
            min: -100,
            max: 100,
            onChanged: (v) => onChanged(SignatureEdit(portraitX: v)),
          ),
          CrewSlider(
            label: l10n.studioPortraitYLabel,
            valueLabel: l10n.studioPercentValue(y.round()),
            value: y,
            min: -100,
            max: 100,
            onChanged: (v) => onChanged(SignatureEdit(portraitY: v)),
          ),
          const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
          CrewText.bodySmall(l10n.studioPortraitAdjustNote),
          const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
          Center(
            child: CrewButton(
              label: l10n.studioResetPortraitPosition,
              style: CrewButtonStyle.text,
              onPressed: onReset,
            ),
          ),
        ],
      ),
    );
  }
}
