import 'package:flutter/material.dart';
import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:casacrew_home/l10n/home_localizations.dart';
import '../event/home_event.dart';
import '../uimodel/home_state.dart';
import '../viewmodel/home_viewmodel.dart';

class RecentiScreen
    extends BaseScreen<HomeViewModel, UiState<HomeData>, HomeIntent> {
  RecentiScreen({
    super.key,
    required HomeViewModel viewModel,
  }) : super(
         viewModel: viewModel,
         screenPadding: EdgeInsets.zero,
         backgroundBuilder: (_, child) => child,
         compactBuilder: (_, state, vm, _) {
           final data = state.data;
           if (data == null) return const SizedBox.shrink();
           return _RecentiContent(
             data: data,
             onIntent: (intent) => vm.dispatch(intent),
           );
         },
       );
}

class _RecentiContent extends StatelessWidget {
  const _RecentiContent({required this.data, required this.onIntent});

  final HomeData data;
  final void Function(HomeIntent intent) onIntent;

  @override
  Widget build(BuildContext context) {
    final l10n = HomeLocalizations.of(context)!;

    return Padding(
      padding: const EdgeInsets.all(CasacrewSpacing.kCasacrewSpacingM),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          CrewHomeHeader(title: l10n.tabRecenti),
        ],
      ),
    );
  }
}
