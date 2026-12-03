import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:flutter/material.dart';

import '../../event/post_event.dart';
import '../../uimodel/post_state.dart';
import '../widgets/post_content.dart';

class PostCompactLayout extends StatelessWidget {
  const PostCompactLayout({
    super.key,
    required this.data,
    required this.onIntent,
  });

  final PostData data;
  final void Function(PostIntent intent) onIntent;

  @override
  Widget build(BuildContext context) => PostContent(
    data: data,
    onIntent: onIntent,
    bottomInset: CasacrewSpacing.kCasacrewSpacingXXL * 2,
    layoutBuilder: (header, editor, preview) => Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        header,
        const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
        ...editor,
        const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
        preview,
      ],
    ),
  );
}
