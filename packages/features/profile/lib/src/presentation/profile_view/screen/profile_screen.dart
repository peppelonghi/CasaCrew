import 'package:flutter/material.dart';
import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:casacrew_profile/l10n/profile_localizations.dart';
import '../event/profile_event.dart';
import '../uimodel/profile_state.dart';
import '../viewmodel/profile_viewmodel.dart';

class ProfileScreen
    extends BaseScreen<ProfileViewModel, UiState<ProfileData>, ProfileIntent> {
  ProfileScreen({
    super.key,
    required ProfileViewModel viewModel,
  }) : super(
         viewModel: viewModel,
         compactBuilder: (_, state, vm, _) {
           // Finché i dati non ci sono si vede solo il loader di BaseScreen.
           final data = state.data;
           if (data == null) return const SizedBox.shrink();
           return _ProfileContentPhone(data: data, onIntent: vm.dispatch);
         },
       );
}

class _ProfileContentPhone extends StatelessWidget {
  const _ProfileContentPhone({required this.data, required this.onIntent});

  final ProfileData data;

  /// Invia un intent al ViewModel: la schermata non riceve il ViewModel.
  final ValueChanged<ProfileIntent> onIntent;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: CasacrewText(
        ResourceTextUiModel<ProfileLocalizations>(
          (l10n) => l10n.profileTitle,
        ),
      ),
    );
  }
}
