import 'package:casacrew_core/casacrew_core.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_home/src/presentation/tab_agenda/event/agenda_event.dart';
import 'package:casacrew_home/src/presentation/tab_agenda/uimodel/agenda_state.dart';
import 'package:casacrew_home/src/presentation/tab_agenda/viewmodel/agenda_viewmodel.dart';
import 'package:casacrew_test_utils/casacrew_test_utils.dart';

class MockCalendarRepository extends Mock implements CalendarRepository {}

class MockConnectivityService extends Mock implements ConnectivityService {}

class AgendaViewModelTest extends ViewModelTest<AgendaViewModel> {
  late MockCalendarRepository calendarRepository;
  late MockConnectivityService connectivityService;

  @override
  void setUpEach() {
    calendarRepository = MockCalendarRepository();
    connectivityService = MockConnectivityService();
    when(() => connectivityService.hasConnection()).thenAnswer((_) async => true);
    when(() => calendarRepository.getUpcomingEvents()).thenAnswer(
      (_) async => const Success(CalendarAgenda.disconnected()),
    );
  }

  @override
  AgendaViewModel createViewModel() =>
      AgendaViewModel(calendarRepository, connectivityService);

  @override
  void tests() {
    test('InitAgenda sets disconnected when calendar is not linked', () async {
      await pump();

      expect(vm.state.data?.status, AgendaStatus.disconnected);
      expect(vm.state.data?.events, isEmpty);
    });

    test('InitAgenda loads events when connected', () async {
      when(() => calendarRepository.getUpcomingEvents()).thenAnswer(
        (_) async => Success(
          CalendarAgenda(
            status: CalendarConnectionStatus.connected,
            events: [
              CalendarEvent(
                id: 'ev-1',
                title: 'Visita Villa',
                start: DateTime(2026, 12, 5, 10, 0),
                end: DateTime(2026, 12, 5, 11, 0),
              ),
            ],
          ),
        ),
      );

      await pump();

      expect(vm.state.data?.status, AgendaStatus.loaded);
      expect(vm.state.data?.events, hasLength(1));
    });

    test('InitAgenda sets empty when connected with no events', () async {
      when(() => calendarRepository.getUpcomingEvents()).thenAnswer(
        (_) async => const Success(
          CalendarAgenda(status: CalendarConnectionStatus.connected),
        ),
      );

      await pump();

      expect(vm.state.data?.status, AgendaStatus.empty);
    });

    test('InitAgenda sets error when repository fails', () async {
      when(() => calendarRepository.getUpcomingEvents()).thenAnswer(
        (_) async => const Failure(GenericError('offline')),
      );

      await pump();

      expect(vm.state.data?.status, AgendaStatus.error);
    });

    test('AgendaConnectRequested connects and loads upcoming events', () async {
      await pump();
      when(() => calendarRepository.connect()).thenAnswer(
        (_) async => const Success(
          CalendarSummary(status: CalendarConnectionStatus.connected),
        ),
      );
      when(() => calendarRepository.getUpcomingEvents()).thenAnswer(
        (_) async => Success(
          CalendarAgenda(
            status: CalendarConnectionStatus.connected,
            events: [
              CalendarEvent(
                id: 'ev-2',
                title: 'Rogito',
                start: DateTime(2026, 12, 6, 9, 30),
                end: DateTime(2026, 12, 6, 10, 30),
              ),
            ],
          ),
        ),
      );

      vm.dispatch(const AgendaConnectRequested());
      await pump();

      verify(() => calendarRepository.connect()).called(1);
      expect(vm.state.data?.status, AgendaStatus.loaded);
      expect(vm.state.data?.events.single.id, 'ev-2');
    });

    test('AgendaDisconnectRequested resets state to disconnected', () async {
      when(() => calendarRepository.disconnect()).thenAnswer(
        (_) async => const Success(null),
      );
      await pump();

      vm.dispatch(const AgendaDisconnectRequested());
      await pump();

      verify(() => calendarRepository.disconnect()).called(1);
      expect(vm.state.data?.status, AgendaStatus.disconnected);
    });

    test('AgendaLoadMoreRequested appends next page and updates token', () async {
      when(() => calendarRepository.getUpcomingEvents()).thenAnswer(
        (_) async => Success(
          CalendarAgenda(
            status: CalendarConnectionStatus.connected,
            nextPageToken: 'page-2',
            events: [
              CalendarEvent(
                id: 'ev-1',
                title: 'Visita 1',
                start: DateTime(2026, 12, 5, 10, 0),
                end: DateTime(2026, 12, 5, 11, 0),
              ),
            ],
          ),
        ),
      );
      await pump();

      when(
        () => calendarRepository.getUpcomingEvents(pageToken: 'page-2'),
      ).thenAnswer(
        (_) async => Success(
          CalendarAgenda(
            status: CalendarConnectionStatus.connected,
            events: [
              CalendarEvent(
                id: 'ev-2',
                title: 'Visita 2',
                start: DateTime(2026, 12, 6, 12, 0),
                end: DateTime(2026, 12, 6, 13, 0),
              ),
            ],
          ),
        ),
      );

      vm.dispatch(const AgendaLoadMoreRequested());
      await pump();

      expect(vm.state.data?.events.map((e) => e.id).toList(), ['ev-1', 'ev-2']);
      expect(vm.state.data?.hasMore, isFalse);
      expect(vm.state.data?.isLoadingMore, isFalse);
    });

    test('AgendaLoadMoreRequested is a no-op when there is no nextPageToken', () async {
      when(() => calendarRepository.getUpcomingEvents()).thenAnswer(
        (_) async => Success(
          CalendarAgenda(
            status: CalendarConnectionStatus.connected,
            events: [
              CalendarEvent(
                id: 'ev-1',
                title: 'Visita 1',
                start: DateTime(2026, 12, 5, 10, 0),
                end: DateTime(2026, 12, 5, 11, 0),
              ),
            ],
          ),
        ),
      );
      await pump();

      vm.dispatch(const AgendaLoadMoreRequested());
      await pump();

      verify(() => calendarRepository.getUpcomingEvents()).called(1);
    });
  }
}

void main() => AgendaViewModelTest().run();
