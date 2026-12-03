import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:flutter/material.dart';

import '../event/recent_event.dart';
import '../uimodel/recent_state.dart';
import '../viewmodel/recent_viewmodel.dart';
import 'layouts/recent_compact_layout.dart';
import 'layouts/recent_expanded_layout.dart';

class RecentScreen
    extends BaseScreen<RecentViewModel, UiState<RecentData>, RecentIntent> {
  RecentScreen({super.key, required RecentViewModel viewModel})
    : super(
        viewModel: viewModel,
        screenPadding: EdgeInsets.zero,
        backgroundBuilder: (_, child) => child,
        compactBuilder: (_, state, vm, _) => state.data == null
            ? const SizedBox.shrink()
            : RecentCompactLayout(data: state.data!, onIntent: vm.dispatch),
        compactLandscapeBuilder: (_, state, vm, _) => state.data == null
            ? const SizedBox.shrink()
            : RecentExpandedLayout(data: state.data!, onIntent: vm.dispatch),
        mediumBuilder: (_, state, vm, _) => state.data == null
            ? const SizedBox.shrink()
            : RecentExpandedLayout(data: state.data!, onIntent: vm.dispatch),
        expandedBuilder: (_, state, vm, _) => state.data == null
            ? const SizedBox.shrink()
            : RecentExpandedLayout(data: state.data!, onIntent: vm.dispatch),
      );
}
