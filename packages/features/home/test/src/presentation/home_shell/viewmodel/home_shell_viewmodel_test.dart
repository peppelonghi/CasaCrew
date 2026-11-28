import 'package:flutter/widgets.dart';
import 'package:casacrew_core/casacrew_core.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_home/casacrew_home.dart';
import 'package:casacrew_home/src/presentation/home_shell/event/home_shell_event.dart';
import 'package:casacrew_home/src/presentation/home_shell/viewmodel/home_shell_viewmodel.dart';
import 'package:casacrew_navigation/casacrew_navigation.dart';
import 'package:casacrew_test_utils/casacrew_test_utils.dart';

class MockSessionRepository extends Mock implements SessionRepository {}

class MockHomeCoordinator extends Mock implements HomeCoordinator {}

class HomeShellViewModelTest extends ViewModelTest<HomeShellViewModel> {
  late MockConnectivityService connectivity;
  late MockSessionRepository sessionRepository;
  late MockHomeCoordinator coordinator;

  final signinDestination = GraphNode(
    path: '/signin',
    builder: (_, _) => const SizedBox.shrink(),
  );

  @override
  void setUpEach() {
    connectivity = MockConnectivityService();
    sessionRepository = MockSessionRepository();
    coordinator = MockHomeCoordinator();
    when(() => connectivity.hasConnection()).thenAnswer((_) async => true);
    when(() => sessionRepository.signOut()).thenAnswer(
      (_) async => const Success(null),
    );
    when(() => coordinator.getSigninDestination()).thenReturn(signinDestination);
  }

  @override
  HomeShellViewModel createViewModel() =>
      HomeShellViewModel(connectivity, sessionRepository, coordinator);

  @override
  void tests() {
    test('InitHomeShell lascia lo stato senza errori e senza loader', () async {
      await pump();

      expect(vm.state.isLoading, isFalse);
      expect(vm.state.error, isNull);
    });

    test('OpenMoreMenuRequested emette ShowMoreMenuEffect', () async {
      await pump();

      final events = <UiEvent>[];
      final sub = vm.uiEvents.listen(events.add);

      vm.dispatch(const OpenMoreMenuRequested());
      await pump();

      expect(events.whereType<ShowMoreMenuEffect>(), hasLength(1));
      await sub.cancel();
    });

    test('LogoutRequested fa signOut e naviga verso signin', () async {
      await pump();

      final events = <UiEvent>[];
      final sub = vm.uiEvents.listen(events.add);

      vm.dispatch(const LogoutRequested());
      await pump();

      verify(() => sessionRepository.signOut()).called(1);
      final nav = events.whereType<NavigationEffect>().single;
      expect(nav.type, NavigationType.go);
      expect(nav.node, same(signinDestination));
      await sub.cancel();
    });
  }
}

void main() => HomeShellViewModelTest().run();
