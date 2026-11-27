import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:injectable/injectable.dart';
import 'package:casacrew_navigation/casacrew_navigation.dart';

import '../app_router.dart';

/// Determines visibility from the active route stack, including shell branches.
@LazySingleton(as: RouteVisibility)
class GoRouterRouteVisibility implements RouteVisibility {
  final AppRouter _appRouter;

  GoRouterRouteVisibility(this._appRouter);

  @override
  Listenable get changes => _appRouter.router.routerDelegate;

  @override
  bool isVisible(BuildContext context) {
    final route = ModalRoute.of(context);
    if (route == null || !route.isCurrent) return false;

    final matches =
        _appRouter.router.routerDelegate.currentConfiguration.matches;
    if (matches.isEmpty) return false;

    // The last match on the root navigator covers the shell when it is a
    // separately pushed page. A branch page can be current on its own (hidden)
    // navigator, so its page key must also occur in the active match chain.
    final active = <RouteMatchBase>[];
    void collect(List<RouteMatchBase> list) {
      for (final match in list) {
        active.add(match);
        if (match is ShellRouteMatch) collect(match.matches);
        if (match is ImperativeRouteMatch) collect(match.matches.matches);
      }
    }

    collect(matches);

    GoRouterState state;
    try {
      state = GoRouterState.of(context);
    } catch (_) {
      return false;
    }
    final index = active.indexWhere((match) => match.pageKey == state.pageKey);
    if (index < 0) return false;

    // A shell remains visible while its own active branch is on top; a page
    // pushed onto the root navigator covers it instead.
    if (active[index] is ShellRouteMatch) {
      return matches.last is ShellRouteMatch;
    }
    return active.skip(index + 1).every((match) => match is ShellRouteMatch);
  }
}
