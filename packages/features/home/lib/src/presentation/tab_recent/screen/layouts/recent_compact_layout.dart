import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:flutter/material.dart';

import '../../event/recent_event.dart';
import '../../uimodel/recent_state.dart';
import '../widgets/recent_content.dart';

class RecentCompactLayout extends StatelessWidget {
  const RecentCompactLayout({
    super.key,
    required this.data,
    required this.onIntent,
  });

  final RecentData data;
  final void Function(RecentIntent intent) onIntent;

  @override
  Widget build(BuildContext context) => RecentContent(
    data: data,
    onIntent: onIntent,
    bottomInset: CasacrewSpacing.kCasacrewSpacingXXL * 2,
    layoutBuilder: (header, sectionHeader, featured, otherWorks) => Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        header,
        sectionHeader,
        featured,
        if (otherWorks != null) ...[
          const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
          otherWorks,
        ],
      ],
    ),
  );
}
