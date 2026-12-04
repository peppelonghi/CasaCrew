import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:flutter/material.dart';

import '../../event/recent_event.dart';
import '../../uimodel/recent_state.dart';
import '../widgets/recent_content.dart';

/// Mobile: the first work spans the full width, the others sit below it in
/// two columns.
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
    worksGridBuilder: (featured, tiles) => Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        featured,
        for (var i = 0; i < tiles.length; i += 2) ...[
          const SizedBox(height: CasacrewSpacing.kCasacrewSpacingSM),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: tiles[i]),
              const SizedBox(width: CasacrewSpacing.kCasacrewSpacingSM),
              Expanded(
                child: i + 1 < tiles.length ? tiles[i + 1] : const SizedBox(),
              ),
            ],
          ),
        ],
      ],
    ),
  );
}
