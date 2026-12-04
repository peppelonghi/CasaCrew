import 'dart:async';

import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_home/casacrew_home.dart';
import 'package:casacrew_home/src/presentation/tab_team/event/team_event.dart';
import 'package:casacrew_home/src/presentation/tab_team/uimodel/team_state.dart';
import 'package:casacrew_home/src/presentation/tab_team/viewmodel/team_viewmodel.dart';
import 'package:casacrew_navigation/casacrew_navigation.dart';
import 'package:casacrew_test_utils/casacrew_test_utils.dart';
import 'package:flutter/widgets.dart';

class MockCrewRepository extends Mock implements CrewRepository {}

class MockHomeCoordinator extends Mock implements HomeCoordinator {}

const _mia = CrewMember(role: CrewRole.marketing, name: 'Mia', character: Character.brilliant);
const _leo = CrewMember(
  role: CrewRole.clients,
  name: 'Leo',
  character: Character.empathetic,
  active: false,
);

final _taskNode = GraphNode(path: '/crew/task', builder: (_, _) => const SizedBox());
final _memberNode = GraphNode(path: '/crew/member', builder: (_, _) => const SizedBox());

class TeamViewModelTest extends ViewModelTest<TeamViewModel> {
  late MockConnectivityService connectivity;
  late MockCrewRepository repository;
  late MockHomeCoordinator coordinator;
  late StreamController<Result<List<CrewMember>>> crew;

  @override
  void setUpEach() {
    connectivity = MockConnectivityService();
    repository = MockCrewRepository();
    coordinator = MockHomeCoordinator();
    crew = StreamController<Result<List<CrewMember>>>.broadcast();
    when(() => connectivity.hasConnection()).thenAnswer((_) async => true);
    when(() => repository.watchAll()).thenAnswer((_) => crew.stream);
    when(() => coordinator.getCrewTaskDestination()).thenReturn(_taskNode);
    when(() => coordinator.getCrewMemberEditDestination()).thenReturn(_memberNode);
  }

  @override
  TeamViewModel createViewModel() => TeamViewModel(repository, coordinator, connectivity);

  @override
  void tests() {
    test('InitTeam: in caricamento finché la squadra non arriva', () async {
      await pump();
      expect(vm.state.data?.status, TeamStatus.loading);
    });

    test('InitTeam: una card per ogni membro attivo, con le sue attività', () async {
      await pump();
      crew.add(const Success([_mia, _leo]));
      await pump();

      final cards = vm.state.data!.cards;
      expect(vm.state.data!.status, TeamStatus.list);
      expect(cards.map((c) => c.member.name), ['Mia']);
      expect(cards.single.tasks, CrewTaskKind.of(CrewRole.marketing));
    });

    test('InitTeam: errore del repository', () async {
      await pump();
      crew.add(const Failure(GenericError()));
      await pump();
      expect(vm.state.data!.status, TeamStatus.error);
    });

    test('TeamTaskSelected apre l\'attività con ruolo e tipo', () async {
      final effects = <Object>[];
      vm.uiEvents.listen(effects.add);
      vm.dispatch(const TeamTaskSelected(CrewRole.clients, CrewTaskKind.firstReply));
      await pump();

      final nav = effects.whereType<NavigationEffect>().single;
      expect(nav.node, _taskNode);
      final args = nav.extra as TeamTaskArgs;
      expect(args.role, CrewRole.clients);
      expect(args.kind, CrewTaskKind.firstReply);
    });

    test('TeamMemberEditRequested apre la modifica del membro', () async {
      final effects = <Object>[];
      vm.uiEvents.listen(effects.add);
      vm.dispatch(const TeamMemberEditRequested(CrewRole.visits));
      await pump();

      final nav = effects.whereType<NavigationEffect>().single;
      expect(nav.node, _memberNode);
      expect((nav.extra as TeamMemberArgs).role, CrewRole.visits);
    });
  }
}

void main() => TeamViewModelTest().run();
