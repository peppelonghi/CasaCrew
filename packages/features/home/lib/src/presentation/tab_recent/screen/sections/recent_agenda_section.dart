import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:flutter/material.dart';

import '../../event/recent_event.dart';
import '../../uimodel/recent_state.dart';
import '../../uimodel/recent_ui_models.dart';

/// Calendar / agenda summary card driven by [RecentAgendaUiModel].
class RecentAgendaSection extends StatelessWidget {
  const RecentAgendaSection({
    super.key,
    required this.agenda,
    required this.onIntent,
    this.isWide = false,
  });

  final RecentAgendaState agenda;
  final void Function(RecentIntent intent) onIntent;
  final bool isWide;

  @override
  Widget build(BuildContext context) {
    final ui = agenda.agendaUi;
    const orb = CrewAvatar(icon: Icons.calendar_today_outlined);

    final body = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: CasacrewSpacing.kCasacrewSpacingS,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            CrewText.labelSmall(ui.label.asText(context)),
            if (ui.dateLabel != null && ui.dateLabel!.isNotEmpty)
              CrewText.bodySmall(ui.dateLabel!),
          ],
        ),
        if (ui.title != null) ...[
          const SizedBox(height: CasacrewSpacing.kCasacrewSpacingXS),
          CrewText.titleMedium(ui.title!.asText(context)),
        ],
        const SizedBox(height: CasacrewSpacing.kCasacrewSpacingXS),
        CrewText.bodyMedium(ui.message.asText(context)),
        if (ui.sourceLabel != null && ui.sourceLabel!.isNotEmpty) ...[
          const SizedBox(height: CasacrewSpacing.kCasacrewSpacingXS),
          CrewText.bodySmall(ui.sourceLabel!),
        ],
      ],
    );

    final actions = Wrap(
      spacing: CasacrewSpacing.kCasacrewSpacingS,
      runSpacing: CasacrewSpacing.kCasacrewSpacingS,
      children: [
        for (final action in ui.actions)
          CrewButton(
            label: action.label.asText(context),
            style: action.style,
            onPressed: () => onIntent(action.intent),
          ),
      ],
    );

    return CrewGlass(
      borderRadius: CasacrewRadius.brPanel,
      padding: EdgeInsets.symmetric(
        horizontal: isWide
            ? CasacrewSpacing.kCasacrewSpacingL
            : CasacrewSpacing.kCasacrewSpacingM,
        vertical: CasacrewSpacing.kCasacrewSpacingM,
      ),
      child: isWide
          ? Row(
              children: [
                orb,
                const SizedBox(width: CasacrewSpacing.kCasacrewSpacingM),
                Expanded(child: body),
                const SizedBox(width: CasacrewSpacing.kCasacrewSpacingM),
                actions,
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    orb,
                    const SizedBox(width: CasacrewSpacing.kCasacrewSpacingM),
                    Expanded(child: body),
                  ],
                ),
                const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
                Padding(padding: const EdgeInsets.only(left: 52), child: actions),
              ],
            ),
    );
  }
}
