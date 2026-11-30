import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:casacrew_home/l10n/home_localizations.dart';
import 'package:flutter/material.dart';

import '../../event/studio_event.dart';
import '../../uimodel/studio_image_kind.dart';
import '../../uimodel/studio_state.dart';
import '../studio_image_picker.dart';

/// Tab 3 — La tua firma: dati agente, ritratto con controlli e logo.
class StudioSignatureSection extends StatefulWidget {
  const StudioSignatureSection({
    super.key,
    required this.data,
    required this.onIntent,
  });

  final StudioData data;
  final void Function(StudioIntent intent) onIntent;

  @override
  State<StudioSignatureSection> createState() => _StudioSignatureSectionState();
}

class _StudioSignatureSectionState extends State<StudioSignatureSection> {
  late final TextEditingController _nameController = TextEditingController(
    text: widget.data.brandName,
  );
  late final TextEditingController _contactController = TextEditingController(
    text: widget.data.brandContact,
  );
  late final TextEditingController _roleController = TextEditingController(
    text: widget.data.brandRole,
  );

  @override
  void didUpdateWidget(covariant StudioSignatureSection oldWidget) {
    super.didUpdateWidget(oldWidget);
    _syncController(_nameController, widget.data.brandName);
    _syncController(_contactController, widget.data.brandContact);
    _syncController(_roleController, widget.data.brandRole);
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
    widget.onIntent(StudioSignatureChanged(portraitUrl: ref));
  }

  Future<void> _pickLogo() async {
    final ref = await pickValidatedStudioImage(
      context,
      kind: StudioImageKind.logo,
    );
    if (ref == null || !mounted) return;
    widget.onIntent(StudioSignatureChanged(logoUrl: ref));
  }

  Widget _buildUploadTile({
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) => InkWell(
    borderRadius: CasacrewRadius.brField,
    onTap: onTap,
    child: CrewGlass(
      borderRadius: CasacrewRadius.brField,
      padding: const EdgeInsets.all(CasacrewSpacing.kCasacrewSpacingM),
      child: Row(
        children: [
          const Icon(Icons.image_outlined),
          const SizedBox(width: CasacrewSpacing.kCasacrewSpacingM),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CrewText.titleSmall(title),
                CrewText.bodySmall(subtitle),
              ],
            ),
          ),
          const Icon(Icons.upload_outlined),
        ],
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final l10n = HomeLocalizations.of(context)!;
    final d = widget.data;
    final hasPortrait = d.portraitUrl != null;
    final hasLogo = d.logoUrl != null;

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
              CrewButton(
                label: l10n.studioSignatureRestoreDemo,
                style: CrewButtonStyle.secondary,
                expand: true,
                onPressed: () =>
                    widget.onIntent(const StudioDemoSignatureRequested()),
              ),
              const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
              CrewText.bodySmall(l10n.studioSignaturePortraitNote),
              const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
              CrewTextField(
                label: l10n.studioBrandNameLabel,
                controller: _nameController,
                maxLength: StudioFieldLimits.brandName,
                onChanged: (v) =>
                    widget.onIntent(StudioSignatureChanged(brandName: v)),
              ),
              const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
              CrewTextField(
                label: l10n.studioBrandContactLabel,
                controller: _contactController,
                hintText: l10n.studioBrandContactHint,
                maxLength: StudioFieldLimits.brandContact,
                onChanged: (v) =>
                    widget.onIntent(StudioSignatureChanged(brandContact: v)),
              ),
              const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
              CrewTextField(
                label: l10n.studioBrandRoleLabel,
                controller: _roleController,
                hintText: l10n.studioBrandRoleHint,
                maxLength: StudioFieldLimits.brandRole,
                onChanged: (v) =>
                    widget.onIntent(StudioSignatureChanged(brandRole: v)),
              ),
              const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
              _buildUploadTile(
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
                    onPressed: () =>
                        widget.onIntent(const StudioPortraitRemoved()),
                  ),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
        CrewGlass(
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
                valueLabel: l10n.studioPercentValue(d.portraitScale.round()),
                value: d.portraitScale,
                min: 50,
                max: 200,
                onChanged: (v) =>
                    widget.onIntent(StudioSignatureChanged(portraitScale: v)),
              ),
              CrewSlider(
                label: l10n.studioPortraitXLabel,
                valueLabel: l10n.studioPercentValue(d.portraitX.round()),
                value: d.portraitX,
                min: -100,
                max: 100,
                onChanged: (v) =>
                    widget.onIntent(StudioSignatureChanged(portraitX: v)),
              ),
              CrewSlider(
                label: l10n.studioPortraitYLabel,
                valueLabel: l10n.studioPercentValue(d.portraitY.round()),
                value: d.portraitY,
                min: -100,
                max: 100,
                onChanged: (v) =>
                    widget.onIntent(StudioSignatureChanged(portraitY: v)),
              ),
              const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
              CrewText.bodySmall(l10n.studioPortraitAdjustNote),
              const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
              Center(
                child: CrewButton(
                  label: l10n.studioResetPortraitPosition,
                  style: CrewButtonStyle.text,
                  onPressed: () =>
                      widget.onIntent(const StudioPortraitPositionReset()),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
        CrewGlass(
          borderRadius: CasacrewRadius.brPanel,
          padding: const EdgeInsets.all(CasacrewSpacing.kCasacrewSpacingM),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildUploadTile(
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
                    onPressed: () => widget.onIntent(const StudioLogoRemoved()),
                  ),
                ),
              ],
              const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
              CrewSwitchRow(
                label: l10n.studioLogoOnDarkLabel,
                value: d.logoOnDark,
                onChanged: (v) =>
                    widget.onIntent(StudioSignatureChanged(logoOnDark: v)),
              ),
              const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
              Center(
                child: CrewButton(
                  label: l10n.studioTryOtherPlatinumLogo,
                  style: CrewButtonStyle.text,
                  onPressed: () => widget.onIntent(
                    StudioSignatureChanged(logoOnDark: !d.logoOnDark),
                  ),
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
