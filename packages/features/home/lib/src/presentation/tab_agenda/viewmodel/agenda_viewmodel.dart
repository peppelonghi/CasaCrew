import 'package:casacrew_core/casacrew_core.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:injectable/injectable.dart';

import '../event/agenda_event.dart';
import '../uimodel/agenda_state.dart';

/// Displays the list of upcoming Google Calendar events grouped by day.
@injectable
class AgendaViewModel extends BaseViewModel<UiState<AgendaData>, AgendaIntent> {
  AgendaViewModel(this._calendarRepository, ConnectivityService connectivityService)
    : super(
        const UiState<AgendaData>(isLoading: false, data: AgendaData()),
        connectivityService,
      ) {
    dispatch(const InitAgenda());
  }

  final CalendarRepository _calendarRepository;

  @override
  void registerIntents() {
    onIntent<InitAgenda>(_onLoad);
    onIntent<AgendaRefreshRequested>(_onLoad);
    onIntent<AgendaLoadMoreRequested>(_onLoadMore);
    onIntent<AgendaConnectRequested>(_onConnect);
    onIntent<AgendaDisconnectRequested>(_onDisconnect);
  }

  Future<void> _onLoad(
    AgendaIntent event,
    Emitter<UiState<AgendaData>> emit,
  ) => _loadAgenda(emit);

  Future<void> _loadAgenda(Emitter<UiState<AgendaData>> emit) async {
    emit(_withStatus(AgendaStatus.loading));
    final result = await _calendarRepository.getUpcomingEvents();
    emit(switch (result) {
      Success(:final data) => _mapAgenda(data),
      Failure() => _withStatus(AgendaStatus.error),
    });
  }

  Future<void> _onLoadMore(
    AgendaLoadMoreRequested event,
    Emitter<UiState<AgendaData>> emit,
  ) async {
    final current = state.data ?? const AgendaData();
    if (current.isLoadingMore || !current.hasMore) return;

    emit(state.copyWith(data: current.copyWith(isLoadingMore: true)));
    final result = await _calendarRepository.getUpcomingEvents(
      pageToken: current.nextPageToken,
    );
    switch (result) {
      case Failure():
        emit(state.copyWith(data: current.copyWith(isLoadingMore: false)));
      case Success(:final data):
        if (data.status == CalendarConnectionStatus.disconnected) {
          emit(
            const UiState<AgendaData>(
              isLoading: false,
              data: AgendaData(status: AgendaStatus.disconnected),
            ),
          );
          return;
        }
        final existingIds = {for (final item in current.events) item.id};
        final merged = [
          ...current.events,
          for (final item in data.events)
            if (item.id.isEmpty || existingIds.add(item.id)) item,
        ];
        emit(
          UiState<AgendaData>(
            isLoading: false,
            data: AgendaData(
              status: merged.isEmpty ? AgendaStatus.empty : AgendaStatus.loaded,
              events: merged,
              nextPageToken: data.nextPageToken,
              isLoadingMore: false,
            ),
          ),
        );
    }
  }

  Future<void> _onConnect(
    AgendaConnectRequested event,
    Emitter<UiState<AgendaData>> emit,
  ) async {
    emit(_withStatus(AgendaStatus.loading));
    final connectResult = await _calendarRepository.connect();
    switch (connectResult) {
      case Failure():
        emit(_withStatus(AgendaStatus.error));
      case Success(:final data)
          when data.status == CalendarConnectionStatus.disconnected:
        emit(_withStatus(AgendaStatus.disconnected));
      case Success():
        await _loadAgenda(emit);
    }
  }

  Future<void> _onDisconnect(
    AgendaDisconnectRequested event,
    Emitter<UiState<AgendaData>> emit,
  ) async {
    emit(_withStatus(AgendaStatus.loading));
    final result = await _calendarRepository.disconnect();
    emit(switch (result) {
      Success() => const UiState<AgendaData>(
        isLoading: false,
        data: AgendaData(status: AgendaStatus.disconnected),
      ),
      Failure() => _withStatus(AgendaStatus.error),
    });
  }

  UiState<AgendaData> _withStatus(AgendaStatus status) {
    final current = state.data ?? const AgendaData();
    return state.copyWith(data: current.copyWith(status: status));
  }

  UiState<AgendaData> _mapAgenda(CalendarAgenda agenda) {
    if (agenda.status == CalendarConnectionStatus.disconnected) {
      return const UiState<AgendaData>(
        isLoading: false,
        data: AgendaData(status: AgendaStatus.disconnected),
      );
    }
    if (agenda.events.isEmpty) {
      return const UiState<AgendaData>(
        isLoading: false,
        data: AgendaData(status: AgendaStatus.empty),
      );
    }
    return UiState<AgendaData>(
      isLoading: false,
      data: AgendaData(
        status: AgendaStatus.loaded,
        events: agenda.events,
        nextPageToken: agenda.nextPageToken,
      ),
    );
  }
}
