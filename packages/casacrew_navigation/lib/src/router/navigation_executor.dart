import 'package:flutter/widgets.dart';
import 'navigation_effect.dart';

/// The app implements this boundary with its chosen router and URL launcher.
abstract interface class NavigationExecutor {
  Future<void> execute(BuildContext context, NavigationEffect event);
}
