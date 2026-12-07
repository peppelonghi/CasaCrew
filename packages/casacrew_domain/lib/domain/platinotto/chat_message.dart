import 'package:equatable/equatable.dart';

import 'platinotto_step.dart';

/// Un messaggio della conversazione con Platinotto.
sealed class ChatMessage extends Equatable {
  const ChatMessage();
}

/// Scritto (o dettato) dall'utente.
final class UserMessage extends ChatMessage {
  const UserMessage(this.text);

  final String text;

  @override
  List<Object?> get props => [text];
}

/// Di Platinotto: cosa dice o chiede ([PlatinottoStep]).
final class PlatinottoMessage extends ChatMessage {
  const PlatinottoMessage(this.step);

  final PlatinottoStep step;

  @override
  List<Object?> get props => [step];
}
