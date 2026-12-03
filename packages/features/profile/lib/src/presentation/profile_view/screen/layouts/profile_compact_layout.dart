import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:flutter/material.dart';

import '../../event/profile_event.dart';
import '../../uimodel/profile_state.dart';
import '../widgets/profile_content.dart';

class ProfileCompactLayout extends StatelessWidget {
  const ProfileCompactLayout({
    super.key,
    required this.data,
    required this.onIntent,
  });

  final ProfileData data;
  final ValueChanged<ProfileIntent> onIntent;

  @override
  Widget build(BuildContext context) => ProfileContent(
    data: data,
    cardsLayout: (personal, signatures) => Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        personal,
        const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
        signatures,
      ],
    ),
    pairLayout: (first, second) => Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        first,
        const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
        second,
      ],
    ),
    onIntent: onIntent,
  );
}
