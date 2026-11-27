import 'package:flutter/foundation.dart';
import '../uimodel/text/text_ui_model.dart';

class ActionModel {
  final TextUiModel text;
  final VoidCallback callback;
  final bool isPrimary;

  ActionModel({
    required this.text,
    required this.callback,
    this.isPrimary = false,
  });
}
