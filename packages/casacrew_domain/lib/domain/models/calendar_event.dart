import 'package:equatable/equatable.dart';

/// Whether the user has linked their Google Calendar on this device.
enum CalendarConnectionStatus { disconnected, connected }

/// Upcoming calendar appointment shown in the Recent tab agenda card.
class CalendarEvent extends Equatable {
  const CalendarEvent({
    required this.id,
    required this.title,
    required this.start,
    required this.end,
    this.location,
    this.calendarName,
    this.isAllDay = false,
  });

  final String id;
  final String title;
  final DateTime start;
  final DateTime end;
  final String? location;
  final String? calendarName;
  final bool isAllDay;

  @override
  List<Object?> get props => [
    id,
    title,
    start,
    end,
    location,
    calendarName,
    isAllDay,
  ];
}

/// Snapshot of the user's Google Calendar connection and next event.
class CalendarSummary extends Equatable {
  const CalendarSummary({required this.status, this.nextEvent});

  const CalendarSummary.disconnected()
    : status = CalendarConnectionStatus.disconnected,
      nextEvent = null;

  final CalendarConnectionStatus status;
  final CalendarEvent? nextEvent;

  @override
  List<Object?> get props => [status, nextEvent];
}

/// Snapshot of the user's Google Calendar connection and upcoming events.
class CalendarAgenda extends Equatable {
  const CalendarAgenda({
    required this.status,
    this.events = const [],
    this.nextPageToken,
  });

  const CalendarAgenda.disconnected()
    : status = CalendarConnectionStatus.disconnected,
      events = const [],
      nextPageToken = null;

  final CalendarConnectionStatus status;
  final List<CalendarEvent> events;
  final String? nextPageToken;

  bool get hasMore => nextPageToken != null && nextPageToken!.isNotEmpty;

  @override
  List<Object?> get props => [status, events, nextPageToken];
}
