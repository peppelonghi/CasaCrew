import 'package:casacrew_amministrazione/src/presentation/amministrazione_view/event/amministrazione_event.dart';
import 'package:casacrew_amministrazione/src/presentation/amministrazione_view/viewmodel/amministrazione_viewmodel.dart';
import 'package:casacrew_core/casacrew_core.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_navigation/casacrew_navigation.dart';
import 'package:casacrew_test_utils/casacrew_test_utils.dart';

class MockOrganizationRepository extends Mock
    implements OrganizationRepository {}

class MockInvitationRepository extends Mock implements InvitationRepository {}

class MockConnectivityService extends Mock implements ConnectivityService {}

class AmministrazioneViewModelTest
    extends ViewModelTest<AmministrazioneViewModel> {
  late MockOrganizationRepository organizationRepository;
  late MockInvitationRepository invitationRepository;
  late MockConnectivityService connectivityService;

  @override
  void setUpEach() {
    organizationRepository = MockOrganizationRepository();
    invitationRepository = MockInvitationRepository();
    connectivityService = MockConnectivityService();
    when(() => connectivityService.hasConnection()).thenAnswer((_) async => true);
    when(() => organizationRepository.getOrganizations()).thenAnswer(
      (_) async => const Success([
        Organization(id: 'org-1', name: 'Casa Crew Milano'),
        Organization(id: 'org-2', name: 'Casa Crew Catania'),
      ]),
    );
    when(
      () => invitationRepository.hasInvitation(
        organizationId: any(named: 'organizationId'),
        email: any(named: 'email'),
      ),
    ).thenAnswer((_) async => const Success(false));
  }

  @override
  AmministrazioneViewModel createViewModel() => AmministrazioneViewModel(
    organizationRepository,
    invitationRepository,
    connectivityService,
  );

  @override
  void tests() {
    test('InitAmministrazione loads organizations and selects the first one', () async {
      await pump();

      expect(vm.state.data?.organizations, hasLength(2));
      expect(vm.state.data?.selectedOrganizationId, 'org-1');
      expect(vm.state.data?.isLoadingOrganizations, isFalse);
    });

    test('AmministrazioneEmailChanged updates email and clears validation', () async {
      await pump();

      vm.dispatch(const AmministrazioneInviteSubmitted());
      await pump();
      expect(vm.state.data?.isEmailInvalid, isTrue);

      vm.dispatch(const AmministrazioneEmailChanged('mario@agenzia.it'));
      await pump();
      expect(vm.state.data?.email, 'mario@agenzia.it');
      expect(vm.state.data?.isEmailInvalid, isFalse);
    });

    test('AmministrazioneOrganizationSelected updates selectedOrganizationId', () async {
      await pump();

      vm.dispatch(const AmministrazioneOrganizationSelected('org-2'));
      await pump();

      expect(vm.state.data?.selectedOrganizationId, 'org-2');
    });

    test('AmministrazioneInviteSubmitted with invalid email does not call repo', () async {
      await pump();

      vm.dispatch(const AmministrazioneEmailChanged('invalid-email'));
      vm.dispatch(const AmministrazioneInviteSubmitted());
      await pump();

      expect(vm.state.data?.isEmailInvalid, isTrue);
      verifyNever(
        () => organizationRepository.inviteUser(
          organizationId: any(named: 'organizationId'),
          email: any(named: 'email'),
        ),
      );
    });

    test('AmministrazioneInviteSubmitted invites user and clears email', () async {
      when(
        () => organizationRepository.inviteUser(
          organizationId: 'org-2',
          email: 'luca@agenzia.it',
        ),
      ).thenAnswer((_) async => const Success(null));

      await pump();
      final eventFuture = expectLater(vm.uiEvents, emits(isA<MessageEvent>()));

      vm.dispatch(const AmministrazioneOrganizationSelected('org-2'));
      vm.dispatch(const AmministrazioneEmailChanged('  luca@agenzia.it  '));
      vm.dispatch(const AmministrazioneInviteSubmitted());
      await pump();

      await eventFuture;
      verify(
        () => organizationRepository.inviteUser(
          organizationId: 'org-2',
          email: 'luca@agenzia.it',
        ),
      ).called(1);
      expect(vm.state.data?.email, isEmpty);
      expect(vm.state.data?.isSubmitting, isFalse);
    });

    test(
      'AmministrazioneInviteSubmitted when already invited shows error and does not invite',
      () async {
        when(
          () => invitationRepository.hasInvitation(
            organizationId: 'org-1',
            email: 'mario@agenzia.it',
          ),
        ).thenAnswer((_) async => const Success(true));

        await pump();
        final eventFuture = expectLater(vm.uiEvents, emits(isA<MessageEvent>()));

        vm.dispatch(const AmministrazioneEmailChanged('mario@agenzia.it'));
        vm.dispatch(const AmministrazioneInviteSubmitted());
        await pump();

        await eventFuture;
        verifyNever(
          () => organizationRepository.inviteUser(
            organizationId: any(named: 'organizationId'),
            email: any(named: 'email'),
          ),
        );
        expect(vm.state.data?.isSubmitting, isFalse);
      },
    );

    test('AmministrazioneBackRequested emits NavigationEffect.pop', () async {
      await pump();
      final eventFuture = expectLater(
        vm.uiEvents,
        emits(isA<NavigationEffect>()),
      );
      vm.dispatch(const AmministrazioneBackRequested());
      await pump();
      await eventFuture;
    });
  }
}

void main() => AmministrazioneViewModelTest().run();
