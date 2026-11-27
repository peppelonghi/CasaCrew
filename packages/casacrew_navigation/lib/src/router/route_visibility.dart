import 'package:flutter/widgets.dart';

/// App-owned route visibility source for screen lifecycle management.
///
/// Screens subscribe to [changes] and reevaluate [isVisible] for their own
/// context. The router adapter owns route matching and nested shell semantics.
abstract interface class RouteVisibility {
  Listenable get changes;

  bool isVisible(BuildContext context);
}
