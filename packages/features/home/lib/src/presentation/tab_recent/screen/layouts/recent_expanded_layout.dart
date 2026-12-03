import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:flutter/material.dart';

import '../../event/recent_event.dart';
import '../../uimodel/recent_state.dart';
import '../widgets/recent_content.dart';

class RecentExpandedLayout extends StatelessWidget {
  const RecentExpandedLayout({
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
    bottomInset: CasacrewSpacing.kCasacrewSpacingL,
    isWide: true,
    layoutBuilder: (header, sectionHeader, featured, otherWorks) => Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        header,
        sectionHeader,
        otherWorks == null
            ? featured
            : Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(flex: 6, child: featured),
                  const SizedBox(width: CasacrewSpacing.kCasacrewSpacingM),
                  Expanded(flex: 5, child: otherWorks),
                ],
              ),
      ],
    ),
  );
}
