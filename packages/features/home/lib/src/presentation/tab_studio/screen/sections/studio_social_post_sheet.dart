import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_graphics/casacrew_graphics.dart';
import 'package:casacrew_home/l10n/home_localizations.dart';
import 'package:flutter/material.dart';

import '../../uimodel/studio_enum_l10n.dart';
import '../../uimodel/studio_state.dart';
import '../studio_graphic_spec.dart';

/// Callback invocato quando l'utente salva il post come bozza dal compositore.
typedef SaveSocialDraftCallback = void Function({
  required String caption,
  required Set<DraftChannel> channels,
  required SocialPublishType placement,
});

/// Apre il compositore social adatto al dispositivo: dialog a due colonne su
/// desktop/tablet, bottom sheet su mobile.
Future<void> showStudioSocialPostComposer(
  BuildContext context, {
  required StudioData data,
  required String initialCaption,
  required SaveSocialDraftCallback onSaveDraft,
}) {
  final isWide = MediaQuery.sizeOf(context).width >= CrewBreakpoints.compactMax;
  if (isWide) {
    return showDialog<void>(
      context: context,
      useRootNavigator: true,
      builder: (_) => Dialog(
        backgroundColor: CrewPalette.transparent,
        insetPadding: const EdgeInsets.all(CasacrewSpacing.kCasacrewSpacingL),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 920, maxHeight: 720),
          child: _SocialPostComposerBody(
            data: data,
            initialCaption: initialCaption,
            isDesktopDialog: true,
            onSaveDraft: onSaveDraft,
          ),
        ),
      ),
    );
  }

  return showModalBottomSheet<void>(
    context: context,
    useRootNavigator: true,
    isScrollControlled: true,
    backgroundColor: CrewPalette.transparent,
    builder: (sheetContext) => FractionallySizedBox(
      heightFactor: 0.92,
      child: _SocialPostComposerBody(
        data: data,
        initialCaption: initialCaption,
        isDesktopDialog: false,
        onSaveDraft: onSaveDraft,
      ),
    ),
  );
}

class _SocialPostComposerBody extends StatefulWidget {
  const _SocialPostComposerBody({
    required this.data,
    required this.initialCaption,
    required this.isDesktopDialog,
    required this.onSaveDraft,
  });

  final StudioData data;
  final String initialCaption;
  final bool isDesktopDialog;
  final SaveSocialDraftCallback onSaveDraft;

  @override
  State<_SocialPostComposerBody> createState() =>
      _SocialPostComposerBodyState();
}

class _SocialPostComposerBodyState extends State<_SocialPostComposerBody> {
  bool _instagram = true;
  bool _facebook = false;
  SocialPublishType _publishType = SocialPublishType.feed;
  late final TextEditingController _captionController = TextEditingController(
    text: widget.initialCaption,
  );

  @override
  void dispose() {
    _captionController.dispose();
    super.dispose();
  }

