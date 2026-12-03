import 'package:casacrew_domain/casacrew_domain.dart';

/// Loading status for the recent work list.
enum RecentStatus { loading, empty, list, error }

class RecentData {
  const RecentData({
    this.status = RecentStatus.loading,
    this.featured,
    this.others = const [],
  });

  final RecentStatus status;

  /// Most recently edited draft, shown as the featured card.
  final Draft? featured;

  /// Remaining recent drafts, newest first.
  final List<Draft> others;

  RecentData copyWith({
    RecentStatus? status,
    Draft? featured,
    List<Draft>? others,
  }) => RecentData(
    status: status ?? this.status,
    featured: featured ?? this.featured,
    others: others ?? this.others,
  );
}
