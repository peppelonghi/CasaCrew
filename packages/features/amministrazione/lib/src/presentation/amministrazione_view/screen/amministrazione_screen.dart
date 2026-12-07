import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:flutter/material.dart';

import '../../../../l10n/amministrazione_localizations.dart';
import '../event/amministrazione_event.dart';
import '../uimodel/amministrazione_state.dart';
import '../viewmodel/amministrazione_viewmodel.dart';
import 'layouts/amministrazione_compact_layout.dart';
import 'layouts/amministrazione_expanded_layout.dart';

class AmministrazioneScreen
    extends
        BaseScreen<
          AmministrazioneViewModel,
          UiState<AmministrazioneData>,
          AmministrazioneIntent
        > {
  AmministrazioneScreen({
    super.key,
    required AmministrazioneViewModel viewModel,
  }) : super(
         viewModel: viewModel,
         screenPadding: EdgeInsets.zero,
         appBarBuilder: (context, _, vm) => CrewAppBar(
           title: AmministrazioneLocalizations.of(context)!.amministrazioneTitle,
           leadingIcon: Icons.chevron_left,
           leadingSemanticLabel:
               MaterialLocalizations.of(context).backButtonTooltip,
           onLeadingPressed: () =>
               vm.dispatch(const AmministrazioneBackRequested()),
         ),
         compactBuilder: (_, state, vm, _) => AmministrazioneCompactLayout(
           data: state.data ?? const AmministrazioneData(),
           onIntent: vm.dispatch,
         ),
         compactLandscapeBuilder: (_, state, vm, _) =>
             AmministrazioneExpandedLayout(
               data: state.data ?? const AmministrazioneData(),
               onIntent: vm.dispatch,
             ),
         mediumBuilder: (_, state, vm, _) => AmministrazioneExpandedLayout(
           data: state.data ?? const AmministrazioneData(),
           onIntent: vm.dispatch,
         ),
         expandedBuilder: (_, state, vm, _) => AmministrazioneExpandedLayout(
           data: state.data ?? const AmministrazioneData(),
           onIntent: vm.dispatch,
         ),
       );
}
