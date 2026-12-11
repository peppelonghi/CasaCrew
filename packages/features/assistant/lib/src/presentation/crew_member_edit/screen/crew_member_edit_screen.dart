import 'package:casacrew_assistant/l10n/assistant_localizations.dart';
import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:flutter/material.dart';

import '../event/crew_member_edit_event.dart';
import '../uimodel/crew_member_edit_state.dart';
import '../viewmodel/crew_member_edit_viewmodel.dart';
import 'widgets/crew_member_edit_content.dart';

/// Schermata Modifica membro: titolo "Modifica <nome>", contenuto in
/// [CrewMemberEditContent]. Non mostra niente finché il membro non è caricato.
class CrewMemberEditScreen
    extends
        BaseScreen<
          CrewMemberEditViewModel,
          UiState<CrewMemberEditData>,
          CrewMemberEditIntent
        > {
  CrewMemberEditScreen({super.key, required CrewMemberEditViewModel viewModel})
    : super(
        viewModel: viewModel,
        screenPadding: EdgeInsets.zero,
        backgroundBuilder: (_, child) => CrewBackdrop(child: child),
        appBarBuilder: (context, state, vm) {
          final l10n = AssistantLocalizations.of(context)!;
          final member = state.data?.member;
          return CrewAppBar(
            title: member == null ? '' : l10n.crewEditMember(member.name),
            leadingIcon: Icons.chevron_left,
            leadingSemanticLabel: l10n.crewBack,
            onLeadingPressed: () => vm.dispatch(const CrewMemberBackRequested()),
          );
        },
        compactBuilder: (_, state, vm, _) => state.data?.member == null
            ? const SizedBox.shrink()
            : CrewMemberEditContent(data: state.data!, onIntent: vm.dispatch),
        expandedBuilder: (_, state, vm, _) => state.data?.member == null
            ? const SizedBox.shrink()
            : Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: CrewBreakpoints.previewMaxWidth),
                  child: CrewMemberEditContent(data: state.data!, onIntent: vm.dispatch),
                ),
              ),
      );
}
