import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:flutter/material.dart';

import '../event/agenda_event.dart';
import '../uimodel/agenda_state.dart';
import '../viewmodel/agenda_viewmodel.dart';
import 'layouts/agenda_compact_layout.dart';
import 'layouts/agenda_expanded_layout.dart';

/// Dedicated Agenda screen listing upcoming Google Calendar events by day.
class AgendaScreen
    extends BaseScreen<AgendaViewModel, UiState<AgendaData>, AgendaIntent> {
  AgendaScreen({super.key, required AgendaViewModel viewModel})
    : super(
        viewModel: viewModel,
        screenPadding: EdgeInsets.zero,
        backgroundBuilder: (_, child) => child,
        compactBuilder: (_, state, vm, _) => AgendaCompactLayout(
          data: state.data ?? const AgendaData(),
          onIntent: vm.dispatch,
        ),
        compactLandscapeBuilder: (_, state, vm, _) => AgendaExpandedLayout(
          data: state.data ?? const AgendaData(),
          onIntent: vm.dispatch,
        ),
        mediumBuilder: (_, state, vm, _) => AgendaExpandedLayout(
          data: state.data ?? const AgendaData(),
          onIntent: vm.dispatch,
        ),
        expandedBuilder: (_, state, vm, _) => AgendaExpandedLayout(
          data: state.data ?? const AgendaData(),
          onIntent: vm.dispatch,
        ),
      );
}
