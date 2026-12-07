import 'package:flutter/material.dart';

import '../../event/amministrazione_event.dart';
import '../../uimodel/amministrazione_state.dart';
import '../widgets/amministrazione_content.dart';

class AmministrazioneCompactLayout extends StatelessWidget {
  const AmministrazioneCompactLayout({
    super.key,
    required this.data,
    required this.onIntent,
  });

  final AmministrazioneData data;
  final ValueChanged<AmministrazioneIntent> onIntent;

  @override
  Widget build(BuildContext context) {
    return AmministrazioneContent(data: data, onIntent: onIntent);
  }
}
