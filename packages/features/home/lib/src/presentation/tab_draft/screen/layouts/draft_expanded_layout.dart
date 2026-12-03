import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:flutter/material.dart';

import '../../event/draft_event.dart';
import '../../uimodel/draft_state.dart';
import '../widgets/draft_content.dart';

class DraftExpandedLayout extends StatelessWidget {
  const DraftExpandedLayout({
    super.key,
    required this.data,
    required this.onIntent,
  });

  final DraftData data;
  final void Function(DraftIntent intent) onIntent;

  @override
  Widget build(BuildContext context) => DraftContent(
    data: data,
    isGrid: true,
    onIntent: onIntent,
    layoutBuilder: (header, connections, draftList) => [
      header,
      const SizedBox(height: CasacrewSpacing.kCasacrewSpacingL),
      Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: draftList),
          const SizedBox(width: CasacrewSpacing.kCasacrewSpacingL),
          SizedBox(
            width: DraftContent.desktopConnectionsWidth,
            child: connections,
          ),
        ],
      ),
    ],
  );
}
