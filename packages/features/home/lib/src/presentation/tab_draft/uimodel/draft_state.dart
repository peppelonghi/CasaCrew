import 'package:casacrew_domain/casacrew_domain.dart';

import 'draft_ui_models.dart';

class DraftData {
  const DraftData({
    this.status = DraftListStatus.loading,
    this.drafts = const [],
    this.filter = DraftKindFilter.all,
    this.accounts = const DraftAccountsUiModel(),
  });

  final DraftListStatus status;
  final List<Draft> drafts;
  final DraftKindFilter filter;
  final DraftAccountsUiModel accounts;

  List<Draft> get filteredDrafts => switch (filter) {
    DraftKindFilter.all => drafts,
    DraftKindFilter.property =>
      drafts.where((d) => d.kind == DraftKind.property).toList(),
    DraftKindFilter.topic =>
      drafts.where((d) => d.kind == DraftKind.topic).toList(),
  };

  DraftData copyWith({
    DraftListStatus? status,
    List<Draft>? drafts,
    DraftKindFilter? filter,
    DraftAccountsUiModel? accounts,
  }) => DraftData(
    status: status ?? this.status,
    drafts: drafts ?? this.drafts,
    filter: filter ?? this.filter,
    accounts: accounts ?? this.accounts,
  );
}
