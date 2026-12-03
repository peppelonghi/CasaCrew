import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:casacrew_home/l10n/home_localizations.dart';
import 'package:flutter/material.dart';

import '../../event/recent_event.dart';
import '../../uimodel/recent_state.dart';
import '../../uimodel/recent_ui_models.dart';

class RecentFeaturedSection extends StatelessWidget {
  const RecentFeaturedSection({
    super.key,
    required this.data,
    required this.onIntent,
    required this.onNewWork,
  });

  final RecentData data;
  final void Function(RecentIntent intent) onIntent;
  final VoidCallback onNewWork;

  @override
  Widget build(BuildContext context) {
    final l10n = HomeLocalizations.of(context)!;
    final featured = data.featuredUi;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        switch (data.status) {
          RecentStatus.loading => CrewLoading(message: l10n.recentLoading),
          RecentStatus.empty => CrewEmptyState(
            icon: Icons.auto_awesome_outlined,
            title: l10n.recentEmptyTitle,
            message: l10n.recentEmptyMessage,
            actionLabel: l10n.recentNewWork,
            onAction: onNewWork,
          ),
          RecentStatus.error when featured == null => CrewErrorState(
            title: l10n.recentErrorTitle,
            message: l10n.recentErrorMessage,
            retryLabel: l10n.studioRetry,
            onRetry: () => onIntent(const RecentRefreshRequested()),
          ),
          RecentStatus.list || RecentStatus.error => Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (data.status == RecentStatus.error)
                CrewInlineNotice(
                  message: l10n.recentErrorMessage,
                  tone: CrewNoticeTone.warning,
                ),
              if (featured != null) ...[
                CrewMediaCard(
                  detailsOnMedia: true,
                  mediaFormat: featured.mediaFormat,
                  media: featured.thumbnail == null
                      ? null
                      : Image(image: featured.thumbnail!, fit: BoxFit.cover),
                  badgeLabel: featured.kind.asText(context),
                  title: featured.title.asText(context),
                  subtitle: featured.subtitle.asText(context),
                  priceOrMetric: featured.date.isEmpty ? null : featured.date,
                  onTap: () => onIntent(RecentDraftResumeRequested(featured.draft)),
                  action: CrewButton(
                    label: l10n.recentResume,
                    onPressed: () => onIntent(RecentDraftResumeRequested(featured.draft)),
                  ),
                ),
              ],
            ],
          ),
        },
      ],
    );
  }
}
