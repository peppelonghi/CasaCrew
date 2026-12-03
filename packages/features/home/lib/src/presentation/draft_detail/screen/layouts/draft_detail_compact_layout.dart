import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:flutter/material.dart';

import '../../event/draft_detail_event.dart';
import '../../uimodel/draft_detail_state.dart';
import '../widgets/draft_detail_content.dart';

class DraftDetailCompactLayout extends StatelessWidget {
  const DraftDetailCompactLayout({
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
    layoutBuilder: (header, previewCard, details) => Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        header,
        const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
        previewCard,
        const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
        ...details,
      ],
    ),
  );
}
