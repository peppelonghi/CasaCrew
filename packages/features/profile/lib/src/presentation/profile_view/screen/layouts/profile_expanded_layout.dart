import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:flutter/material.dart';

import '../../event/profile_event.dart';
import '../../uimodel/profile_state.dart';
import '../widgets/profile_content.dart';

class ProfileExpandedLayout extends StatelessWidget {
  const ProfileExpandedLayout({
    super.key,
    required this.data,
    required this.onIntent,
  });

  final ProfileData data;
  final ValueChanged<ProfileIntent> onIntent;

  @override
  Widget build(BuildContext context) => ProfileContent(
    data: data,
    cardsLayout: (personal, signatures) => Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(flex: 4, child: personal),
        const SizedBox(width: CasacrewSpacing.kCasacrewSpacingM),
        Expanded(flex: 5, child: signatures),
      ],
    ),
    pairLayout: (first, second) => Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(child: first),
        const SizedBox(width: CasacrewSpacing.kCasacrewSpacingM),
        Expanded(child: second),
      ],
    ),
    onIntent: onIntent,
  );
}
