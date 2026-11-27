import '../base/ui_event.dart';
import 'message_ui_model.dart';

class MessageEvent implements UiEffect {
  final MessageUiModel message;
  MessageEvent(this.message);
}
