import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:flutter/material.dart';

import '../../event/draft_event.dart';
import '../../uimodel/draft_state.dart';
import '../widgets/draft_content.dart';

class DraftCompactLayout extends StatelessWidget {
  const DraftCompactLayout({
    super.key,
    required this.data,
    required this.onIntent,
  });

  final DraftData data;
  final void Function(DraftIntent intent) onIntent;

  @override
  Widget build(BuildContext context) => DraftContent(
    data: data,
    isGrid: false,
    onIntent: onIntent,
    layoutBuilder: (header, connections, draftList) => [
      header,
      const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
      connections,
      const SizedBox(height: CasacrewSpacing.kCasacrewSpacingL),
      draftList,
    ],
  );
}
