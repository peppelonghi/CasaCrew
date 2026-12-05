import 'package:casacrew_common/casacrew_common.dart';

import '../models/calendar_event.dart';

/// Google Calendar connection and upcoming events.
abstract class CalendarRepository {
  /// Restores an existing Google Calendar session if present and returns the
  /// next upcoming appointment.
  Future<Result<CalendarSummary>> getNextEvent();

  /// Prompts the user to connect Google Calendar and fetches the next event.
  Future<Result<CalendarSummary>> connect();

  /// Signs out from the Google Calendar session on this device.
  Future<Result<void>> disconnect();
}
