import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:flutter/material.dart';

import '../../event/amministrazione_event.dart';
import '../../uimodel/amministrazione_state.dart';
import '../widgets/amministrazione_content.dart';

class AmministrazioneExpandedLayout extends StatelessWidget {
  const AmministrazioneExpandedLayout({
    super.key,
    required this.data,
    required this.onIntent,
  });

  final AmministrazioneData data;
  final ValueChanged<AmministrazioneIntent> onIntent;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          maxWidth: CrewBreakpoints.previewMaxWidth,
        ),
        child: AmministrazioneContent(data: data, onIntent: onIntent),
      ),
    );
  }
}
