import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:casacrew_home/l10n/home_localizations.dart';
import 'package:flutter/material.dart';

/// Avviso mostrato nella sezione firma di Studio/Social per chiarire che
/// ritratto e logo arrivano dal Profilo e vanno modificati lì.
class SignatureMediaProfileNotice extends StatelessWidget {
  const SignatureMediaProfileNotice({
    super.key,
    required this.onOpenProfile,
  });

  final VoidCallback onOpenProfile;

  @override
  Widget build(BuildContext context) {
    final l10n = HomeLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        CrewInlineNotice(
          tone: CrewNoticeTone.info,
          message: l10n.studioSignatureMediaNote,
        ),
        const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
        CrewButton(
          label: l10n.studioEditMediaInProfileButton,
          style: CrewButtonStyle.secondary,
          expand: true,
          onPressed: onOpenProfile,
        ),
      ],
    );
  }
}
