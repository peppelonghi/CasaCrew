import 'package:flutter/material.dart';
import '../atomic/crew_avatar.dart';
import '../atomic/crew_status_chip.dart';
import '../atomic/crew_text.dart';
import '../components/crew_button.dart';
import '../components/crew_icon_button.dart';
import '../particles/crew_glass.dart';
import '../theme/app_theme.dart';
import '../tokens/casacrew_border_width.dart';
import '../tokens/casacrew_radius.dart';

/// Chat bubble: user (right-aligned blue) or assistant (left-aligned glass).
class CrewChatBubble extends StatelessWidget {
  final String message;
  final bool isUser;

  const CrewChatBubble({
    super.key,
    required this.message,
    required this.isUser,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final crew = Theme.of(context).extension<CrewColors>() ?? CrewColors.dark;
    final radius = isUser
        ? const BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
            bottomLeft: Radius.circular(20),
            bottomRight: Radius.circular(6),
          )
        : const BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
            bottomLeft: Radius.circular(6),
            bottomRight: Radius.circular(20),
          );

    return Align(
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.sizeOf(context).width * 0.84,
        ),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            color: isUser ? scheme.primary : crew.glassPanel,
            borderRadius: radius,
            border: Border.all(
              color: crew.glassPanelBorder,
              width: CasacrewBorderWidth.kCasacrewBorderWidthThin,
            ),
          ),
          child: CrewText.bodyMedium(
            message,
            color: isUser ? scheme.onPrimary : scheme.onSurface,
          ),
        ),
      ),
    );
  }
}

/// Quick suggestion chips for the Platinotto assistant.
class CrewSuggestionChips extends StatelessWidget {
  final List<String> suggestions;
  final ValueChanged<String> onSelected;

  const CrewSuggestionChips({
    super.key,
    required this.suggestions,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final crew = Theme.of(context).extension<CrewColors>() ?? CrewColors.dark;

    return Wrap(
      spacing: 6,
      runSpacing: 6,
      children: [
        for (final item in suggestions)
          Material(
            color: Colors.transparent,
            borderRadius: CasacrewRadius.brPill,
            child: InkWell(
              onTap: () => onSelected(item),
              borderRadius: CasacrewRadius.brPill,
              child: Ink(
                height: 36,
                padding: const EdgeInsets.symmetric(horizontal: 14),
                decoration: BoxDecoration(
                  color: crew.glassPanel,
                  borderRadius: CasacrewRadius.brPill,
                  border: Border.all(
                    color: crew.glassPanelBorder,
                    width: CasacrewBorderWidth.kCasacrewBorderWidthThin,
                  ),
                ),
                child: Center(
                  widthFactor: 1,
                  child: CrewText.labelMedium(
                    item,
                    color: scheme.onSurface,
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

/// Text & voice chat composer bar (radius 26).
class CrewChatComposer extends StatelessWidget {
  final TextEditingController? controller;
  final String placeholder;
  final VoidCallback? onVoicePressed;
  final VoidCallback? onSendPressed;
  final ValueChanged<String>? onSubmitted;

  const CrewChatComposer({
    super.key,
    this.controller,
    this.placeholder = 'Scrivi a Platinotto',
    this.onVoicePressed,
    this.onSendPressed,
    this.onSubmitted,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final crew = Theme.of(context).extension<CrewColors>() ?? CrewColors.dark;

    return CrewGlass(
      borderRadius: CasacrewRadius.brComposer,
      padding: const EdgeInsets.all(8),
      child: Row(
        children: [
          CrewIconButton(
            icon: Icons.mic_none_rounded,
            semanticLabel: 'Detta un messaggio',
            onPressed: onVoicePressed,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: TextField(
              controller: controller,
              onSubmitted: onSubmitted,
              style: CrewText.styleFor(
                CrewTextRole.bodyLarge,
                context: context,
                color: scheme.onSurface,
              ),
              decoration: InputDecoration(
                hintText: placeholder,
                hintStyle: CrewText.styleFor(
                  CrewTextRole.bodyLarge,
                  context: context,
                  color: crew.textSecondary,
                ),
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                filled: false,
                contentPadding: const EdgeInsets.symmetric(horizontal: 4),
              ),
            ),
          ),
          const SizedBox(width: 8),
          CrewIconButton(
            icon: Icons.send_rounded,
            semanticLabel: 'Invia',
            backgroundColor: scheme.primary,
            iconColor: scheme.onPrimary,
            onPressed: onSendPressed,
          ),
        ],
      ),
    );
  }
}

/// Active voice conversation bar with explicit listening status and stop button.
class CrewVoiceBar extends StatelessWidget {
  final String statusText;
  final String subtitleText;
  final String stopLabel;
  final VoidCallback? onStopPressed;

  const CrewVoiceBar({
    super.key,
    this.statusText = 'Ti ascolto…',
    this.subtitleText = 'Conversazione vocale',
    this.stopLabel = 'Termina',
    this.onStopPressed,
  });

  @override
  Widget build(BuildContext context) {
    final crew = Theme.of(context).extension<CrewColors>() ?? CrewColors.dark;

    return CrewGlass(
      borderRadius: CasacrewRadius.brComposer,
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          CrewAvatar(
            icon: Icons.mic_none_rounded,
            iconColor: crew.link,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                CrewText.titleSmall(statusText),
                const SizedBox(height: 2),
                CrewText.bodySmall(subtitleText),
              ],
            ),
          ),
          const SizedBox(width: 8),
          CrewButton(
            label: stopLabel,
            style: CrewButtonStyle.secondary,
            destructive: true,
            onPressed: onStopPressed,
          ),
        ],
      ),
    );
  }
}

/// Generated content proposal card from Platinotto assistant.
class CrewAssistantContentCard extends StatelessWidget {
  final String badgeLabel;
  final String title;
  final String body;
  final String primaryActionLabel;
  final VoidCallback? onPrimaryAction;
  final String secondaryActionLabel;
  final VoidCallback? onSecondaryAction;

  const CrewAssistantContentCard({
    super.key,
    required this.badgeLabel,
    required this.title,
    required this.body,
    required this.primaryActionLabel,
    this.onPrimaryAction,
    this.secondaryActionLabel = 'Scarta',
    this.onSecondaryAction,
  });

  @override
  Widget build(BuildContext context) {
    return CrewGlass(
      borderRadius: CasacrewRadius.brPanel,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          CrewStatusChip(
            label: badgeLabel,
            tone: CrewStatusTone.info,
            showDot: false,
          ),
          const SizedBox(height: 10),
          CrewText.titleMedium(title),
          const SizedBox(height: 6),
          CrewText.bodyMedium(body),
          const SizedBox(height: 12),
          Row(
            children: [
              CrewButton(
                label: primaryActionLabel,
                style: CrewButtonStyle.primary,
                onPressed: onPrimaryAction,
              ),
              if (onSecondaryAction != null) ...[
                const SizedBox(width: 10),
                CrewButton(
                  label: secondaryActionLabel,
                  style: CrewButtonStyle.text,
                  onPressed: onSecondaryAction,
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}
