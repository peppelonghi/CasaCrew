import 'package:flutter/material.dart';
import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:casacrew_home/l10n/home_localizations.dart';
import '../event/team_event.dart';
import '../uimodel/team_state.dart';
import '../viewmodel/team_viewmodel.dart';

class TeamScreen
    extends BaseScreen<TeamViewModel, UiState<TeamData>, TeamIntent> {
  TeamScreen({
    super.key,
    required TeamViewModel viewModel,
  }) : super(
         viewModel: viewModel,
         screenPadding: EdgeInsets.zero,
         backgroundBuilder: (_, child) => child,
         compactBuilder: (_, state, vm, _) {
           final data = state.data;
           if (data == null) return const SizedBox.shrink();
           return _TeamContent(
             data: data,
             onIntent: (intent) => vm.dispatch(intent),
           );
         },
       );
}

class _TeamContent extends StatelessWidget {
  const _TeamContent({required this.data, required this.onIntent});

  final TeamData data;
  final void Function(TeamIntent intent) onIntent;

  @override
  Widget build(BuildContext context) {
    final l10n = HomeLocalizations.of(context)!;

    return Padding(
      padding: const EdgeInsets.all(CasacrewSpacing.kCasacrewSpacingM),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          CrewHomeHeader(title: l10n.tabTeam),
        ],
      ),
    );
  }
}
