import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_home/l10n/home_localizations.dart';
import 'package:flutter/material.dart';

import '../../event/recent_event.dart';
import '../../uimodel/recent_state.dart';
import '../../uimodel/recent_ui_models.dart';

/// Builds the cards of the recent works grid: the first one is the featured
/// work, the others are the tiles. The responsive layout arranges them.
typedef RecentWorksGridBuilder =
    Widget Function(Widget featured, List<Widget> tiles);

/// "I tuoi lavori recenti": shows the state or the (max 5) generic works grid
/// chosen by [RecentWorksUiModel].
class RecentWorksSection extends StatelessWidget {
  const RecentWorksSection({
    super.key,
    required this.data,
    required this.onIntent,
    required this.gridBuilder,
    this.wide = false,
  });

  final RecentData data;
  final void Function(RecentIntent intent) onIntent;
  final RecentWorksGridBuilder gridBuilder;

  /// Web / tablet: smaller featured thumbnail, tiles as horizontal rows.
  final bool wide;

  @override
  Widget build(BuildContext context) {
    if (data.works.status == RecentStatus.empty) {
      return _EmptyWorksCard(
        onCreate: () =>
            onIntent(const RecentNewWorkRequested(kind: DraftKind.property)),
      );
    }

    return switch (data.worksUi) {
      RecentWorksStateUiModel(:final kind, :final message, :final retryLabel) =>
        CrewStateView(
          kind: kind,
          message: message.asText(context),
          retryLabel: retryLabel?.asText(context),
          onRetry: retryLabel == null
              ? null
              : () => onIntent(const RecentWorksRetryRequested()),
        ),
      RecentWorksListUiModel(:final featured, :final others, :final notice) =>
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (notice != null) ...[
              CrewInlineNotice(
                message: notice.asText(context),
                tone: CrewNoticeTone.warning,
              ),
              const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
            ],
            if (featured != null)
              gridBuilder(_card(context, featured, isFeatured: true), [
                for (final work in others)
                  _card(context, work, isFeatured: false),
              ]),
          ],
        ),
    };
  }

  Widget _card(
    BuildContext context,
    RecentWorkUiModel work, {
    required bool isFeatured,
  }) => CrewRecentWorkTile(
    thumbnail: work.thumbnail,
    title: work.title.asText(context),
    meta: work.meta.asText(context),
    date: work.date,
    featured: isFeatured,
    wide: wide,
    onTap: () => onIntent(RecentDraftResumeRequested(work.draft)),
  );
}

class _EmptyWorksCard extends StatelessWidget {
  const _EmptyWorksCard({required this.onCreate});

  final VoidCallback onCreate;

  @override
  Widget build(BuildContext context) {
    final l10n = HomeLocalizations.of(context)!;
    return CrewGlass(
      borderRadius: CasacrewRadius.brPanel,
      padding: const EdgeInsets.all(CasacrewSpacing.kCasacrewSpacingL),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: CasacrewSpacing.kCasacrewSpacingS,
            runSpacing: CasacrewSpacing.kCasacrewSpacingS,
            children: [
              CrewStatusChip(label: l10n.recentNewWorkProperty),
              CrewStatusChip(label: l10n.recentEmptyFeaturedTag),
            ],
          ),
          const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
          CrewText.bodySmall(l10n.recentEmptyFeaturedEyebrow),
          const SizedBox(height: CasacrewSpacing.kCasacrewSpacingXS),
          CrewText.headlineMedium(l10n.recentEmptyFeaturedTitle),
          const SizedBox(height: CasacrewSpacing.kCasacrewSpacingXS),
          CrewText.bodyMedium(l10n.recentEmptyFeaturedBody),
          const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
          CrewButton(
            label: l10n.recentEmptyFeaturedCta,
            style: CrewButtonStyle.primary,
            onPressed: onCreate,
          ),
        ],
      ),
    );
  }
}
