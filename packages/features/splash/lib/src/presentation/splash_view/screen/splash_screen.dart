import 'package:flutter/material.dart';
import 'package:casacrew_design_system/casacrew_design_system.dart';

import '../event/splash_event.dart';
import '../uimodel/splash_data.dart';
import '../viewmodel/splash_viewmodel.dart';

/// Screen widget for the splash flow.
class SplashScreen
    extends BaseScreen<SplashViewModel, UiState<SplashData>, SplashIntent> {
  SplashScreen({super.key, required SplashViewModel viewModel})
    : super(
        viewModel: viewModel,
        safeAreaTop: false,
        safeAreaBottom: false,
        screenPadding: EdgeInsets.zero,
        loadingBuilder: (_, _, _) => const Align(
          alignment: Alignment.bottomCenter,
          child: SafeArea(
            top: false,
            child: Padding(
              padding: EdgeInsets.only(bottom: CasacrewSpacing.kCasacrewSpacingXL),
              child: CrewGlassLoading(),
            ),
          ),
        ),
        compactBuilder: (_, state, _, _) => _SplashContentPhone(uiState: state),
      );
}

class _SplashContentPhone extends StatelessWidget {
  const _SplashContentPhone({required this.uiState});

  final UiState<SplashData> uiState;

  @override
  Widget build(BuildContext context) {
    if (!uiState.hasData) return const SizedBox.shrink();

    return const Center(
      child: Hero(
        tag: CasacrewHeroTags.logo,
        child: CasacrewLogo(size: CasacrewLogo.splashSize),
      ),
    );
  }
}
