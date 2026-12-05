import 'package:casacrew_domain/casacrew_domain.dart';

/// Loading and connection state for the Agenda screen.
enum AgendaStatus { loading, disconnected, empty, loaded, error }

class AgendaData {
  const AgendaData({
    this.status = AgendaStatus.loading,
    this.events = const [],
    this.nextPageToken,
    this.isLoadingMore = false,
  });

  final AgendaStatus status;
  final List<CalendarEvent> events;
  final String? nextPageToken;
  final bool isLoadingMore;

  bool get hasMore => nextPageToken != null && nextPageToken!.isNotEmpty;

  AgendaData copyWith({
    AgendaStatus? status,
    List<CalendarEvent>? events,
    String? nextPageToken,
    bool clearNextPageToken = false,
    bool? isLoadingMore,
  }) => AgendaData(
    status: status ?? this.status,
    events: events ?? this.events,
    nextPageToken: clearNextPageToken
        ? null
        : (nextPageToken ?? this.nextPageToken),
    isLoadingMore: isLoadingMore ?? this.isLoadingMore,
  );
}
