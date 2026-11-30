import 'dart:async';
import 'dart:collection';

import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../fp/result.dart';
import 'package:casacrew_navigation/casacrew_navigation.dart';
import '../network/connectivity_service.dart';
import '../effect/action_ui_model.dart';
import '../effect/failure_effect.dart';
import '../effect/message_event.dart';
import '../effect/message_ui_model.dart';
import '../uimodel/text/text_ui_model.dart';
import '../state/ui_state.dart';
import '../utils/casacrew_print.dart';
import '../base/failure.dart';
import 'screen_view_model.dart';
import '../base/ui_event.dart';

typedef ViewModelEmitter<State> = Emitter<State>;

/// ViewModel MVI su [Bloc]: la View invia intenti con [dispatch], gli handler
/// registrati con [onIntent] aggiornano lo stato tramite l'[Emitter] e gli
/// effetti one-shot escono da [uiEvents] con [emitEvent].
abstract class BaseViewModel<
  State extends UiState<Object?>,
  Event extends UiIntent
>
    extends Bloc<Event, State>
    implements ScreenViewModel<State, Event> {
  final ConnectivityService? _connectivityService;
  Object? _lastDeliveredArguments;
  final Map<Event, ListQueue<_DispatchTicket>> _dispatchTickets =
      HashMap<Event, ListQueue<_DispatchTicket>>.identity();

  BaseViewModel(super.initialState, [this._connectivityService]) {
    logDiagnostic('created; initialState=${describeState(state)}');
    registerIntents();
  }

  /// Registra gli handler degli intenti con [onIntent]. Chiamato dal
  /// costruttore di [BaseViewModel]: qui si possono usare i campi `final`
  /// inizializzati dal costruttore della sottoclasse (initializing formals o
  /// initializer list), ma non quelli assegnati nel suo corpo.
  @protected
  void registerIntents();

  /// Consegna gli argomenti di navigazione forniti da `ViewModelProvider`,
  /// evitando di reinoltrare lo stesso oggetto identico su rebuild ripetuti.
  void deliverArguments(Object? arguments) {
    if (arguments == null || identical(_lastDeliveredArguments, arguments)) {
      return;
    }
    _lastDeliveredArguments = arguments;
    onArguments(arguments);
  }

  /// Hook opzionale per i ViewModel che ricevono argomenti dalla route.
  @protected
  void onArguments(Object arguments) {}

  /// Ingresso pubblico degli intenti della UI.
  void dispatch(Event event) {
    _enqueueDispatch(event, const _DispatchTicket());
    add(event);
  }

  /// Inoltra callback asincrone soltanto finché il ViewModel è attivo.
  @protected
  void dispatchIfOpen(Event event) {
    if (!isClosed) dispatch(event);
  }

  /// Come [dispatch], ma la Future si completa a handler concluso (utile per
  /// il pull-to-refresh).
  Future<void> dispatchAndWait(Event event) {
    final completer = Completer<void>();
    _enqueueDispatch(event, _DispatchTicket(completer));
    add(event);
    return completer.future;
  }

  void _enqueueDispatch(Event event, _DispatchTicket ticket) {
    (_dispatchTickets[event] ??= ListQueue<_DispatchTicket>()).add(ticket);
  }

  _DispatchTicket? _takeDispatchTicket(Event event) {
    final tickets = _dispatchTickets[event];
    if (tickets == null || tickets.isEmpty) return null;
    final ticket = tickets.removeFirst();
    if (tickets.isEmpty) _dispatchTickets.remove(event);
    return ticket;
  }

  /// Registra un handler Bloc e completa la Future di [dispatchAndWait].
  @protected
  void onIntent<Intent extends Event>(
    FutureOr<void> Function(Intent event, Emitter<State> emit) handler, {
    EventTransformer<Intent>? transformer,
  }) {
    on<Intent>((event, emit) async {
      final ticket = _takeDispatchTicket(event);
      try {
        await handler(event, emit);
        ticket?.complete();
      } catch (error, stackTrace) {
        ticket?.completeError(error, stackTrace);
        rethrow;
      }
    }, transformer: transformer);
  }

  /// Scrive una traccia solo se la diagnostica del ViewModel è attiva.
  @protected
  void logDiagnostic(String message, {Object? error, StackTrace? stackTrace}) {
    final buffer = StringBuffer('[$runtimeType] $message');
    if (error != null) buffer.write(' | error=$error');
    if (stackTrace != null) buffer.write('\n$stackTrace');
    casacrewPrint(buffer.toString());
  }

  @protected
  String describeState(UiState<Object?> value) {
    final error = value.error;
    final errorDescription = error == null
        ? 'none'
        : '${error.runtimeType}(code=${error.code}, message=${error.message})';
    return '${value.runtimeType}('
        'loading=${value.isLoading}, '
        'data=${value.data?.runtimeType ?? 'null'}, '
        'error=$errorDescription)';
  }

  @override
  void onEvent(Event event) {
    super.onEvent(event);
    logDiagnostic('intent ${event.runtimeType}: $event');
  }

  @override
  void onChange(Change<State> change) {
    logDiagnostic(
      'state ${describeState(change.currentState)} '
      '-> ${describeState(change.nextState)}',
    );
    super.onChange(change);
  }

  @override
  void onError(Object error, StackTrace stackTrace) {
    logDiagnostic('uncaught Bloc error', error: error, stackTrace: stackTrace);
    super.onError(error, stackTrace);
  }

  /// `toLoading`/`toError`/`copyWith` hanno tipo statico `UiState<T>`: ogni
  /// stato concreto deve farne override covariante, altrimenti si fallisce
  /// subito con un errore chiaro.
  @protected
  State asState(UiState<Object?> next) {
    if (next is State) return next;
    throw StateError(
      '$State deve fare override di copyWith(...) restituendo $State: '
      'altrimenti toLoading/toError/copyWith producono un ${next.runtimeType}.',
    );
  }

  /// Attiva o disattiva il loader mantenendo i dati e l’errore correnti.
  @protected
  void setLoadingState(Emitter<State> emit, {bool isLoading = true}) {
    if (!emit.isDone) emit(asState(state.copyWith(isLoading: isLoading)));
  }

  /// Salva i dati, disattiva il loader e azzera l’errore.
  @protected
  void setSuccessState(Emitter<State> emit, Object? data) {
    if (!emit.isDone) emit(asState(state.toSuccess(data)));
  }

  /// Registra l’errore nello stato senza emettere un effetto di presentazione.
  @protected
  void setErrorState(Emitter<State> emit, CasacrewError<dynamic> error) {
    if (!emit.isDone) emit(asState(state.toError(error)));
  }

  /// Eventi di ciclo di vita (resume/pause); i ViewModel possono fare override.
  @override
  void onCommonEvent(UiEvent event) {}

  /// Verifica la connettività senza toccare lo stato.
  @protected
  Future<bool> hasNetworkConnection() async {
    final service = _connectivityService;
    return service == null || await service.hasConnection();
  }

  // ---------------------------------------------------------------- effects

  final List<UiEffect> _bufferedEvents = [];

  late final StreamController<UiEffect> _uiEventController =
      StreamController<UiEffect>.broadcast(onListen: _flushBufferedEvents);

  @override
  Stream<UiEffect> get uiEvents => _uiEventController.stream;

  void _flushBufferedEvents() {
    for (final event in _bufferedEvents) {
      _uiEventController.add(event);
    }
    _bufferedEvents.clear();
  }

  /// Invia un effetto al canale one-shot della schermata.
  @protected
  void emitEvent(UiEffect event) {
    logDiagnostic('emitEvent ${event.runtimeType}: $event');
    if (_uiEventController.hasListener) {
      _uiEventController.add(event);
    } else {
      _bufferedEvents.add(event);
    }
  }

  @protected
  void emitEvents(List<UiEffect> events) => events.forEach(emitEvent);

  /// Scorciatoia per `emitEvent(request)` quando l'effetto è una navigazione.
  @protected
  void emitNavigation(NavigationEffect request) => emitEvent(request);

  /// Invia un effetto di dialog; la View gestisce la presentazione.
  @protected
  void emitDialog({
    required TextUiModel title,
    TextUiModel? description,
    VoidCallback? onOk,
    VoidCallback? onRetry,
  }) {
    emitEvent(
      MessageEvent(
        ShowAlert(
          title: title,
          description: description ?? TextUiModel.empty,
          ok: onRetry != null
              ? ActionModel(
                  text: ResourceTextUiModel<dynamic>((l10n) => l10n.retry),
                  callback: onRetry,
                )
              : null,
          deny: ActionModel(
            text: ResourceTextUiModel<dynamic>(
              (l10n) => onRetry != null ? l10n.cancel : l10n.ok,
            ),
            callback: onOk ?? () {},
          ),
        ),
      ),
    );
  }

  // --------------------------------------------------------------- failures

  /// Aggiorna lo stato di errore ed emette il FailureEffect per la View.
  @protected
  void handleFailure(
    CasacrewError<dynamic> error, {
    required Emitter<State> emit,
    VoidCallback? onErrorDialogDismissed,
    VoidCallback? onRetry,
  }) {
    logDiagnostic(
      'handleFailure ${error.runtimeType} '
      '(code=${error.code}, message=${error.message})',
    );
    setErrorState(emit, error);
    emitEvent(
      FailureEffect(
        error: error,
        onDismissed: onErrorDialogDismissed,
        onRetry: onRetry,
      ),
    );
  }

  // ---------------------------------------------------------------- helpers

  /// Esegue [action] gestendo connettività, loader e fold del [Result].
  /// Va chiamato dentro un handler [onIntent] passando il suo [emit]. In caso
  /// di retry da dialog non richiama se stesso: invoca [onRetry], che di norma
  /// fa [dispatchIfOpen] dello stesso intento.
  @protected
  Future<void> networkAction<T>(
    Emitter<State> emit, {
    required Future<Result<T>> Function() action,
    required FutureOr<void> Function(T data) onSuccess,
    FutureOr<void> Function(CasacrewError<dynamic> error)? onFailure,
    VoidCallback? onRetry,
    VoidCallback? onRetryCancel,
    bool autoResetLoading = true,
    bool showLoader = true,
  }) async {
    if (!await hasNetworkConnection()) {
      if (emit.isDone) return;
      handleFailure(
        const NoInternetConnectionError(),
        emit: emit,
        onRetry: onRetry,
        onErrorDialogDismissed: onRetryCancel,
      );
      return;
    }

    if (showLoader) setLoadingState(emit);

    final result = await action();
    casacrewPrint('[BaseViewModel] Network action result: $result');
    if (emit.isDone) return;

    await result.fold((data) async => onSuccess(data), (error) async {
      if (onFailure != null) {
        await onFailure(error);
      } else {
        handleFailure(error, emit: emit);
      }
    });

    if (autoResetLoading && showLoader && !emit.isDone && state.isLoading) {
      setLoadingState(emit, isLoading: false);
    }
  }

  /// Ascolta uno stream di [Result] per tutta la durata dell'handler [onIntent]
  /// (usa `emit.onEach`: la sottoscrizione si chiude con l'handler/il Bloc).
  @protected
  Future<void> streamAction<T>(
    Emitter<State> emit, {
    required Stream<Result<T>> Function() stream,
    required FutureOr<void> Function(T data) onSuccess,
    FutureOr<void> Function(CasacrewError<dynamic> error)? onFailure,
  }) {
    void fail(CasacrewError<dynamic> error) {
      if (onFailure != null) {
        onFailure(error);
      } else {
        handleFailure(error, emit: emit);
      }
    }

    return emit.onEach<Result<T>>(
      stream(),
      onData: (result) => result.fold(onSuccess, fail),
      onError: (Object e, StackTrace _) =>
          fail(e is CasacrewError ? e : GenericError(e.toString())),
    );
  }

  @override
  Future<void> close() {
    _uiEventController.close();
    return super.close();
  }
}

final class _DispatchTicket {
  final Completer<void>? _completer;

  const _DispatchTicket([this._completer]);

  void complete() => _completer?.complete();

  void completeError(Object error, StackTrace stackTrace) =>
      _completer?.completeError(error, stackTrace);
}
