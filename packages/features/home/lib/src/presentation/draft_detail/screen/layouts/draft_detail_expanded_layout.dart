import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:flutter/material.dart';

import '../../event/draft_detail_event.dart';
import '../../uimodel/draft_detail_state.dart';
import '../widgets/draft_detail_content.dart';

class DraftDetailExpandedLayout extends StatelessWidget {
  const DraftDetailExpandedLayout({
    super.key,
    required this.data,
    required this.onIntent,
  });

  final DraftDetailData data;
  final void Function(DraftDetailIntent intent) onIntent;

  @override
  Widget build(BuildContext context) => DraftDetailContent(
    data: data,
    onIntent: onIntent,
    layoutBuilder: (header, previewCard, details) => Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: CrewBreakpoints.detailMaxWidth),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            header,
            const SizedBox(height: CasacrewSpacing.kCasacrewSpacingL),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 2, child: previewCard),
                const SizedBox(width: CasacrewSpacing.kCasacrewSpacingL),
                Expanded(
                  flex: 3,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: details,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    ),
  );
}
