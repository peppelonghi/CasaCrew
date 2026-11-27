import '../atomic/image_ui_renderer.dart';
import 'package:flutter/material.dart';
import 'package:casacrew_core/casacrew_core.dart';

/// The leading widget shown at the start of a [CasacrewAppBar].
sealed class CasacrewAppBarLeadingType {
  const CasacrewAppBarLeadingType();
}

/// No leading widget.
final class CasacrewAppBarNoLeading extends CasacrewAppBarLeadingType {
  const CasacrewAppBarNoLeading();
}

/// A back arrow leading button.
final class CasacrewAppBarBack extends CasacrewAppBarLeadingType {
  final VoidCallback? onPressed;
  const CasacrewAppBarBack({this.onPressed});
}

/// A close (x) leading button.
final class CasacrewAppBarClose extends CasacrewAppBarLeadingType {
  final VoidCallback? onPressed;
  const CasacrewAppBarClose({this.onPressed});
}

/// A single entry of the [CasacrewAppBar] actions/menu.
///
/// Composes a core [ActionModel] (semantic label + callback) with the
/// presentation-only [icon] and [isDestructive] concerns owned by the
/// design system.
class CasacrewAppBarMenuItem {
  final ActionModel action;
  final ImageUiModel? icon;
  final bool isDestructive;

  const CasacrewAppBarMenuItem({
    required this.action,
    this.icon,
    this.isDestructive = false,
  });
}

class CasacrewAppBar extends StatelessWidget implements PreferredSizeWidget {
  final TextUiModel title;
  final CasacrewAppBarLeadingType leadingType;
  final List<Widget>? actions;

  /// Up to 2 items are rendered as direct icon buttons; 3 or more collapse
  /// into a three-dot overflow menu.
  final List<CasacrewAppBarMenuItem>? menuItems;

  final Color? backgroundColor;
  final double? elevation;

  const CasacrewAppBar({
    super.key,
    required this.title,
    this.leadingType = const CasacrewAppBarBack(),
    this.actions,
    this.menuItems,
    this.backgroundColor,
    this.elevation,
  });

  @override
  Widget build(BuildContext context) {
    final leadingWidget = switch (leadingType) {
      CasacrewAppBarNoLeading() => null,
      CasacrewAppBarBack(:final onPressed) => IconButton(
        icon: const Icon(Icons.arrow_back_rounded),
        onPressed: onPressed,
      ),
      CasacrewAppBarClose(:final onPressed) => IconButton(
        icon: const Icon(Icons.close_rounded),
        onPressed: onPressed,
      ),
    };

    final items = menuItems ?? const <CasacrewAppBarMenuItem>[];
    final useOverflow = items.length > 2;

    final resolvedActions = <Widget>[
      ...?actions,
      if (items.isNotEmpty && !useOverflow)
        ...items.map((item) => _buildActionButton(context, item)),
      if (useOverflow) _buildOverflowMenu(context, items),
    ];

    return AppBar(
      title: title == TextUiModel.empty ? null : Text(title.asText(context)),
      leading: leadingWidget,
      actions: resolvedActions.isEmpty ? null : resolvedActions,
      backgroundColor: backgroundColor,
      elevation: elevation,
    );
  }

  Widget _buildActionButton(
    BuildContext context,
    CasacrewAppBarMenuItem item,
  ) {
    final colorScheme = Theme.of(context).colorScheme;
    final color = item.isDestructive
        ? colorScheme.error
        : colorScheme.onSurfaceVariant;

    return IconButton(
      tooltip: item.action.text.asText(context),
      onPressed: item.action.callback,
      icon:
          item.icon?.buildWidget(context, width: 24, color: color) ??
          Icon(Icons.more_horiz_rounded, color: color),
    );
  }

  Widget _buildOverflowMenu(
    BuildContext context,
    List<CasacrewAppBarMenuItem> items,
  ) {
    final colorScheme = Theme.of(context).colorScheme;

    return PopupMenuButton<int>(
      icon: const Icon(Icons.more_vert_rounded),
      onSelected: (index) => items[index].action.callback(),
      itemBuilder: (context) => [
        for (var i = 0; i < items.length; i++)
          PopupMenuItem<int>(
            value: i,
            child: Row(
              children: [
                if (items[i].icon != null) ...[
                  items[i].icon!.buildWidget(
                    context,
                    width: 20,
                    color: items[i].isDestructive
                        ? colorScheme.error
                        : colorScheme.onSurfaceVariant,
                  ),
                  const SizedBox(width: 12),
                ],
                Text(
                  items[i].action.text.asText(context),
                  style: items[i].isDestructive
                      ? TextStyle(color: colorScheme.error)
                      : null,
                ),
              ],
            ),
          ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
