import 'package:casacrew_design_system/casacrew_design_system.dart';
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
    this.onDraftTap,
    this.actionsBuilder,
  });

  final DraftListStatus status;
  final List<DraftUiModel> drafts;
  final bool isGrid;
  final VoidCallback? onCreateGraphic;
  final VoidCallback onRetry;
  final void Function(int index)? onDraftTap;
  final List<Widget> Function(int index)? actionsBuilder;

  @override
  Widget build(BuildContext context) {
    final l10n = HomeLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: CasacrewSpacing.kCasacrewSpacingS,
          runSpacing: CasacrewSpacing.kCasacrewSpacingS,
          children: [
            CrewText.titleLarge(l10n.bozzeDraftsTitle),
            CrewButton(
              label: l10n.bozzeCreateGraphic,
              onPressed: onCreateGraphic,
            ),
          ],
        ),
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
    DraftListStatus.list => isGrid ? _gridBody() : _listBody(),
  };

  List<Widget> _listBody() => [
    for (final (index, draft) in drafts.indexed) ...[
      if (index > 0)
        const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
      CrewDraftCard(
        thumbnail: draft.thumbnail,
        caption: draft.caption,
        meta: draft.meta,
        date: draft.date,
        onTap: onDraftTap == null ? null : () => onDraftTap!(index),
        actions: actionsBuilder?.call(index) ?? const [],
      ),
    ],
  ];

  List<Widget> _gridBody() => [
    for (var i = 0; i < drafts.length; i += 2) ...[
      if (i > 0) const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
      Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: CrewDraftCard(
              thumbnail: drafts[i].thumbnail,
              caption: drafts[i].caption,
              meta: drafts[i].meta,
              date: drafts[i].date,
              onTap: onDraftTap == null ? null : () => onDraftTap!(i),
              actions: actionsBuilder?.call(i) ?? const [],
            ),
          ),
          const SizedBox(width: CasacrewSpacing.kCasacrewSpacingM),
          Expanded(
            child: i + 1 < drafts.length
                ? CrewDraftCard(
                    thumbnail: drafts[i + 1].thumbnail,
                    caption: drafts[i + 1].caption,
                    meta: drafts[i + 1].meta,
                    date: drafts[i + 1].date,
                    onTap: onDraftTap == null
                        ? null
                        : () => onDraftTap!(i + 1),
                    actions: actionsBuilder?.call(i + 1) ?? const [],
                  )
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
