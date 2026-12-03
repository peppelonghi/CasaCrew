import 'dart:async';

import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_home/src/presentation/tab_recent/event/recent_event.dart';
import 'package:casacrew_home/src/presentation/tab_recent/uimodel/recent_state.dart';
import 'package:casacrew_home/src/presentation/tab_recent/viewmodel/recent_viewmodel.dart';
import 'package:casacrew_home/src/routing/home_routing_module.dart';
import 'package:casacrew_navigation/casacrew_navigation.dart';
import 'package:casacrew_test_utils/casacrew_test_utils.dart';

class MockDraftRepository extends Mock implements DraftRepository {}

Draft _draft(String id) => Draft(
  id: id,
  caption: 'Bozza $id',
  format: DraftFormat.vertical,
  subject: const PropertySubject(),
);

// Keep one test per intent and use real domain models with mocked repositories.
class RecentViewModelTest extends ViewModelTest<RecentViewModel> {
  late MockConnectivityService connectivity;
  late MockDraftRepository draftRepository;
  late StreamController<Result<List<Draft>>> draftsController;

  @override
  void setUpEach() {
    connectivity = MockConnectivityService();
    draftRepository = MockDraftRepository();
    draftsController = StreamController<Result<List<Draft>>>.broadcast();
    when(() => connectivity.hasConnection()).thenAnswer((_) async => true);
    when(
      () => draftRepository.watchAll(),
    ).thenAnswer((_) => draftsController.stream);
    when(
      () => draftRepository.refresh(),
    ).thenAnswer((_) async => const Success(null));
  }

  @override
  RecentViewModel createViewModel() =>
      RecentViewModel(connectivity, draftRepository);

  List<Object?> _listen() {
    final emitted = <Object?>[];
    final sub = vm.uiEvents.listen(emitted.add);
    addTearDown(sub.cancel);
    return emitted;
  }

  @override
  void tests() {
    test(
      'InitRecent starts with loading status and no screen loader',
      () async {
        await pump();

        expect(vm.state.isLoading, isFalse);
        expect(vm.state.error, isNull);
        expect(vm.state.data?.status, RecentStatus.loading);
      },
    );

    test('InitRecent sets empty status when there are no drafts', () async {
      await pump();
      draftsController.add(const Success([]));
      await pump();

      expect(vm.state.data?.status, RecentStatus.empty);
      expect(vm.state.data?.featured, isNull);
      expect(vm.state.data?.others, isEmpty);
    });

    test('InitRecent features the first draft and limits the rest', () async {
      await pump();
      final drafts = [for (var i = 0; i < 8; i++) _draft('d$i')];
      draftsController.add(Success(drafts));
      await pump();

      expect(vm.state.data?.status, RecentStatus.list);
      expect(vm.state.data?.featured, drafts.first);
      expect(
        vm.state.data?.others,
        drafts.sublist(1, RecentViewModel.recentLimit),
      );
    });

    test('InitRecent sets error status on failure', () async {
      await pump();
      draftsController.add(const Failure(GenericError('errore')));
      await pump();

      expect(vm.state.data?.status, RecentStatus.error);
    });

    test('RecentRefreshRequested refreshes the repository', () async {
      await pump();
      vm.dispatch(const RecentRefreshRequested());
      await pump();

      verify(() => draftRepository.refresh()).called(1);
    });

    test('RecentRefreshRequested sets error on failure without drafts', () async {
      when(
        () => draftRepository.refresh(),
      ).thenAnswer((_) async => const Failure(GenericError('errore')));
      await pump();
      vm.dispatch(const RecentRefreshRequested());
      await pump();

      expect(vm.state.data?.status, RecentStatus.error);
    });

    test('RecentNewWorkRequested opens an empty Studio', () async {
      await pump();
      final emitted = _listen();

      vm.dispatch(const RecentNewWorkRequested());
      await pump();

      final effect = emitted.whereType<NavigationEffect>().single;
      expect(effect.node, HomeRoutingModule.studioNode);
      expect((effect.extra as StudioDraftArgs).draft, isNull);
    });

    test('RecentDraftResumeRequested opens the saved draft in Studio', () async {
      await pump();
      final emitted = _listen();
      final draft = _draft('d1');

      vm.dispatch(RecentDraftResumeRequested(draft));
      await pump();

      final effect = emitted.whereType<NavigationEffect>().single;
      expect(effect.node, HomeRoutingModule.studioNode);
      expect((effect.extra as StudioDraftArgs).draft, draft);
    });

    test('RecentDraftResumeRequested opens social content in Post', () async {
      await pump();
      final emitted = _listen();
      const draft = Draft(
        id: 'topic-1',
        caption: 'Social caption',
        format: DraftFormat.vertical,
        subject: TopicSubject(title: 'Advice'),
      );

      vm.dispatch(const RecentDraftResumeRequested(draft));
      await pump();

      final effect = emitted.whereType<NavigationEffect>().single;
      expect(effect.node, HomeRoutingModule.postNode);
      expect((effect.extra as StudioDraftArgs).draft, same(draft));
    });

    test('RecentShowAllDraftsRequested opens the Drafts tab', () async {
      await pump();
      final emitted = _listen();

      vm.dispatch(const RecentShowAllDraftsRequested());
      await pump();

      final effect = emitted.whereType<NavigationEffect>().single;
      expect(effect.node, HomeRoutingModule.draftNode);
    });

  }
}

void main() => RecentViewModelTest().run();
