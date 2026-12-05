import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../dto/calendar_event_dto.dart';

part 'google_calendar_api_client.g.dart';

/// Retrofit client for the Google Calendar REST API (versioned via
/// `NetworkConfig.googleCalendar().versionedBaseUrl`).
@RestApi()
abstract class GoogleCalendarApiClient {
  factory GoogleCalendarApiClient(Dio dio, {String? baseUrl}) =
      _GoogleCalendarApiClient;

  @GET('/calendars/primary/events')
  Future<CalendarEventsResponseDto> listPrimaryEvents({
    @Header('Authorization') required String authorization,
    @Query('timeMin') required String timeMin,
    @Query('singleEvents') bool singleEvents = true,
    @Query('orderBy') String orderBy = 'startTime',
    @Query('maxResults') int maxResults = 1,
    @Query('pageToken') String? pageToken,
  });
}
