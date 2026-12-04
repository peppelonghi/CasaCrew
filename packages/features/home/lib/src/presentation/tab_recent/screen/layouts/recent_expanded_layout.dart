import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:flutter/material.dart';

import '../../event/recent_event.dart';
import '../../uimodel/recent_state.dart';
import '../widgets/recent_content.dart';

/// Web / tablet: the first work takes two rows on the left, the others fill
/// two columns by two rows on the right.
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
    worksGridBuilder: (featured, tiles) {
      if (tiles.isEmpty) return featured;
      return IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(flex: 7, child: featured),
            const SizedBox(width: CasacrewSpacing.kCasacrewSpacingM),
            Expanded(
              flex: 10,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (var row = 0; row < tiles.length; row += 2) ...[
                    if (row > 0)
                      const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
                    Expanded(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Expanded(child: tiles[row]),
                          const SizedBox(
                            width: CasacrewSpacing.kCasacrewSpacingM,
                          ),
                          Expanded(
                            child: row + 1 < tiles.length
                                ? tiles[row + 1]
                                : const SizedBox(),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      );
    },
  );
}
