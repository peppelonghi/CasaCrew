import 'dart:async';

import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_home/src/presentation/tab_recent/event/recent_event.dart';
import 'package:casacrew_home/src/presentation/tab_recent/uimodel/recent_state.dart';
import 'package:casacrew_home/src/presentation/tab_recent/viewmodel/recent_viewmodel.dart';
import 'package:casacrew_home/src/routing/home_routing_module.dart';
import 'package:casacrew_navigation/casacrew_navigation.dart';
import 'package:casacrew_test_utils/casacrew_test_utils.dart';

class MockDraftRepository extends Mock implements DraftRepository {}

class MockCrewRepository extends Mock implements CrewRepository {}

class MockCalendarRepository extends Mock implements CalendarRepository {}

const _defaultMembers = [
  CrewMember(
    role: CrewRole.marketing,
    name: 'Mia',
    character: Character.brilliant,
  ),
  CrewMember(
    role: CrewRole.clients,
    name: 'Leo',
    character: Character.empathetic,
  ),
  CrewMember(
    role: CrewRole.visits,
    name: 'Nico',
    character: Character.precise,
  ),
];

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
  late MockCrewRepository crewRepository;
  late MockCalendarRepository calendarRepository;
  late StreamController<Result<List<Draft>>> draftsController;
  late StreamController<Result<List<CrewMember>>> crewController;

  @override
  void setUpEach() {
    connectivity = MockConnectivityService();
    draftRepository = MockDraftRepository();
    crewRepository = MockCrewRepository();
    calendarRepository = MockCalendarRepository();
    draftsController = StreamController<Result<List<Draft>>>.broadcast();
    crewController = StreamController<Result<List<CrewMember>>>.broadcast();
    when(() => connectivity.hasConnection()).thenAnswer((_) async => true);
    when(
      () => draftRepository.watchAll(),
    ).thenAnswer((_) => draftsController.stream);
    when(
      () => draftRepository.refresh(),
    ).thenAnswer((_) async => const Success(null));
    when(
      () => crewRepository.watchAll(),
    ).thenAnswer((_) => crewController.stream);
    when(
      () => calendarRepository.getNextEvent(),
    ).thenAnswer((_) async => const Success(CalendarSummary.disconnected()));
    when(
      () => calendarRepository.connect(),
    ).thenAnswer((_) async => const Success(CalendarSummary.disconnected()));
  }

  @override
  RecentViewModel createViewModel() => RecentViewModel(
    connectivity,
    draftRepository,
    crewRepository,
    calendarRepository,
  );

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
        expect(vm.state.data?.works.status, RecentStatus.loading);
        expect(vm.state.data?.agenda.status, RecentAgendaStatus.disconnected);
        expect(vm.state.data?.team.status, RecentSectionStatus.loading);
        expect(vm.state.data?.materials.status, RecentSectionStatus.empty);

        crewController.add(const Success(_defaultMembers));
        await pump();

        expect(vm.state.data?.team.status, RecentSectionStatus.loaded);
        expect(vm.state.data?.team.members, hasLength(3));
      },
    );

    test('InitRecent sets empty status when there are no drafts', () async {
      await pump();
      draftsController.add(const Success([]));
      await pump();

      expect(vm.state.data?.works.status, RecentStatus.empty);
      expect(vm.state.data?.works.featured, isNull);
      expect(vm.state.data?.works.others, isEmpty);
    });

    test('InitRecent features the first draft and limits the rest', () async {
      await pump();
      final drafts = [for (var i = 0; i < 8; i++) _draft('d$i')];
      draftsController.add(Success(drafts));
      await pump();

      expect(vm.state.data?.works.status, RecentStatus.list);
      expect(vm.state.data?.works.featured, drafts.first);
      expect(
        vm.state.data?.works.others,
        drafts.sublist(1, RecentViewModel.recentLimit),
      );
    });

    test('InitRecent sets error status on failure', () async {
      await pump();
      draftsController.add(const Failure(GenericError('errore')));
      await pump();

      expect(vm.state.data?.works.status, RecentStatus.error);
    });

    test('RecentRefreshRequested refreshes the repository', () async {
      await pump();
      vm.dispatch(const RecentRefreshRequested());
      await pump();

      verify(() => draftRepository.refresh()).called(1);
    });

    test(
      'RecentRefreshRequested sets error on failure without drafts',
      () async {
        when(
          () => draftRepository.refresh(),
        ).thenAnswer((_) async => const Failure(GenericError('errore')));
        await pump();
        vm.dispatch(const RecentRefreshRequested());
        await pump();

        expect(vm.state.data?.works.status, RecentStatus.error);
      },
    );

    test('RecentNewWorkRequested opens an empty Studio', () async {
      await pump();
      final emitted = _listen();

      vm.dispatch(const RecentNewWorkRequested());
      await pump();

      final effect = emitted.whereType<NavigationEffect>().single;
      expect(effect.node, HomeRoutingModule.studioNode);
      expect((effect.extra as StudioDraftArgs).draft, isNull);
    });

    test('RecentDraftResumeRequested opens the draft detail screen', () async {
      await pump();
      final emitted = _listen();
      final draft = _draft('d1');

      vm.dispatch(RecentDraftResumeRequested(draft));
      await pump();

      final effect = emitted.whereType<NavigationEffect>().single;
      expect(effect.node, HomeRoutingModule.draftDetailNode);
      expect((effect.extra as StudioDraftArgs).draft, draft);
    });

    test(
      'RecentDraftResumeRequested opens social content in the detail too',
      () async {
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
        expect(effect.node, HomeRoutingModule.draftDetailNode);
        expect((effect.extra as StudioDraftArgs).draft, same(draft));
      },
    );

    test('RecentShowAllDraftsRequested opens the Drafts tab', () async {
      await pump();
      final emitted = _listen();

      vm.dispatch(const RecentShowAllDraftsRequested());
      await pump();

      final effect = emitted.whereType<NavigationEffect>().single;
      expect(effect.node, HomeRoutingModule.draftNode);
    });

    test('RecentWorksRetryRequested retries refreshing drafts', () async {
      await pump();
      vm.dispatch(const RecentWorksRetryRequested());
      await pump();

      verify(() => draftRepository.refresh()).called(1);
    });

    test('RecentNewTeamActivityRequested opens the Team tab', () async {
      await pump();
      final emitted = _listen();

      vm.dispatch(const RecentNewTeamActivityRequested());
      await pump();

      final effect = emitted.whereType<NavigationEffect>().single;
      expect(effect.node, HomeRoutingModule.teamNode);
    });

    test('RecentManageTeamRequested opens the Team tab', () async {
      await pump();
      final emitted = _listen();

      vm.dispatch(const RecentManageTeamRequested());
      await pump();

      final effect = emitted.whereType<NavigationEffect>().single;
      expect(effect.node, HomeRoutingModule.teamNode);
    });

    test('RecentAgentSelected opens the Team tab', () async {
      await pump();
      final emitted = _listen();

      vm.dispatch(const RecentAgentSelected('mia'));
      await pump();

      final effect = emitted.whereType<NavigationEffect>().single;
      expect(effect.node, HomeRoutingModule.teamNode);
    });

    test('RecentAgendaRetryRequested reloads the agenda section', () async {
      when(
        () => calendarRepository.getNextEvent(),
      ).thenAnswer((_) async => const Failure(GenericError('offline')));
      await pump();
      expect(vm.state.data?.agenda.status, RecentAgendaStatus.error);

      when(() => calendarRepository.getNextEvent()).thenAnswer(
        (_) async => Success(
          CalendarSummary(
            status: CalendarConnectionStatus.connected,
            nextEvent: CalendarEvent(
              id: 'ev-1',
              title: 'Visita',
              start: DateTime(2026, 12, 4, 15, 30),
              end: DateTime(2026, 12, 4, 16, 15),
              location: 'Catania',
              calendarName: 'principale',
            ),
          ),
        ),
      );
      vm.dispatch(const RecentAgendaRetryRequested());
      await pump();

      expect(vm.state.data?.agenda.status, RecentAgendaStatus.connected);
      expect(vm.state.data?.agenda.nextEvent?.title, 'Visita');
    });

    test('RecentAgendaConnectRequested connects Google Calendar', () async {
      await pump();
      when(() => calendarRepository.connect()).thenAnswer(
        (_) async => const Success(
          CalendarSummary(status: CalendarConnectionStatus.connected),
        ),
      );

      vm.dispatch(const RecentAgendaConnectRequested());
      await pump();

      verify(() => calendarRepository.connect()).called(1);
      expect(vm.state.data?.agenda.status, RecentAgendaStatus.connected);
      expect(vm.state.data?.agenda.nextEvent, isNull);
    });

    test('RecentTeamRetryRequested reloads the team agents section', () async {
      await pump();
      crewController.add(const Failure(GenericError('errore')));
      await pump();
      expect(vm.state.data?.team.status, RecentSectionStatus.error);

      vm.dispatch(const RecentTeamRetryRequested());
      await pump();
      expect(vm.state.data?.team.status, RecentSectionStatus.loading);

      crewController.add(const Success(_defaultMembers));
      await pump();
      expect(vm.state.data?.team.status, RecentSectionStatus.loaded);
      expect(vm.state.data?.team.members, hasLength(3));
    });
  }
}

void main() => RecentViewModelTest().run();
