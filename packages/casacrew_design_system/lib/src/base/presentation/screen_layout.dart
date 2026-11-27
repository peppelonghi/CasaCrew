import 'package:flutter/widgets.dart';

enum ScreenWidthClass { compact, medium, expanded }

/// Variante completa usata da [BaseScreen] per scegliere il layout.
enum ScreenLayoutType {
  compactPortrait,
  compactLandscape,
  mediumPortrait,
  mediumLandscape,
  expandedPortrait,
  expandedLandscape,
}

/// Descrive lo spazio effettivamente assegnato al contenuto di uno screen.
/// Non identifica il dispositivo: cambia classe quando la finestra viene
/// ridimensionata o il dispositivo ruotato.
@immutable
class ScreenLayout {
  static const double compactMaxWidth = 600;
  static const double mediumMaxWidth = 1024;

  final Size size;
  final ScreenWidthClass widthClass;
  final Orientation orientation;
  final ScreenLayoutType type;

  const ScreenLayout._({
    required this.size,
    required this.widthClass,
    required this.orientation,
    required this.type,
  });

  factory ScreenLayout.fromSize(Size size) {
    final orientation = size.width > size.height
        ? Orientation.landscape
        : Orientation.portrait;
    final widthClass = switch (size.width) {
      <= compactMaxWidth => ScreenWidthClass.compact,
      <= mediumMaxWidth => ScreenWidthClass.medium,
      _ => ScreenWidthClass.expanded,
    };
    final type = switch ((widthClass, orientation)) {
      (ScreenWidthClass.compact, Orientation.portrait) =>
        ScreenLayoutType.compactPortrait,
      (ScreenWidthClass.compact, Orientation.landscape) =>
        ScreenLayoutType.compactLandscape,
      (ScreenWidthClass.medium, Orientation.portrait) =>
        ScreenLayoutType.mediumPortrait,
      (ScreenWidthClass.medium, Orientation.landscape) =>
        ScreenLayoutType.mediumLandscape,
      (ScreenWidthClass.expanded, Orientation.portrait) =>
        ScreenLayoutType.expandedPortrait,
      (ScreenWidthClass.expanded, Orientation.landscape) =>
        ScreenLayoutType.expandedLandscape,
    };
    return ScreenLayout._(
      size: size,
      widthClass: widthClass,
      orientation: orientation,
      type: type,
    );
  }

  bool get isCompact => widthClass == ScreenWidthClass.compact;
  bool get isMedium => widthClass == ScreenWidthClass.medium;
  bool get isExpanded => widthClass == ScreenWidthClass.expanded;

  static ScreenLayout of(BuildContext context) {
    final scope = context
        .dependOnInheritedWidgetOfExactType<ScreenLayoutScope>();
    assert(scope != null, 'ScreenLayout.of richiede ScreenLayoutScope');
    return scope!.layout;
  }
}

class ScreenLayoutScope extends InheritedWidget {
  final ScreenLayout layout;

  const ScreenLayoutScope({
    super.key,
    required this.layout,
    required super.child,
  });

  @override
  bool updateShouldNotify(ScreenLayoutScope oldWidget) =>
      layout.size != oldWidget.layout.size ||
      layout.type != oldWidget.layout.type;
}

typedef ResponsiveScreenBuilder<S, VM> =
    Widget Function(
      BuildContext context,
      S state,
      VM viewModel,
      ScreenLayout layout,
    );
