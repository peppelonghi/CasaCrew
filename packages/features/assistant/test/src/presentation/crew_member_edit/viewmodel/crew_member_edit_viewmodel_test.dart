import 'package:casacrew_core/casacrew_core.dart' show MessageEvent;
import 'package:casacrew_assistant/casacrew_assistant.dart';
import 'package:casacrew_assistant/src/presentation/crew_member_edit/event/crew_member_edit_event.dart';
import 'package:casacrew_assistant/src/presentation/crew_member_edit/viewmodel/crew_member_edit_viewmodel.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_navigation/casacrew_navigation.dart';
import 'package:casacrew_test_utils/casacrew_test_utils.dart';

class MockCrewRepository extends Mock implements CrewRepository {}

const _nico = CrewMember(role: CrewRole.visits, name: 'Nico', character: Character.precise);

class CrewMemberEditViewModelTest extends ViewModelTest<CrewMemberEditViewModel> {
  late MockConnectivityService connectivity;
  late MockCrewRepository crew;

  @override
  void setUpEach() {
    registerFallbackValue(_nico);
    connectivity = MockConnectivityService();
    crew = MockCrewRepository();
    when(() => connectivity.hasConnection()).thenAnswer((_) async => true);
    when(() => crew.watchAll()).thenAnswer((_) => Stream.value(const Success([_nico])));
    when(() => crew.save(any())).thenAnswer((_) async => const Success(null));
  }

  @override
  CrewMemberEditViewModel createViewModel() => CrewMemberEditViewModel(crew, connectivity);

  Future<void> open() async {
    vm.deliverArguments(const CrewMemberArgs(CrewRole.visits));
    await pump();
  }

  @override
  void tests() {
    test('Init: nome e carattere del membro', () async {
      await open();
      expect(vm.state.data!.name, 'Nico');
      expect(vm.state.data!.character, Character.precise);
    });

    test('Salva: nome ripulito e carattere nuovo, poi torna indietro', () async {
      await open();
      final effects = <Object>[];
      vm.uiEvents.listen(effects.add);
      vm.dispatch(const CrewMemberNameChanged(' Nina '));
      vm.dispatch(const CrewMemberCharacterChanged(Character.brilliant));
      vm.dispatch(const CrewMemberSaveRequested());
      await pump();

      final saved = verify(() => crew.save(captureAny())).captured.single as CrewMember;
      expect(saved.name, 'Nina');
      expect(saved.character, Character.brilliant);
      expect(saved.role, CrewRole.visits);
      expect(effects.whereType<NavigationEffect>().single.type, NavigationType.pop);
    });

    test('Nome vuoto: errore sul campo, niente salvataggio', () async {
      await open();
      vm.dispatch(const CrewMemberNameChanged('  '));
      vm.dispatch(const CrewMemberSaveRequested());
      await pump();
      expect(vm.state.data!.nameError, isTrue);
      verifyNever(() => crew.save(any()));
    });

    test('Salvataggio fallito: resta nella schermata', () async {
      when(() => crew.save(any())).thenAnswer((_) async => const Failure(GenericError()));
      await open();
      final effects = <Object>[];
      vm.uiEvents.listen(effects.add);
      vm.dispatch(const CrewMemberSaveRequested());
      await pump();
      expect(effects.whereType<NavigationEffect>(), isEmpty);
      expect(effects.whereType<MessageEvent>(), hasLength(1));
      expect(vm.state.data!.isSaving, isFalse);
    });
  }
}

void main() => CrewMemberEditViewModelTest().run();
