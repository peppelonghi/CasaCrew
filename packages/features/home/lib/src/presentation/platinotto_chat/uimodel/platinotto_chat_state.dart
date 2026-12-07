import 'package:casacrew_domain/casacrew_domain.dart';

/// Stato della schermata: la conversazione posseduta dal [PlatinottoManager]
/// (osservata, mai copiata o modificata qui). I campi solo di UI (microfono,
/// lettura) si aggiungono qui quando arriva la voce.
class PlatinottoChatData {
  const PlatinottoChatData({this.conversation = const PlatinottoState()});

  final PlatinottoState conversation;

  PlatinottoChatData copyWith({PlatinottoState? conversation}) =>
      PlatinottoChatData(conversation: conversation ?? this.conversation);
}
