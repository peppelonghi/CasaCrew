import 'package:casacrew_core/casacrew_core.dart';

export 'package:casacrew_core/casacrew_core.dart'
    show
        MessageUiModel,
        ShowSnackBar,
        ShowToast,
        ShowAlert,
        ShowCustomDialog,
        ShowCustomBottomSheet,
        SnackBarStyle;

class BottomMsgModel extends MessageUiModel {
  final TextUiModel title;
  final TextUiModel? description;
  final List<ActionModel> actions;
  final ActionModel? headerAction;
  final SheetOrientation orientation;
  final ImageUiModel? image;
  final ImageUiModel? secondaryImage;
  final bool isDismissible;

  BottomMsgModel({
    required this.title,
    this.description,
    required this.actions,
    this.headerAction,
    this.orientation = SheetOrientation.vertical,
    this.image,
    this.secondaryImage,
    this.isDismissible = true,
  });
}

enum SheetOrientation { vertical, horizontal, grid }
