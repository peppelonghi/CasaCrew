import 'package:casacrew_core/casacrew_core.dart';
import 'package:casacrew_design_system/casacrew_design_system.dart';
import 'package:casacrew_navigation/casacrew_navigation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart'
    show WidgetTester, expect, find, hasLength, testWidgets;
import 'package:go_router/go_router.dart';

import 'package:casacrew/routing/go_router/go_router_navigation_adapter.dart';

class _TestArgs extends NavigationArgs {
  const _TestArgs([this.url]);
  final String? url;

  @override
  NavigationArgs copyWithQuery(Map<String, String> query) =>
      _TestArgs(query['url'] ?? url);
}

class _TestConnectivity implements ConnectivityService {
  @override
  Future<bool> hasConnection() async => true;

  @override
  Stream<bool> watchConnection() => const Stream.empty();

  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}

class _TestVm extends BaseViewModel<UiState<String>, UiIntent> {
  _TestVm(super.initialState, super.connectivity);

  final List<String?> receivedUrls = [];

  @override
  void registerIntents() {}

  @override
  void onArguments(Object arguments) {
    if (arguments is _TestArgs) {
      receivedUrls.add(arguments.url);
    }
  }
}

class _TestGraph implements NavigationGraph {
  _TestGraph(this.onVmCreated);
  final void Function(_TestVm vm) onVmCreated;

  @override
  List<GraphNode> get nodes => [
        GraphNode(
          path: '/home',
          isStartDestination: true,
          builder: (_, _) => const Text('Home'),
        ),
        GraphNode(
          path: '/home/studio',
          builder: (_, routeContext) {
            final args = routeContext.queryParameters.isNotEmpty
                ? NavigationArgsRegistry.transform<_TestArgs>(
                    routeContext.arguments,
                    queryParameters: routeContext.queryParameters,
                    fallback: () => const _TestArgs(),
                  )
                : null;
            return ViewModelProvider<_TestVm>.withBuilder(
              create: () {
                final vm = _TestVm(
                  const UiState(isLoading: false, data: ''),
                  _TestConnectivity(),
                );
                onVmCreated(vm);
                return vm;
              },
              arguments: args,
              builder: (_, _) => const Text('Studio'),
            );
          },
        ),
      ];

  @override
  List<GraphNode> get rootNodes => const [];

  @override
  ShellGraphBuilder? get shellBuilder =>
      (_, _, shell) => Scaffold(body: shell);
}

void main() {
  testWidgets('GoRouter keeps ViewModel alive and delivers second query URL', (
    tester,
  ) async {
    final created = <_TestVm>[];
    final router = GoRouter(
      initialLocation: '/home',
      routes: const GoRouterNavigationAdapter().buildRoutes([
        _TestGraph(created.add),
      ]),
    );

    await tester.pumpWidget(MaterialApp.router(routerConfig: router));
    await tester.pumpAndSettle();

    router.go('/home/studio?url=https://a.com');
    await tester.pumpAndSettle();
    expect(created, hasLength(1));
    expect(created.single.receivedUrls, ['https://a.com']);

    router.go('/home/studio?url=https://b.com');
    await tester.pumpAndSettle();
    expect(created, hasLength(1));
    expect(created.single.receivedUrls, ['https://a.com', 'https://b.com']);
  });
}
