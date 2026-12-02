import 'package:flutter/material.dart';

import '../../../studio_shared/studio_signature_editor.dart';
import '../../event/studio_event.dart';
import '../../uimodel/studio_state.dart';

/// "La tua firma" di Studio Grafiche: l'editor comune collegato agli eventi
/// dello Studio.
class StudioSignatureSection extends StatelessWidget {
  const StudioSignatureSection({
    super.key,
    required this.data,
    required this.onIntent,
  });

  final StudioData data;
  final void Function(StudioIntent intent) onIntent;

  @override
  Widget build(BuildContext context) => StudioSignatureEditor(
    signature: data.draft.signature,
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
    onRestoreDemo: data.hasSavedSignature
        ? null
        : () => onIntent(const StudioDemoSignatureRequested()),
    onRemovePortrait: () => onIntent(const StudioPortraitRemoved()),
    onRemoveLogo: () => onIntent(const StudioLogoRemoved()),
    onResetPortrait: () => onIntent(const StudioPortraitPositionReset()),
    onOtherPlatinumLogo: () =>
        onIntent(const StudioOtherPlatinumLogoRequested()),
  );
}
