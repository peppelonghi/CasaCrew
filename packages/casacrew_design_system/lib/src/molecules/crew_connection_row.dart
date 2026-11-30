import 'package:flutter/material.dart';
import '../atomic/crew_avatar.dart';
import '../atomic/crew_status_chip.dart';
import '../atomic/crew_text.dart';
import '../components/crew_button.dart';
import '../tokens/casacrew_spacing.dart';

/// External account row: avatar, name, detail, status text and one action.
class CrewConnectionRow extends StatelessWidget {
  final String initials;
  final String name;
  final String detail;
  final String statusLabel;
  final bool connected;
  final String actionLabel;
  final VoidCallback? onAction;

  const CrewConnectionRow({
    super.key,
    required this.initials,
    required this.name,
    required this.detail,
    required this.statusLabel,
    required this.connected,
    required this.actionLabel,
    this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CrewAvatar(initials: initials),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              CrewText.titleSmall(name),
              CrewText.bodySmall(detail),
              const SizedBox(height: CasacrewSpacing.kCasacrewSpacingXS),
              CrewStatusChip(
                label: statusLabel,
                tone: connected
                    ? CrewStatusTone.success
                    : CrewStatusTone.neutral,
              ),
            ],
          ),
        ),
        const SizedBox(width: CasacrewSpacing.kCasacrewSpacingS),
        CrewButton(
          label: actionLabel,
          style: connected ? CrewButtonStyle.text : CrewButtonStyle.secondary,
          onPressed: onAction,
        ),
      ],
    );
  }
}
