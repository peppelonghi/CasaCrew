import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:flutter/material.dart';

import '../event/team_event.dart';
import '../uimodel/team_state.dart';
import '../viewmodel/team_viewmodel.dart';
import 'widgets/team_content.dart';

/// Tab Team. Una colonna di card su telefono, card affiancate su tablet e
/// web. Lo sfondo lo dà la shell della home.
class TeamScreen extends BaseScreen<TeamViewModel, UiState<TeamData>, TeamIntent> {
  TeamScreen({super.key, required TeamViewModel viewModel})
    : super(
        viewModel: viewModel,
        screenPadding: EdgeInsets.zero,
        backgroundBuilder: (_, child) => child,
        compactBuilder: (_, state, vm, _) => state.data == null
            ? const SizedBox.shrink()
            : TeamContent(data: state.data!, onIntent: vm.dispatch),
        mediumBuilder: (_, state, vm, _) => state.data == null
            ? const SizedBox.shrink()
            : TeamContent(data: state.data!, onIntent: vm.dispatch, wide: true),
        expandedBuilder: (_, state, vm, _) => state.data == null
            ? const SizedBox.shrink()
            : TeamContent(data: state.data!, onIntent: vm.dispatch, wide: true),
      );
}
