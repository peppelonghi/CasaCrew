import 'package:flutter/material.dart';
import 'action_ui_model.dart';
import '../uimodel/text/text_ui_model.dart';

/// Meaning of the message; the design system chooses how to display it.
enum SnackBarStyle { success, warning, error, def }

abstract class MessageUiModel {}

class ShowSnackBar extends MessageUiModel {
  final TextUiModel message;
  final ActionModel? action;
  final Duration? duration;
  final SnackBarStyle style;

  ShowSnackBar({
    required this.message,
    this.action,
    this.duration,
    this.style = SnackBarStyle.def,
  });
}

class ShowToast extends MessageUiModel {
  final TextUiModel message;
  ShowToast(this.message);
}

class ShowAlert extends MessageUiModel {
  final TextUiModel title;
  final TextUiModel? description;
  final ActionModel? ok;
  final ActionModel? deny;
  final bool isDismissible;

  ShowAlert({
    required this.title,
    this.description,
    this.ok,
    this.deny,
    this.isDismissible = true,
  });
}

class ShowCustomDialog extends MessageUiModel {
  final Widget Function(BuildContext) builder;
  final bool isDismissible;

  ShowCustomDialog({required this.builder, this.isDismissible = true});
}

class ShowCustomBottomSheet extends MessageUiModel {
  final Widget Function(BuildContext) builder;
  final bool isDismissible;

  ShowCustomBottomSheet({required this.builder, this.isDismissible = true});
}
