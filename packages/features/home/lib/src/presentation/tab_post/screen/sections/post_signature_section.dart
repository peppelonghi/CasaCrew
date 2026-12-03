import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:casacrew_graphics/casacrew_graphics.dart';
import 'package:casacrew_home/l10n/home_localizations.dart';
import 'package:flutter/material.dart';

import '../../../studio_shared/missing_signature_card.dart';
import '../../../studio_shared/signature_edit.dart';
import '../../../studio_shared/signature_media_profile_notice.dart';
import '../../../studio_shared/studio_portrait_controls.dart';
import '../../event/post_event.dart';
import '../../uimodel/post_state.dart';

/// "La tua firma" di Contenuti social: logo dell'agenzia, ritratto e un
/// testo libero. È separata dalla firma di Studio Grafiche.
class PostSignatureSection extends StatefulWidget {
  const PostSignatureSection({
    super.key,
    required this.data,
    required this.onIntent,
  });

  final PostData data;
  final void Function(PostIntent intent) onIntent;

  @override
  State<PostSignatureSection> createState() => _PostSignatureSectionState();
}

class _PostSignatureSectionState extends State<PostSignatureSection> {
  late final TextEditingController _textController = TextEditingController(
    text: widget.data.signature.text ?? '',
  );

  @override
  void didUpdateWidget(covariant PostSignatureSection oldWidget) {
    super.didUpdateWidget(oldWidget);
    final text = widget.data.signature.text ?? '';
    if (_textController.text != text) _textController.text = text;
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  void _edit(SignatureEdit edit) => widget.onIntent(PostSignatureChanged(edit));

  @override
  Widget build(BuildContext context) {
    if (!widget.data.hasSavedSignature) {
      return MissingSignatureCard(
        onCreateSignature: () =>
            widget.onIntent(const PostCreateSignatureRequested()),
      );
    }
    final l10n = HomeLocalizations.of(context)!;
    final s = widget.data.signature;
    final logo = s.logoUrl;
    final portrait = s.portraitUrl;
    const gap = SizedBox(height: CasacrewSpacing.kCasacrewSpacingM);
    const small = SizedBox(height: CasacrewSpacing.kCasacrewSpacingS);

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
              CrewText.titleMedium(l10n.postSignatureTitle),
              small,
              CrewText.bodySmall(l10n.postSignatureNote),
              gap,
              SignatureMediaProfileNotice(
                onOpenProfile: () =>
                    widget.onIntent(const PostCreateSignatureRequested()),
              ),
              if (widget.data.hasProfileLogo) ...[
                small,
                CrewSwitchRow(
                  label: l10n.studioShowLogoLabel,
                  value: logo != null,
                  onChanged: (show) => widget.onIntent(
                    show ? const PostLogoRestored() : const PostLogoRemoved(),
                  ),
                ),
              ],
              if (logo != null) ...[
                gap,
                CrewText.labelSmall(l10n.postLogoTitle),
                small,
                GraphicLogoPreview(
                  logo: graphicImage(logo),
                  onDark: s.logoOnDark ?? false,
                ),
                small,
              ],
              small,
              CrewSwitchRow(
                label: l10n.studioLogoOnDarkLabel,
                value: s.logoOnDark ?? false,
                onChanged: (v) => _edit(SignatureEdit(logoOnDark: v)),
              ),
              Wrap(
                spacing: CasacrewSpacing.kCasacrewSpacingS,
                children: [
                  CrewButton(
                    label: l10n.postLogoPlatinum,
                    style: CrewButtonStyle.text,
                    onPressed: () =>
                        widget.onIntent(const PostPlatinumLogoRequested()),
                  ),
                  if (!widget.data.hasProfileLogo && logo != null)
                    CrewButton(
                      label: l10n.studioRemoveLogo,
                      style: CrewButtonStyle.text,
                      onPressed: () =>
                          widget.onIntent(const PostLogoRemoved()),
                    ),
                ],
              ),
              if (widget.data.hasProfilePortrait) ...[
                small,
                CrewSwitchRow(
                  label: l10n.studioShowPortraitLabel,
                  value: portrait != null,
                  onChanged: (show) => widget.onIntent(
                    show
                        ? const PostPortraitRestored()
                        : const PostPortraitRemoved(),
                  ),
                ),
              ],
              if (portrait != null) ...[
                gap,
                CrewText.labelSmall(l10n.postPortraitTitle),
                small,
                GraphicImageThumbnail(ref: portrait, fit: BoxFit.contain),
                if (!widget.data.hasProfilePortrait)
                  Center(
                    child: CrewButton(
                      label: l10n.studioRemovePortrait,
                      style: CrewButtonStyle.text,
                      onPressed: () =>
                          widget.onIntent(const PostPortraitRemoved()),
                    ),
                  ),
              ],
              gap,
              CrewTextArea(
                label: l10n.postSignatureTextLabel,
                controller: _textController,
                hintText: l10n.postSignatureTextHint,
                onChanged: (v) => _edit(SignatureEdit(text: v)),
              ),
            ],
          ),
        ),
        if (portrait != null) ...[
          gap,
          StudioPortraitControls(
            signature: s,
            onChanged: _edit,
            onReset: () => widget.onIntent(const PostPortraitPositionReset()),
          ),
        ],
      ],
    );
  }
}
