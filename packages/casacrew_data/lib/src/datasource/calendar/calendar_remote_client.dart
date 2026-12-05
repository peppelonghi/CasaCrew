import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_network/casacrew_network.dart';
import 'package:injectable/injectable.dart';

/// Remote datasource for Google Calendar (OAuth + Retrofit API).
abstract class CalendarRemoteClient {
  Future<CalendarSummary> getNextEvent();
  Future<CalendarSummary> connect();
  Future<void> disconnect();
}

@LazySingleton(as: CalendarRemoteClient)
class CalendarRemoteClientImpl implements CalendarRemoteClient {
  CalendarRemoteClientImpl({
    required GoogleCalendarAuthClient authClient,
    required GoogleCalendarApiClient apiClient,
  }) : _authClient = authClient,
       _apiClient = apiClient;

  final GoogleCalendarAuthClient _authClient;
  final GoogleCalendarApiClient _apiClient;

  @override
  Future<CalendarSummary> getNextEvent() async {
    final token = await _authClient.tryRestoreAccessToken();
    if (token == null || token.isEmpty) {
      return const CalendarSummary.disconnected();
    }
    return _fetchNextEvent(token);
  }

  @override
  Future<CalendarSummary> connect() async {
    final token = await _authClient.connectAndGetAccessToken();
    if (token == null || token.isEmpty) {
      return const CalendarSummary.disconnected();
    }
    return _fetchNextEvent(token);
  }

  @override
  Future<void> disconnect() => _authClient.disconnect();

  Future<CalendarSummary> _fetchNextEvent(String accessToken) async {
    final response = await _apiClient.listPrimaryEvents(
      authorization: 'Bearer $accessToken',
      timeMin: DateTime.now().toUtc().toIso8601String(),
    );
    final item = response.items.firstOrNull;
    return CalendarSummary(
      status: CalendarConnectionStatus.connected,
      nextEvent: item == null
          ? null
          : _toDomain(item, calendarName: response.summary),
    );
  }

  CalendarEvent? _toDomain(CalendarEventDto dto, {String? calendarName}) {
    final startRaw = dto.start?.dateTime ?? dto.start?.date;
    final endRaw = dto.end?.dateTime ?? dto.end?.date;
    final start = startRaw == null ? null : DateTime.tryParse(startRaw)?.toLocal();
    if (start == null) return null;
    final end = (endRaw == null ? null : DateTime.tryParse(endRaw)?.toLocal()) ??
        start.add(const Duration(hours: 1));

    return CalendarEvent(
      id: dto.id ?? '',
      title: (dto.summary ?? '').trim(),
      start: start,
      end: end,
      location: dto.location?.trim(),
      calendarName: calendarName?.trim(),
      isAllDay: dto.start?.dateTime == null && dto.start?.date != null,
    );
  }
}
