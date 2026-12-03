import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:casacrew_profile/l10n/profile_localizations.dart';
import 'package:flutter/material.dart';

import '../event/profile_event.dart';
import '../uimodel/profile_state.dart';
import '../viewmodel/profile_viewmodel.dart';
import 'layouts/profile_compact_layout.dart';
import 'layouts/profile_expanded_layout.dart';
import 'layouts/profile_medium_layout.dart';

class ProfileScreen
    extends BaseScreen<ProfileViewModel, UiState<ProfileData>, ProfileIntent> {
  ProfileScreen({
    super.key,
    required ProfileViewModel viewModel,
  }) : super(
         viewModel: viewModel,
         screenPadding: EdgeInsets.zero,
         backgroundBuilder: (_, child) => CrewBackdrop(child: child),
         appBarBuilder: (context, _, vm) => CrewAppBar(
           title: ProfileLocalizations.of(context)!.profileTitle,
           leadingIcon: Icons.chevron_left,
           leadingSemanticLabel:
               MaterialLocalizations.of(context).backButtonTooltip,
           onLeadingPressed: () => vm.dispatch(const ProfileBackRequested()),
         ),
         compactBuilder: (_, state, vm, _) => state.data == null
             ? const SizedBox.shrink()
             : ProfileCompactLayout(data: state.data!, onIntent: vm.dispatch),
         mediumBuilder: (_, state, vm, _) => state.data == null
             ? const SizedBox.shrink()
             : ProfileMediumLayout(data: state.data!, onIntent: vm.dispatch),
         expandedBuilder: (_, state, vm, _) => state.data == null
             ? const SizedBox.shrink()
             : ProfileExpandedLayout(data: state.data!, onIntent: vm.dispatch),
       );
}
