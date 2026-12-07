import 'package:flutter/widgets.dart';
import 'package:casacrew_core/casacrew_core.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_home/casacrew_home.dart';
import 'package:casacrew_home/src/presentation/home_shell/event/home_shell_event.dart';
import 'package:casacrew_home/src/presentation/home_shell/viewmodel/home_shell_viewmodel.dart';
import 'package:casacrew_navigation/casacrew_navigation.dart';
import 'package:casacrew_test_utils/casacrew_test_utils.dart';

class MockSessionRepository extends Mock implements SessionRepository {}

class MockProfileRepository extends Mock implements ProfileRepository {}

class MockHomeCoordinator extends Mock implements HomeCoordinator {}

class MockPlatinottoManager extends Mock implements PlatinottoManager {}

class HomeShellViewModelTest extends ViewModelTest<HomeShellViewModel> {
  late MockConnectivityService connectivity;
  late MockSessionRepository sessionRepository;
  late MockProfileRepository profileRepository;
  late MockHomeCoordinator coordinator;
  late MockPlatinottoManager platinottoManager;

  final signinDestination = GraphNode(
    path: '/signin',
    builder: (_, _) => const SizedBox.shrink(),
  );

  @override
  void setUpEach() {
    connectivity = MockConnectivityService();
    sessionRepository = MockSessionRepository();
    profileRepository = MockProfileRepository();
    coordinator = MockHomeCoordinator();
    platinottoManager = MockPlatinottoManager();
    when(() => platinottoManager.reset()).thenReturn(null);
    when(() => connectivity.hasConnection()).thenAnswer((_) async => true);
    when(
      () => profileRepository.watch(),
    ).thenAnswer((_) => const Stream.empty());
    when(
      () => sessionRepository.signOut(),
    ).thenAnswer((_) async => const Success(null));
    when(
      () => coordinator.getSigninDestination(),
    ).thenReturn(signinDestination);
    when(
      () => coordinator.getProfileDestination(),
    ).thenReturn(signinDestination);
    when(() => coordinator.getDebugDestination()).thenReturn(signinDestination);
    when(
      () => coordinator.getAmministrazioneDestination(),
    ).thenReturn(signinDestination);
  }

  @override
  HomeShellViewModel createViewModel() => HomeShellViewModel(
    connectivity,
    sessionRepository,
    profileRepository,
    coordinator,
    platinottoManager,
  );

  @override
  void tests() {
    test('InitHomeShell lascia lo stato senza errori e senza loader', () async {
      await pump();

      expect(vm.state.isLoading, isFalse);
      expect(vm.state.error, isNull);
    });

    test(
      'MoreMenuDestinationSelected admin naviga verso amministrazione',
      () async {
        await pump();
        final future = expectLater(vm.uiEvents, emits(isA<NavigationEffect>()));

        vm.dispatch(
          const MoreMenuDestinationSelected(HomeMoreDestination.admin),
        );
        await pump();

        await future;
        verify(() => coordinator.getAmministrazioneDestination()).called(1);
      },
    );

    test('PlatinottoRequested apre il sheet di Platinotto', () async {
      await pump();
      final future = expectLater(
        vm.uiEvents,
        emits(isA<ShowPlatinottoEffect>()),
      );

      vm.dispatch(const PlatinottoRequested());

      await future;
    });

    test('PlatinottoDraftOpened apre lo Studio sulla bozza', () async {
      await pump();
      const draft = Draft(
        id: 'd1',
        caption: '',
        format: DraftFormat.square,
        subject: PropertySubject(title: 'Trilocale'),
      );
      final future = expectLater(
        vm.uiEvents,
        emits(
          isA<NavigationEffect>()
              .having((e) => e.type, 'type', NavigationType.go)
              .having((e) => e.node?.path, 'path', '/home/studio'),
        ),
      );

      vm.dispatch(const PlatinottoDraftOpened(draft));

      await future;
    });

    test('InitHomeShell carica il profilo da ProfileRepository', () async {
      const profile = Profile(
        userId: 'user-1',
        fullName: 'giuseppe longhitano',
        organizationName: 'Platinum',
      );
      when(
        () => profileRepository.watch(),
      ).thenAnswer((_) => Stream.value(const Success(profile)));

      await pump();

      expect(vm.state.data?.profile, profile);
      expect(vm.state.data?.profileInitials, 'gl');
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
      verify(() => platinottoManager.reset()).called(1);
      final nav = events.whereType<NavigationEffect>().single;
      expect(nav.type, NavigationType.go);
      expect(nav.node, same(signinDestination));
      await sub.cancel();
    });

    test('MoreMenuDestinationSelected(debug) naviga verso debug', () async {
      await pump();

      final events = <UiEvent>[];
      final sub = vm.uiEvents.listen(events.add);

      vm.dispatch(const MoreMenuDestinationSelected(HomeMoreDestination.debug));
      await pump();

      verify(() => coordinator.getDebugDestination()).called(1);
      final nav = events.whereType<NavigationEffect>().single;
      expect(nav.type, NavigationType.push);
      expect(nav.node, same(signinDestination));
      await sub.cancel();
    });
  }
}

void main() => HomeShellViewModelTest().run();
