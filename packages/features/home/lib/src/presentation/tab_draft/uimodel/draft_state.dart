import 'package:casacrew_domain/casacrew_domain.dart';

import 'draft_ui_models.dart';

class DraftData {
  const DraftData({
    this.status = DraftListStatus.loading,
    this.drafts = const [],
    this.accounts = const DraftAccountsUiModel(),
  });

  final DraftListStatus status;
  final List<Draft> drafts;
  final DraftAccountsUiModel accounts;

  DraftData copyWith({
    DraftListStatus? status,
    List<Draft>? drafts,
    DraftAccountsUiModel? accounts,
  }) => DraftData(
    status: status ?? this.status,
    drafts: drafts ?? this.drafts,
    accounts: accounts ?? this.accounts,
  );
}
