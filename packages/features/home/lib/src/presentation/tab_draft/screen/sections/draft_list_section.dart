import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_home/l10n/home_localizations.dart';
import 'package:flutter/material.dart';

import '../../uimodel/draft_ui_models.dart';

/// Elenco delle bozze con i suoi stati: caricamento, vuoto, errore, elenco.
class DraftListSection extends StatelessWidget {
  const DraftListSection({
    super.key,
    required this.status,
    this.drafts = const [],
    this.isGrid = false,
    required this.onCreateGraphic,
    required this.onRetry,
    this.filterBar,
    this.filteredEmpty,
    this.onDraftTap,
    this.actionsBuilder,
  });

  final DraftListStatus status;
  final List<DraftUiModel> drafts;
  final bool isGrid;
  final VoidCallback? onCreateGraphic;
  final VoidCallback onRetry;
  final Widget? filterBar;
  final Widget? filteredEmpty;
  final void Function(int index)? onDraftTap;
  final List<Widget> Function(int index)? actionsBuilder;

  @override
  Widget build(BuildContext context) {
    final l10n = HomeLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        CrewText.titleLarge(l10n.bozzeDraftsTitle),
        if (filterBar != null && status == DraftListStatus.list) ...[
          const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
          filterBar!,
        ],
        const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
        ..._body(l10n),
      ],
    );
  }

  List<Widget> _body(HomeLocalizations l10n) => switch (status) {
    DraftListStatus.loading => [_panel(CrewLoading(message: l10n.bozzeLoading))],
    DraftListStatus.empty => [
      _panel(
        CrewEmptyState(
          icon: Icons.description_outlined,
          title: l10n.bozzeEmptyTitle,
          message: l10n.bozzeEmptyMessage,
        ),
      ),
    ],
    DraftListStatus.error => [
      _panel(
        CrewErrorState(
          title: l10n.bozzeErrorTitle,
          message: l10n.bozzeErrorMessage,
          retryLabel: l10n.studioRetry,
          onRetry: onRetry,
        ),
      ),
    ],
    DraftListStatus.list => drafts.isEmpty && filteredEmpty != null
        ? [_panel(filteredEmpty!)]
        : (isGrid ? _gridBody(l10n) : _listBody(l10n)),
  };

  Widget _card(HomeLocalizations l10n, int index) {
    final draft = drafts[index];
    final isProperty = draft.kind == DraftKind.property;
    return CrewDraftCard(
      thumbnail: draft.thumbnail,
      badge: CrewStatusChip(
        label: isProperty ? l10n.bozzeKindProperty : l10n.bozzeKindTopic,
        tone: isProperty ? CrewStatusTone.success : CrewStatusTone.info,
        showDot: false,
      ),
      caption: draft.caption,
      meta: draft.meta,
      date: draft.date,
      onTap: onDraftTap == null ? null : () => onDraftTap!(index),
      actions: actionsBuilder?.call(index) ?? const [],
    );
  }

  List<Widget> _listBody(HomeLocalizations l10n) => [
    for (var i = 0; i < drafts.length; i++) ...[
      if (i > 0)
        const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
      _card(l10n, i),
    ],
  ];

  List<Widget> _gridBody(HomeLocalizations l10n) => [
    for (var i = 0; i < drafts.length; i += 2) ...[
      if (i > 0) const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
      Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: _card(l10n, i)),
          const SizedBox(width: CasacrewSpacing.kCasacrewSpacingM),
          Expanded(
            child: i + 1 < drafts.length
                ? _card(l10n, i + 1)
                : const SizedBox.shrink(),
          ),
        ],
      ),
    ],
  ];

  Widget _panel(Widget child) => CrewGlass(
    padding: const EdgeInsets.all(CasacrewSpacing.kCasacrewSpacingL),
    child: child,
  );
}
