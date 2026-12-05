import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:flutter/material.dart';

import '../../../../../l10n/home_localizations.dart';
import '../../event/agenda_event.dart';
import '../../uimodel/agenda_state.dart';
import '../../uimodel/agenda_ui_models.dart';

typedef AgendaGroupsBuilder = Widget Function(List<AgendaDayGroupUiModel> groups);

/// Shared viewport and state composition for [AgendaCompactLayout] and
/// [AgendaExpandedLayout].
class AgendaContent extends StatelessWidget {
  const AgendaContent({
    super.key,
    required this.data,
    required this.onIntent,
    required this.groupsBuilder,
  });

  final AgendaData data;
  final ValueChanged<AgendaIntent> onIntent;
  final AgendaGroupsBuilder groupsBuilder;

  @override
  Widget build(BuildContext context) {
    final l10n = HomeLocalizations.of(context)!;
    return CrewPaginatedView(
      hasMore: data.hasMore,
      isLoadingMore: data.isLoadingMore,
      onLoadMore: () => onIntent(const AgendaLoadMoreRequested()),
      onRefresh: () async => onIntent(const AgendaRefreshRequested()),
      builder: (_, footer) => ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(
          CasacrewSpacing.kCasacrewSpacingM,
          CasacrewSpacing.kCasacrewSpacingL,
          CasacrewSpacing.kCasacrewSpacingM,
          CasacrewSpacing.kCasacrewSpacingXXL * 2,
        ),
        children: [
          CrewHomeHeader(
            eyebrow: l10n.agendaEyebrow,
            title: l10n.agendaHeading,
            subtitle: l10n.agendaSubtitle,
          ),
          const SizedBox(height: CasacrewSpacing.kCasacrewSpacingL),
          switch (data.status) {
            AgendaStatus.loading => CrewStateView(
              kind: CrewStateKind.loading,
              message: l10n.agendaLoading,
            ),
            AgendaStatus.disconnected => _AgendaEmptyCard(
              title: l10n.agendaDisconnectedTitle,
              body: l10n.agendaDisconnectedBody,
              actionLabel: l10n.recentAgendaConnectCta,
              onAction: () => onIntent(const AgendaConnectRequested()),
            ),
            AgendaStatus.empty => _AgendaEmptyCard(
              title: l10n.agendaEmptyTitle,
              body: l10n.agendaEmptyBody,
            ),
            AgendaStatus.error => CrewStateView(
              kind: CrewStateKind.error,
              message: l10n.agendaErrorBody,
              retryLabel: l10n.studioRetry,
              onRetry: () => onIntent(const AgendaRefreshRequested()),
            ),
            AgendaStatus.loaded => Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                groupsBuilder(data.events.toDayGroups()),
                ?footer,
                const SizedBox(height: CasacrewSpacing.kCasacrewSpacingL),
                Align(
                  alignment: Alignment.centerLeft,
                  child: CrewButton(
                    label: l10n.agendaDisconnectCta,
                    style: CrewButtonStyle.text,
                    onPressed: () =>
                        onIntent(const AgendaDisconnectRequested()),
                  ),
                ),
              ],
            ),
          },
        ],
      ),
    );
  }
}

class AgendaDayGroupCard extends StatelessWidget {
  const AgendaDayGroupCard({super.key, required this.group});

  final AgendaDayGroupUiModel group;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        CrewSectionHeader(group.dateLabel.asText(context)),
        const SizedBox(height: CasacrewSpacing.kCasacrewSpacingS),
        CrewGlass(
          borderRadius: CasacrewRadius.brPanel,
          child: Column(
            children: [
              for (var j = 0; j < group.events.length; j++) ...[
                if (j > 0)
                  const SizedBox(height: CasacrewSpacing.kCasacrewSpacingXS),
                _AgendaEventRow(event: group.events[j]),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _AgendaEventRow extends StatelessWidget {
  const _AgendaEventRow({required this.event});

  final AgendaEventUiModel event;

  @override
  Widget build(BuildContext context) {
    final time = event.timeLabel.asText(context);
    final subtitle = event.subtitle.isEmpty
        ? time
        : '$time · ${event.subtitle}';
    return CrewListRow(
      leading: const Icon(Icons.event_outlined),
      title: event.title,
      subtitle: subtitle,
    );
  }
}

class _AgendaEmptyCard extends StatelessWidget {
  const _AgendaEmptyCard({
    required this.title,
    required this.body,
    this.actionLabel,
    this.onAction,
  });

  final String title;
  final String body;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return CrewGlass(
      borderRadius: CasacrewRadius.brPanel,
      padding: const EdgeInsets.all(CasacrewSpacing.kCasacrewSpacingL),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CrewText.titleMedium(title),
          const SizedBox(height: CasacrewSpacing.kCasacrewSpacingXS),
          CrewText.bodyMedium(body),
          if (actionLabel != null && onAction != null) ...[
            const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
            CrewButton(
              label: actionLabel!,
              style: CrewButtonStyle.secondary,
              onPressed: onAction,
            ),
          ],
        ],
      ),
    );
  }
}
