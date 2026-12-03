import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:flutter/material.dart';

import '../../event/recent_event.dart';
import '../../uimodel/recent_ui_models.dart';

class RecentOtherWorksSection extends StatelessWidget {
  const RecentOtherWorksSection({
    super.key,
    required this.works,
    required this.onIntent,
  });

  final List<RecentWorkUiModel> works;
  final void Function(RecentIntent intent) onIntent;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      for (final item in works) ...[
        CrewDraftCard(
          thumbnail: item.thumbnail,
          caption: item.title.asText(context),
          meta: item.kind.asText(context),
          date: item.date,
          onTap: () => onIntent(RecentDraftResumeRequested(item.draft)),
        ),
        const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
      ],
    ],
  );
}
