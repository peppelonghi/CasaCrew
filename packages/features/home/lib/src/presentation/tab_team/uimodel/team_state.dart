import 'package:casacrew_domain/casacrew_domain.dart';

/// Cosa mostra il tab: caricamento, le card, o l'errore con "Riprova".
enum TeamStatus { loading, list, error }

/// Una card: il membro e le attività del suo ruolo, nell'ordine di
/// [CrewTaskKind.of]. Le etichette le traduce la View (`team_labels.dart`).
class TeamCardUiModel {
  const TeamCardUiModel({required this.member, required this.tasks});

  final CrewMember member;
  final List<CrewTaskKind> tasks;
}

/// Lo stato del tab Team.
class TeamData {
  const TeamData({this.status = TeamStatus.loading, this.cards = const []});

  final TeamStatus status;

  /// Solo i membri attivi, nell'ordine dei ruoli.
  final List<TeamCardUiModel> cards;

  TeamData copyWith({TeamStatus? status, List<TeamCardUiModel>? cards}) =>
      TeamData(status: status ?? this.status, cards: cards ?? this.cards);
}

extension TeamMembersUiMapper on List<CrewMember> {
  List<TeamCardUiModel> toTeamCards() => [
    for (final m in where((m) => m.active))
      TeamCardUiModel(member: m, tasks: CrewTaskKind.of(m.role)),
  ];
}
