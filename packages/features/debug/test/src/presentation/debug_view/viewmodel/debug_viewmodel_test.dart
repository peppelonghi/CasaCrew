import 'package:flutter/widgets.dart';
import 'package:casacrew_debug/casacrew_debug.dart';
import 'package:casacrew_debug/src/presentation/debug_view/event/debug_event.dart';
import 'package:casacrew_debug/src/presentation/debug_view/viewmodel/debug_viewmodel.dart';
import 'package:casacrew_navigation/casacrew_navigation.dart';
import 'package:casacrew_test_utils/casacrew_test_utils.dart';

// Un test per ogni intent. Mock (mocktail) per repository/data source, modelli
// di dominio veri; verify(...).called(n) solo se la chiamata è il comportamento
// da provare.
class MockDebugCoordinator extends Mock implements DebugCoordinator {}

class DebugViewModelTest extends ViewModelTest<DebugViewModel> {
  late MockConnectivityService connectivity;
  late MockDebugCoordinator coordinator;

  final nanoProbe = GraphNode(
    path: '/assistant/nano',
    builder: (_, _) => const SizedBox.shrink(),
  );

  @override
  void setUpEach() {
    connectivity = MockConnectivityService();
    coordinator = MockDebugCoordinator();
    when(() => coordinator.getNanoProbeDestination()).thenReturn(nanoProbe);
    when(() => connectivity.hasConnection()).thenAnswer((_) async => true);
  }

  @override
  DebugViewModel createViewModel() => DebugViewModel(connectivity, coordinator);

  @override
  void tests() {
    test('InitDebug lascia lo stato senza errori e senza loader', () async {
      await pump();

      expect(vm.state.isLoading, isFalse);
      expect(vm.state.error, isNull);
    });

    test('DebugNanoProbeRequested apre la prova Nano del modulo assistant', () async {
      expectLater(
        vm.uiEvents,
        emits(
          isA<NavigationEffect>().having((e) => e.node, 'node', same(nanoProbe)),
        ),
      );

      vm.dispatch(const DebugNanoProbeRequested());
    });
  }
}

void main() => DebugViewModelTest().run();
