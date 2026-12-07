import 'package:casacrew_common/casacrew_common.dart';
import 'package:equatable/equatable.dart';

import 'chat_message.dart';
import 'platinotto_property.dart';
import 'platinotto_request.dart';
import 'platinotto_step.dart';

/// Lo stato della conversazione. Lo possiede [PlatinottoManager]; il
/// ViewModel lo osserva.
class PlatinottoState extends Equatable {
  const PlatinottoState({
    this.messages = const [],
    this.request = const PlatinottoRequest(),
    this.properties = const [],
    this.isBusy = false,
    this.error,
  });

  final List<ChatMessage> messages;
  final PlatinottoRequest request;

  /// Gli immobili delle bozze, caricati da [PlatinottoManager.load].
  final List<PlatinottoProperty> properties;

  /// Interpretazione sul server o generazione in corso.
  final bool isBusy;

  /// L'ultimo errore. Si azzera alla prossima azione.
  final CasacrewError<dynamic>? error;

  /// L'ultima cosa detta o chiesta da Platinotto.
  PlatinottoStep? get step => switch (messages.lastOrNull) {
        PlatinottoMessage(:final step) => step,
        _ => null,
      };

  PlatinottoState copyWith({
    List<ChatMessage>? messages,
    PlatinottoRequest? request,
    List<PlatinottoProperty>? properties,
    bool? isBusy,
    CasacrewError<dynamic>? Function()? error,
  }) =>
      PlatinottoState(
        messages: messages ?? this.messages,
        request: request ?? this.request,
        properties: properties ?? this.properties,
        isBusy: isBusy ?? this.isBusy,
        error: error != null ? error() : this.error,
      );

  @override
  List<Object?> get props => [messages, request, properties, isBusy, error];
}
