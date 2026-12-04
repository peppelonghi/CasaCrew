import 'package:casacrew_domain/casacrew_domain.dart';

/// Loading status for the recent work list.
enum RecentStatus { loading, empty, list, error }

/// Loading/connection status for the calendar agenda section.
enum RecentAgendaStatus { loading, connected, disconnected, error }

/// Generic section status for independent sections (team, materials).
enum RecentSectionStatus { loading, empty, loaded, error }

class RecentAgendaEvent {
  const RecentAgendaEvent({
    required this.id,
    required this.dateLabel,
    required this.title,
    required this.subtitle,
    required this.sourceLabel,
  });

  final String id;
  final String dateLabel;
  final String title;
  final String subtitle;
  final String sourceLabel;
}

class RecentAgendaState {
  const RecentAgendaState({
    this.status = RecentAgendaStatus.loading,
    this.nextEvent,
  });

  final RecentAgendaStatus status;
  final RecentAgendaEvent? nextEvent;

  RecentAgendaState copyWith({
    RecentAgendaStatus? status,
    RecentAgendaEvent? nextEvent,
    bool clearEvent = false,
  }) => RecentAgendaState(
    status: status ?? this.status,
    nextEvent: clearEvent ? null : (nextEvent ?? this.nextEvent),
  );
}

class RecentWorksState {
  const RecentWorksState({
    this.status = RecentStatus.loading,
    this.featured,
    this.others = const [],
  });

  final RecentStatus status;

  /// Most recently edited draft, shown as the featured card.
  final Draft? featured;

  /// Remaining recent drafts, newest first.
  final List<Draft> others;

  RecentWorksState copyWith({
    RecentStatus? status,
    Draft? featured,
    List<Draft>? others,
  }) => RecentWorksState(
    status: status ?? this.status,
    featured: featured ?? this.featured,
    others: others ?? this.others,
  );
}

class RecentAgentItem {
  const RecentAgentItem({
    required this.role,
    required this.name,
    required this.initial,
  });

  final CrewRole role;
  final String name;
  final String initial;

  String get id => role.name;
}

class RecentTeamState {
  const RecentTeamState({
    this.status = RecentSectionStatus.loading,
    this.agents = const [],
  });

  final RecentSectionStatus status;
  final List<RecentAgentItem> agents;

  RecentTeamState copyWith({
    RecentSectionStatus? status,
    List<RecentAgentItem>? agents,
  }) => RecentTeamState(
    status: status ?? this.status,
    agents: agents ?? this.agents,
  );
}

class RecentMaterialItem {
  const RecentMaterialItem({
    required this.id,
    required this.title,
    required this.subtitle,
  });

  final String id;
  final String title;
  final String subtitle;
}

class RecentMaterialsState {
  const RecentMaterialsState({
    this.status = RecentSectionStatus.loading,
    this.items = const [],
  });

  final RecentSectionStatus status;
  final List<RecentMaterialItem> items;

  RecentMaterialsState copyWith({
    RecentSectionStatus? status,
    List<RecentMaterialItem>? items,
  }) => RecentMaterialsState(
    status: status ?? this.status,
    items: items ?? this.items,
  );
}

class RecentData {
  const RecentData({
    this.agenda = const RecentAgendaState(),
    this.works = const RecentWorksState(),
    this.team = const RecentTeamState(),
    this.materials = const RecentMaterialsState(),
  });

  final RecentAgendaState agenda;
  final RecentWorksState works;
  final RecentTeamState team;
  final RecentMaterialsState materials;

  RecentData copyWith({
    RecentAgendaState? agenda,
    RecentWorksState? works,
    RecentTeamState? team,
    RecentMaterialsState? materials,
  }) => RecentData(
    agenda: agenda ?? this.agenda,
    works: works ?? this.works,
    team: team ?? this.team,
    materials: materials ?? this.materials,
  );
}