  Widget _buildHeader(HomeLocalizations l10n) => Padding(
    padding: const EdgeInsets.fromLTRB(
      CasacrewSpacing.kCasacrewSpacingL,
      CasacrewSpacing.kCasacrewSpacingM,
      CasacrewSpacing.kCasacrewSpacingL,
      CasacrewSpacing.kCasacrewSpacingM,
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            Expanded(child: CrewText.titleLarge(l10n.studioSocialTitle)),
            CrewIconButton(
              icon: Icons.close_rounded,
              semanticLabel: MaterialLocalizations.of(context).closeButtonTooltip,
              onPressed: () => Navigator.of(context).pop(),
            ),
          ],
        ),
        const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
        CrewText.bodyMedium(l10n.studioSocialSubtitle),
      ],
    ),
  );

  Widget _buildPreview(HomeLocalizations l10n, {required double maxShotWidth}) {
    final spec = studioGraphicSpec(widget.data, l10n: l10n);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxShotWidth),
          child: ClipRRect(
            borderRadius: CasacrewRadius.brField,
            child: spec != null
                ? GraphicPreview(spec: spec)
                : const Icon(Icons.image_outlined, size: CasacrewIconSize.xl),
          ),
        ),
        const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
        CrewText.bodySmall(
          l10n.studioSocialPreviewNote,
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildForm(HomeLocalizations l10n) {
    final crew = context.crewColors;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        CrewText.titleMedium(l10n.studioSocialChannelsTitle),
        const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
        CrewSwitchRow(
          label: l10n.studioSocialInstagram,
          value: _instagram,
          onChanged: (v) => setState(() => _instagram = v),
        ),
        CrewSwitchRow(
          label: l10n.studioSocialFacebook,
          value: _facebook,
          onChanged: (v) => setState(() => _facebook = v),
        ),
        const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
        CrewSelectField<SocialPublishType>(
          label: l10n.studioSocialPublishTypeLabel,
          value: _publishType,
          items: [
            for (final type in SocialPublishType.values)
              DropdownMenuItem(value: type, child: Text(type.label(l10n))),
          ],
          onChanged: (v) {
            if (v != null) setState(() => _publishType = v);
          },
        ),
        const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
        CrewText.bodySmall(l10n.studioSocialChannelHint),
        const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
        CrewGlass(
          borderRadius: CasacrewRadius.brField,
          padding: const EdgeInsets.all(CasacrewSpacing.kCasacrewSpacingM),
          child: CrewText.bodySmall(l10n.studioSocialNoAccountWarning),
        ),
        const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
        CrewText.titleMedium(l10n.studioSocialTextTitle),
        const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
        CrewTextArea(
          label: l10n.studioSocialCaptionLabel,
          controller: _captionController,
          maxLines: 6,
          helperText: l10n.studioSocialCaptionHelper(
            _captionController.text.length,
          ),
          onChanged: (_) => setState(() {}),
        ),
        const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
        CrewButton(
          label: l10n.studioSocialPublishDisabled,
          style: CrewButtonStyle.secondary,
          expand: true,
          enabled: false,
          onPressed: null,
        ),
        const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
        CrewButton(
          label: l10n.studioSocialOpenDrafts,
          style: CrewButtonStyle.text,
          expand: true,
          onPressed: () => Navigator.of(context).pop(),
        ),
        Divider(height: 1, color: crew.glassPanelBorder),
      ],
    );
  }

  Widget _buildFooter(HomeLocalizations l10n) => Padding(
    padding: const EdgeInsets.symmetric(
      horizontal: CasacrewSpacing.kCasacrewSpacingL,
      vertical: CasacrewSpacing.kCasacrewSpacingM,
    ),
    child: Align(
      alignment: widget.isDesktopDialog
          ? Alignment.centerRight
          : Alignment.center,
      child: SizedBox(
        width: widget.isDesktopDialog ? 220 : double.infinity,
        child: CrewButton(
          label: l10n.studioSaveDraft,
          style: CrewButtonStyle.primary,
          expand: true,
          onPressed: () {
            final channels = <DraftChannel>{
              if (_instagram) DraftChannel.instagram,
              if (_facebook) DraftChannel.facebook,
            };
            Navigator.of(context).pop();
            widget.onSaveDraft(
              caption: _captionController.text.trim(),
              channels: channels,
              placement: _publishType,
            );
          },
        ),
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final l10n = HomeLocalizations.of(context)!;
    final crew = context.crewColors;

    return CrewGlass(
      level: CrewGlassLevel.overlay,
      borderRadius: widget.isDesktopDialog
          ? CasacrewRadius.brDialog
          : const BorderRadius.vertical(top: Radius.circular(28)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (!widget.isDesktopDialog)
            Center(
              child: Container(
                width: 36,
                height: 4,
                margin: const EdgeInsets.only(top: 10),
                decoration: BoxDecoration(
                  color: crew.textSecondary.withValues(alpha: 0.45),
                  borderRadius: CasacrewRadius.brPill,
                ),
              ),
            ),
          _buildHeader(l10n),
          Divider(height: 1, color: crew.glassPanelBorder),
          Expanded(
            child: widget.isDesktopDialog
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      SizedBox(
                        width: 360,
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.all(
                            CasacrewSpacing.kCasacrewSpacingL,
                          ),
                          child: _buildPreview(l10n, maxShotWidth: 312),
                        ),
                      ),
                      VerticalDivider(width: 1, color: crew.glassPanelBorder),
                      Expanded(
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.all(
                            CasacrewSpacing.kCasacrewSpacingL,
                          ),
                          child: _buildForm(l10n),
                        ),
                      ),
                    ],
                  )
                : SingleChildScrollView(
                    padding: const EdgeInsets.all(
                      CasacrewSpacing.kCasacrewSpacingM,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _buildPreview(l10n, maxShotWidth: 180),
                        const SizedBox(
                          height: CasacrewSpacing.kCasacrewSpacingL,
                        ),
                        _buildForm(l10n),
                      ],
                    ),
                  ),
          ),
          Divider(height: 1, color: crew.glassPanelBorder),
          _buildFooter(l10n),
        ],
      ),
    );
  }
}
