import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:injectable/injectable.dart';
import 'package:casacrew_navigation/casacrew_navigation.dart';
import 'package:url_launcher/url_launcher.dart';

/// Executes feature navigation effects at the application framework boundary.
@LazySingleton(as: NavigationExecutor)
class GoRouterNavigationExecutor implements NavigationExecutor {
  const GoRouterNavigationExecutor();

  @override
  Future<void> execute(BuildContext context, NavigationEffect event) async {
    final location =
        event.path ??
        (event.node != null
            ? event.extra?.resolvePath(event.node!.path)
            : null) ??
        event.node?.path;
    switch (event.type) {
      case NavigationType.push:
        if (location == null) return;
        final result = await context.push<NavigationResult?>(
          location,
          extra: event.extra,
        );
        event.onResult?.call(result);
      case NavigationType.go:
        if (location == null) return;
        Router.neglect(context, () => context.go(location, extra: event.extra));
      case NavigationType.pushReplacement:
        if (location == null) return;
        context.pushReplacement(location, extra: event.extra);
      case NavigationType.pop:
        if (context.canPop()) context.pop(event.result);
      case NavigationType.external:
        if (location == null) return;
        final uri = Uri.tryParse(location);
        if (uri != null &&
            !await launchUrl(uri, mode: LaunchMode.externalApplication)) {
          debugPrint('GoRouterNavigationExecutor: Could not launch $uri');
        }
    }
  }
}
