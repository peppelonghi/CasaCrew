import 'package:casacrew_assistant/l10n/assistant_localizations.dart';
import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../shared/crew_labels.dart';
import '../event/crew_task_event.dart';
import '../uimodel/crew_task_state.dart';
import '../viewmodel/crew_task_viewmodel.dart';
import 'widgets/crew_task_content.dart';

/// Schermata Attività: titolo = nome dell'attività, contenuto in
/// [CrewTaskContent]. Gestisce [CrewTaskCopyEffect] copiando negli appunti;
/// i messaggi (copiato, errore) li mostra `BaseScreen`.
class CrewTaskScreen
    extends BaseScreen<CrewTaskViewModel, UiState<CrewTaskData>, CrewTaskIntent> {
  CrewTaskScreen({super.key, required CrewTaskViewModel viewModel})
    : super(
        viewModel: viewModel,
        screenPadding: EdgeInsets.zero,
        backgroundBuilder: (_, child) => CrewBackdrop(child: child),
        onEvent: (_, event) {
          if (event is CrewTaskCopyEffect) {
            Clipboard.setData(ClipboardData(text: event.text));
          }
        },
        appBarBuilder: (context, state, vm) {
          final l10n = AssistantLocalizations.of(context)!;
          final kind = state.data?.kind;
          return CrewAppBar(
            title: kind == null ? '' : l10n.task(kind),
            leadingIcon: Icons.chevron_left,
            leadingSemanticLabel: l10n.crewBack,
            onLeadingPressed: () => vm.dispatch(const CrewTaskBackRequested()),
          );
        },
        compactBuilder: (_, state, vm, _) => state.data == null
            ? const SizedBox.shrink()
            : CrewTaskContent(data: state.data!, onIntent: vm.dispatch),
        expandedBuilder: (_, state, vm, _) => state.data == null
            ? const SizedBox.shrink()
            : Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: CrewBreakpoints.previewMaxWidth),
                  child: CrewTaskContent(data: state.data!, onIntent: vm.dispatch),
                ),
              ),
      );
}
