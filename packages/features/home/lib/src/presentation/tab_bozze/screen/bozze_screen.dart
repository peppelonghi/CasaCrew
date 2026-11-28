import 'package:flutter/material.dart';
import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:casacrew_home/l10n/home_localizations.dart';
import '../event/bozze_event.dart';
import '../uimodel/bozze_state.dart';
import '../viewmodel/bozze_viewmodel.dart';

class BozzeScreen
    extends BaseScreen<BozzeViewModel, UiState<BozzeData>, BozzeIntent> {
  BozzeScreen({
    super.key,
    required BozzeViewModel viewModel,
  }) : super(
         viewModel: viewModel,
         screenPadding: EdgeInsets.zero,
         backgroundBuilder: (_, child) => child,
         compactBuilder: (_, state, vm, _) {
           final data = state.data;
           if (data == null) return const SizedBox.shrink();
           return _BozzeContent(
             data: data,
             onIntent: (intent) => vm.dispatch(intent),
           );
         },
       );
}

class _BozzeContent extends StatelessWidget {
  const _BozzeContent({required this.data, required this.onIntent});

  final BozzeData data;
  final void Function(BozzeIntent intent) onIntent;

  @override
  Widget build(BuildContext context) {
    final l10n = HomeLocalizations.of(context)!;

    return Padding(
      padding: const EdgeInsets.all(CasacrewSpacing.kCasacrewSpacingM),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          CrewHomeHeader(title: l10n.tabBozze),
        ],
      ),
    );
  }
}
