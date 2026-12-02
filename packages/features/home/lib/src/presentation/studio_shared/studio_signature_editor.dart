import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:casacrew_home/l10n/home_localizations.dart';
import 'package:flutter/material.dart';

import 'package:casacrew_domain/casacrew_domain.dart';

import 'signature_edit.dart';
import 'studio_image_kind.dart';
import 'studio_image_picker.dart';
import 'studio_portrait_controls.dart';
import 'studio_upload_tile.dart';


/// "La tua firma" di Studio Grafiche: dati agente, ritratto con controlli e
/// logo. Non conosce i viewmodel: riceve la firma e richiama i callback.
class StudioSignatureEditor extends StatefulWidget {
  const StudioSignatureEditor({
    super.key,
    required this.signature,
    required this.onChanged,
    required this.onRestoreDemo,
    required this.onRemovePortrait,
    required this.onRemoveLogo,
    required this.onResetPortrait,
    required this.onOtherPlatinumLogo,
  });

  final DraftSignature signature;
  final ValueChanged<SignatureEdit> onChanged;
  final VoidCallback? onRestoreDemo;
  final VoidCallback onRemovePortrait;
  final VoidCallback onRemoveLogo;
  final VoidCallback onResetPortrait;
  final VoidCallback onOtherPlatinumLogo;

  @override
  State<StudioSignatureEditor> createState() => _StudioSignatureEditorState();
}

class _StudioSignatureEditorState extends State<StudioSignatureEditor> {
  DraftSignature get _s => widget.signature;

  late final TextEditingController _nameController = TextEditingController(
    text: _s.name ?? '',
  );
  late final TextEditingController _contactController = TextEditingController(
    text: _s.contact ?? '',
  );
  late final TextEditingController _roleController = TextEditingController(
    text: _s.role ?? '',
  );

  @override
  void didUpdateWidget(covariant StudioSignatureEditor oldWidget) {
    super.didUpdateWidget(oldWidget);
    _syncController(_nameController, _s.name ?? '');
    _syncController(_contactController, _s.contact ?? '');
    _syncController(_roleController, _s.role ?? '');
  }

  void _syncController(TextEditingController controller, String value) {
    if (controller.text != value) {
      controller.text = value;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _contactController.dispose();
    _roleController.dispose();
    super.dispose();
  }

  Future<void> _pickPortrait() async {
    final ref = await pickValidatedStudioImage(
      context,
      kind: StudioImageKind.portrait,
    );
    if (ref == null || !mounted) return;
    widget.onChanged(SignatureEdit(portraitUrl: ref));
  }

  Future<void> _pickLogo() async {
    final ref = await pickValidatedStudioImage(
      context,
      kind: StudioImageKind.logo,
    );
    if (ref == null || !mounted) return;
    widget.onChanged(SignatureEdit(logoUrl: ref));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = HomeLocalizations.of(context)!;
    final hasPortrait = _s.portraitUrl != null;
    final hasLogo = _s.logoUrl != null;
    final logoOnDark = _s.logoOnDark ?? false;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        CrewGlass(
          borderRadius: CasacrewRadius.brPanel,
          padding: const EdgeInsets.all(CasacrewSpacing.kCasacrewSpacingM),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              if (widget.onRestoreDemo != null) ...[
                CrewButton(
                  label: l10n.studioSignatureRestoreDemo,
                  style: CrewButtonStyle.secondary,
                  expand: true,
                  onPressed: widget.onRestoreDemo,
                ),
                const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
              ],
              CrewText.bodySmall(l10n.studioSignaturePortraitNote),
              const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
              CrewTextField(
                label: l10n.studioBrandNameLabel,
                controller: _nameController,
                maxLength: SignatureLimits.name,
                onChanged: (v) =>
                    widget.onChanged(SignatureEdit(name: v)),
              ),
              const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
              CrewTextField(
                label: l10n.studioBrandContactLabel,
                controller: _contactController,
                hintText: l10n.studioBrandContactHint,
                maxLength: SignatureLimits.contact,
                onChanged: (v) =>
                    widget.onChanged(SignatureEdit(contact: v)),
              ),
              const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
              CrewTextField(
                label: l10n.studioBrandRoleLabel,
                controller: _roleController,
                hintText: l10n.studioBrandRoleHint,
                maxLength: SignatureLimits.role,
                onChanged: (v) =>
                    widget.onChanged(SignatureEdit(role: v)),
              ),
              const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
              StudioUploadTile(
                title: hasPortrait
                    ? l10n.studioReplacePortrait
                    : l10n.studioUploadPortrait,
                subtitle: hasPortrait
                    ? l10n.studioPortraitLoaded
                    : l10n.studioPortraitHint,
                onTap: _pickPortrait,
              ),
              if (hasPortrait) ...[
                const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
                Center(
                  child: CrewButton(
                    label: l10n.studioRemovePortrait,
                    style: CrewButtonStyle.text,
                    onPressed: widget.onRemovePortrait,
                  ),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
        StudioPortraitControls(
          signature: _s,
          onChanged: widget.onChanged,
          onReset: widget.onResetPortrait,
        ),
        const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
        CrewGlass(
          borderRadius: CasacrewRadius.brPanel,
          padding: const EdgeInsets.all(CasacrewSpacing.kCasacrewSpacingM),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              StudioUploadTile(
                title: hasLogo ? l10n.studioReplaceLogo : l10n.studioUploadLogo,
                subtitle: hasLogo ? l10n.studioLogoLoaded : l10n.studioLogoHint,
                onTap: _pickLogo,
              ),
              if (hasLogo) ...[
                const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
                Center(
                  child: CrewButton(
                    label: l10n.studioRemoveLogo,
                    style: CrewButtonStyle.text,
                    onPressed: widget.onRemoveLogo,
                  ),
                ),
              ],
              const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
              CrewSwitchRow(
                label: l10n.studioLogoOnDarkLabel,
                value: logoOnDark,
                onChanged: (v) =>
                    widget.onChanged(SignatureEdit(logoOnDark: v)),
              ),
              const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
              Center(
                child: CrewButton(
                  label: l10n.studioTryOtherPlatinumLogo,
                  style: CrewButtonStyle.text,
                  onPressed: widget.onOtherPlatinumLogo,
                ),
              ),
              const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
              CrewText.bodySmall(l10n.studioSignatureFooter),
            ],
          ),
        ),
      ],
    );
  }
}
