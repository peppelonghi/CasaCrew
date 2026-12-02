import 'package:casacrew_domain/casacrew_domain.dart';

/// A che punto è l'elenco dei lavori recenti.
enum RecentStatus { loading, empty, list, error }

class HomeData {
  const HomeData({
    this.status = RecentStatus.loading,
    this.featured,
    this.others = const [],
  });

  final RecentStatus status;

  /// L'ultima bozza modificata: la card grande con "Riprendi".
  final Draft? featured;

  /// Le altre bozze recenti, dalla più recente.
  final List<Draft> others;

  HomeData copyWith({
    RecentStatus? status,
    Draft? featured,
    List<Draft>? others,
  }) => HomeData(
    status: status ?? this.status,
    featured: featured ?? this.featured,
    others: others ?? this.others,
  );
}
