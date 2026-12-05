import 'package:casacrew_data/src/datasource/calendar/calendar_remote_client.dart';
import 'package:casacrew_data/src/repositories/calendar_repository_impl.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_local/casacrew_local.dart';
import 'package:casacrew_network/casacrew_network.dart';
import 'package:casacrew_test_utils/casacrew_test_utils.dart';

class MockGoogleCalendarAuthClient extends Mock
    implements GoogleCalendarAuthClient {}

class MockGoogleCalendarApiClient extends Mock
    implements GoogleCalendarApiClient {}

class MockCalendarLocalDataSource extends Mock
    implements CalendarLocalDataSource {}

class CalendarRepositoryImplTest extends BaseTest {
  late MockGoogleCalendarAuthClient authClient;
  late MockGoogleCalendarApiClient apiClient;
  late MockCalendarLocalDataSource localDataSource;
  late CalendarRepositoryImpl repository;

  @override
  void setUpEach() {
    authClient = MockGoogleCalendarAuthClient();
    apiClient = MockGoogleCalendarApiClient();
    localDataSource = MockCalendarLocalDataSource();
    when(() => localDataSource.isConnected()).thenAnswer((_) async => true);
    when(() => localDataSource.setConnected(any())).thenAnswer((_) async {});
    repository = CalendarRepositoryImpl(
      remoteClient: CalendarRemoteClientImpl(
        authClient: authClient,
        apiClient: apiClient,
      ),
      localDataSource: localDataSource,
    );
  }

  @override
  void tests() {
    test('getNextEvent stays disconnected without calling auth when local flag is false', () async {
      when(() => localDataSource.isConnected()).thenAnswer((_) async => false);

      final result = await repository.getNextEvent();

      expect(
        (result as Success<CalendarSummary>).data.status,
        CalendarConnectionStatus.disconnected,
      );
      verifyNever(() => authClient.tryRestoreAccessToken());
    });

    test('getNextEvent returns disconnected when no token is present', () async {
      when(() => authClient.tryRestoreAccessToken()).thenAnswer((_) async => null);

      final result = await repository.getNextEvent();

      expect(result, isA<Success<CalendarSummary>>());
      expect(
        (result as Success<CalendarSummary>).data.status,
        CalendarConnectionStatus.disconnected,
      );
      verifyNever(
        () => apiClient.listPrimaryEvents(
          authorization: any(named: 'authorization'),
          timeMin: any(named: 'timeMin'),
        ),
      );
    });

    test('getNextEvent maps primary event when token is restored', () async {
      when(
        () => authClient.tryRestoreAccessToken(),
      ).thenAnswer((_) async => 'tok-123');
      when(
        () => apiClient.listPrimaryEvents(
          authorization: 'Bearer tok-123',
          timeMin: any(named: 'timeMin'),
        ),
      ).thenAnswer(
        (_) async => const CalendarEventsResponseDto(
          summary: 'principale',
          items: [
            CalendarEventDto(
              id: 'ev-1',
              summary: 'Visita a Villa indipendente',
              location: 'Aci Castello',
              start: CalendarEventTimeDto(dateTime: '2026-12-04T15:30:00Z'),
              end: CalendarEventTimeDto(dateTime: '2026-12-04T16:15:00Z'),
            ),
          ],
        ),
      );

      final result = await repository.getNextEvent();

      final summary = (result as Success<CalendarSummary>).data;
      expect(summary.status, CalendarConnectionStatus.connected);
      expect(summary.nextEvent?.id, 'ev-1');
      expect(summary.nextEvent?.title, 'Visita a Villa indipendente');
      expect(summary.nextEvent?.location, 'Aci Castello');
      expect(summary.nextEvent?.calendarName, 'principale');
      expect(summary.nextEvent?.isAllDay, isFalse);
    });

    test('connect returns disconnected when user cancels prompt', () async {
      when(
        () => authClient.connectAndGetAccessToken(),
      ).thenAnswer((_) async => null);

      final result = await repository.connect();

      expect(
        (result as Success<CalendarSummary>).data.status,
        CalendarConnectionStatus.disconnected,
      );
    });

    test('getNextEvent returns Failure when API call throws', () async {
      when(
        () => authClient.tryRestoreAccessToken(),
      ).thenAnswer((_) async => 'tok-123');
      when(
        () => apiClient.listPrimaryEvents(
          authorization: any(named: 'authorization'),
          timeMin: any(named: 'timeMin'),
        ),
      ).thenThrow(Exception('network down'));

      final result = await repository.getNextEvent();

      expect(result, isA<Failure<CalendarSummary>>());
    });

    test('getUpcomingEvents stays disconnected when local flag is false', () async {
      when(() => localDataSource.isConnected()).thenAnswer((_) async => false);

      final result = await repository.getUpcomingEvents();

      final agenda = (result as Success<CalendarAgenda>).data;
      expect(agenda.status, CalendarConnectionStatus.disconnected);
      expect(agenda.events, isEmpty);
      verifyNever(() => authClient.tryRestoreAccessToken());
    });

    test('getUpcomingEvents maps multiple events when connected', () async {
      when(
        () => authClient.tryRestoreAccessToken(),
      ).thenAnswer((_) async => 'tok-123');
      when(
        () => apiClient.listPrimaryEvents(
          authorization: 'Bearer tok-123',
          timeMin: any(named: 'timeMin'),
          maxResults: 20,
          pageToken: 'page-1',
        ),
      ).thenAnswer(
        (_) async => const CalendarEventsResponseDto(
          summary: 'principale',
          nextPageToken: 'page-2',
          items: [
            CalendarEventDto(
              id: 'ev-1',
              summary: 'Visita Villa',
              start: CalendarEventTimeDto(dateTime: '2026-12-05T10:00:00Z'),
              end: CalendarEventTimeDto(dateTime: '2026-12-05T11:00:00Z'),
            ),
            CalendarEventDto(
              id: 'ev-2',
              summary: 'Rogito',
              start: CalendarEventTimeDto(date: '2026-12-06'),
              end: CalendarEventTimeDto(date: '2026-12-07'),
            ),
          ],
        ),
      );

      final result = await repository.getUpcomingEvents(pageToken: 'page-1');

      final agenda = (result as Success<CalendarAgenda>).data;
      expect(agenda.status, CalendarConnectionStatus.connected);
      expect(agenda.events, hasLength(2));
      expect(agenda.events[0].id, 'ev-1');
      expect(agenda.events[1].isAllDay, isTrue);
      expect(agenda.nextPageToken, 'page-2');
      expect(agenda.hasMore, isTrue);
    });
  }
}

void main() => CalendarRepositoryImplTest().run();
