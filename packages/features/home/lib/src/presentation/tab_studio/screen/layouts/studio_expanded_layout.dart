import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:flutter/material.dart';

import '../../event/studio_event.dart';
import '../../uimodel/studio_state.dart';
import '../widgets/studio_content.dart';

class StudioExpandedLayout extends StatelessWidget {
  const StudioExpandedLayout({
    super.key,
    required this.data,
    required this.isLoading,
    required this.onIntent,
  });

  final StudioData data;
  final bool isLoading;
  final void Function(StudioIntent intent) onIntent;

  @override
  Widget build(BuildContext context) => StudioContent(
    data: data,
    isLoading: isLoading,
    onIntent: onIntent,
    bottomInset: CasacrewSpacing.kCasacrewSpacingL,
    layoutBuilder: (header, editor, preview) => Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        header,
        const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 3,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: editor,
              ),
            ),
            const SizedBox(width: CasacrewSpacing.kCasacrewSpacingM),
            Expanded(flex: 2, child: preview),
          ],
        ),
      ],
    ),
  );
}
