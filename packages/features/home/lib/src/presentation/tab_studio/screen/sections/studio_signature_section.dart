import 'package:flutter/material.dart';

import '../../../studio_shared/missing_signature_card.dart';
import '../../../studio_shared/studio_signature_editor.dart';
import '../../event/studio_event.dart';
import '../../uimodel/studio_state.dart';

/// "La tua firma" di Studio Grafiche: l'editor comune collegato agli eventi
/// dello Studio, oppure il rimando al Profilo se la firma non è configurata.
class StudioSignatureSection extends StatelessWidget {
  const StudioSignatureSection({
    super.key,
    required this.data,
    required this.onIntent,
  });

  final StudioData data;
  final void Function(StudioIntent intent) onIntent;

  @override
  Widget build(BuildContext context) {
    if (!data.hasSavedSignature) {
      return MissingSignatureCard(
        onCreateSignature: () =>
            onIntent(const StudioCreateSignatureRequested()),
      );
    }
    return StudioSignatureEditor(
      signature: data.draft.signature,
      hasProfilePortrait: data.hasProfilePortrait,
      hasProfileLogo: data.hasProfileLogo,
      onOpenProfile: () => onIntent(const StudioCreateSignatureRequested()),
      onChanged: (e) => onIntent(
        StudioSignatureChanged(
          brandName: e.name,
          brandRole: e.role,
          brandContact: e.contact,
          portraitUrl: e.portraitUrl,
          portraitScale: e.portraitScale,
          portraitX: e.portraitX,
          portraitY: e.portraitY,
          logoUrl: e.logoUrl,
          logoOnDark: e.logoOnDark,
        ),
      ),
      onRemovePortrait: () => onIntent(const StudioPortraitRemoved()),
      onRestorePortrait: () => onIntent(const StudioPortraitRestored()),
      onRemoveLogo: () => onIntent(const StudioLogoRemoved()),
      onRestoreLogo: () => onIntent(const StudioLogoRestored()),
      onResetPortrait: () => onIntent(const StudioPortraitPositionReset()),
      onOtherPlatinumLogo: () =>
          onIntent(const StudioOtherPlatinumLogoRequested()),
    );
  }
}
