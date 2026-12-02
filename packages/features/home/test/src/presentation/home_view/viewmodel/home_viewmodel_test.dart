import 'dart:async';

import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_home/src/presentation/home_view/event/home_event.dart';
import 'package:casacrew_home/src/presentation/home_view/uimodel/home_state.dart';
import 'package:casacrew_home/src/presentation/home_view/viewmodel/home_viewmodel.dart';
import 'package:casacrew_home/src/routing/home_routing_module.dart';
import 'package:casacrew_navigation/casacrew_navigation.dart';
import 'package:casacrew_test_utils/casacrew_test_utils.dart';

class MockDraftRepository extends Mock implements DraftRepository {}

Draft _draft(String id) =>
    Draft(
      id: id,
      caption: 'Bozza $id',
      format: DraftFormat.vertical,
      subject: const PropertySubject(),
    );

// Un test per ogni intent. Mock (mocktail) per repository/data source, modelli
// di dominio veri; verify(...).called(n) solo se la chiamata è il comportamento
// da provare.
class HomeViewModelTest extends ViewModelTest<HomeViewModel> {
  late MockConnectivityService connectivity;
  late MockDraftRepository draftRepository;
  late StreamController<Result<List<Draft>>> draftsController;

  @override
  void setUpEach() {
    connectivity = MockConnectivityService();
    draftRepository = MockDraftRepository();
    draftsController = StreamController<Result<List<Draft>>>.broadcast();
    when(() => connectivity.hasConnection()).thenAnswer((_) async => true);
    when(() => draftRepository.watchAll())
        .thenAnswer((_) => draftsController.stream);
    when(() => draftRepository.refresh())
        .thenAnswer((_) async => const Success(null));
  }

  @override
  HomeViewModel createViewModel() => HomeViewModel(connectivity, draftRepository);

  List<Object?> _listen() {
    final emitted = <Object?>[];
    final sub = vm.uiEvents.listen(emitted.add);
    addTearDown(sub.cancel);
    return emitted;
  }

  @override
  void tests() {
    test('InitHome parte in caricamento, senza errori e senza loader', () async {
      await pump();

      expect(vm.state.isLoading, isFalse);
      expect(vm.state.error, isNull);
      expect(vm.state.data?.status, RecentStatus.loading);
    });

    test('InitHome senza bozze imposta RecentStatus.empty', () async {
      await pump();
      draftsController.add(const Success([]));
      await pump();

      expect(vm.state.data?.status, RecentStatus.empty);
      expect(vm.state.data?.featured, isNull);
      expect(vm.state.data?.others, isEmpty);
    });

    test('InitHome mette in evidenza la prima e limita le altre', () async {
      await pump();
      final drafts = [for (var i = 0; i < 8; i++) _draft('d$i')];
      draftsController.add(Success(drafts));
      await pump();

      expect(vm.state.data?.status, RecentStatus.list);
      expect(vm.state.data?.featured, drafts.first);
      expect(
        vm.state.data?.others,
        drafts.sublist(1, HomeViewModel.recentLimit),
      );
    });

    test('InitHome con Failure imposta RecentStatus.error', () async {
      await pump();
      draftsController.add(const Failure(GenericError('errore')));
      await pump();

      expect(vm.state.data?.status, RecentStatus.error);
    });

    test('HomeRefreshRequested chiama refresh sul repository', () async {
      await pump();
      vm.dispatch(const HomeRefreshRequested());
      await pump();

      verify(() => draftRepository.refresh()).called(1);
    });

    test('HomeRefreshRequested fallito senza bozze imposta errore', () async {
      when(() => draftRepository.refresh())
          .thenAnswer((_) async => const Failure(GenericError('errore')));
      await pump();
      vm.dispatch(const HomeRefreshRequested());
      await pump();

      expect(vm.state.data?.status, RecentStatus.error);
    });

    test('HomeNewWorkRequested apre lo Studio vuoto', () async {
      await pump();
      final emitted = _listen();

      vm.dispatch(const HomeNewWorkRequested());
      await pump();

      final effect = emitted.whereType<NavigationEffect>().single;
      expect(effect.node, HomeRoutingModule.studioNode);
      expect((effect.extra as StudioDraftArgs).draft, isNull);
    });

    test('HomeDraftResumeRequested apre lo Studio sulla bozza', () async {
      await pump();
      final emitted = _listen();
      final draft = _draft('d1');

      vm.dispatch(HomeDraftResumeRequested(draft));
      await pump();

      final effect = emitted.whereType<NavigationEffect>().single;
      expect(effect.node, HomeRoutingModule.studioNode);
      expect((effect.extra as StudioDraftArgs).draft, draft);
    });

    test('HomeShowAllDraftsRequested va al tab Bozze', () async {
      await pump();
      final emitted = _listen();

      vm.dispatch(const HomeShowAllDraftsRequested());
      await pump();

      final effect = emitted.whereType<NavigationEffect>().single;
      expect(effect.node, HomeRoutingModule.draftNode);
    });
  }
}

void main() => HomeViewModelTest().run();
