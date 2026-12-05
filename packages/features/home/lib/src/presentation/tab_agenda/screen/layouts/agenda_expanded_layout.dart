import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:flutter/material.dart';

import '../../event/agenda_event.dart';
import '../../uimodel/agenda_state.dart';
import '../widgets/agenda_content.dart';

class AgendaExpandedLayout extends StatelessWidget {
  const AgendaExpandedLayout({
    super.key,
    required this.data,
    required this.onIntent,
  });

  final AgendaData data;
  final ValueChanged<AgendaIntent> onIntent;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          maxWidth: CrewBreakpoints.previewMaxWidth,
        ),
        child: AgendaContent(
          data: data,
          onIntent: onIntent,
          groupsBuilder: (groups) => Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (var i = 0; i < groups.length; i++) ...[
                if (i > 0)
                  const SizedBox(height: CasacrewSpacing.kCasacrewSpacingL),
                AgendaDayGroupCard(group: groups[i]),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
