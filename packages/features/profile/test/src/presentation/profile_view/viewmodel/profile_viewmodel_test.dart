import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_navigation/casacrew_navigation.dart';
import 'package:casacrew_profile/src/presentation/profile_view/event/profile_event.dart';
import 'package:casacrew_profile/src/presentation/profile_view/uimodel/profile_state.dart';
import 'package:casacrew_profile/src/presentation/profile_view/viewmodel/profile_viewmodel.dart';
import 'package:casacrew_test_utils/casacrew_test_utils.dart';

class MockProfileRepository extends Mock implements ProfileRepository {}

class MockSignatureRepository extends Mock implements SignatureRepository {}

class ProfileViewModelTest extends ViewModelTest<ProfileViewModel> {
  late MockConnectivityService connectivity;
  late MockProfileRepository profileRepository;
  late MockSignatureRepository signatureRepository;

  @override
  void setUpEach() {
    registerFallbackValue(const Profile(userId: 'fallback'));
    registerFallbackValue(DraftKind.property);
    registerFallbackValue(const DraftSignature());

    connectivity = MockConnectivityService();
    profileRepository = MockProfileRepository();
    signatureRepository = MockSignatureRepository();

    when(() => connectivity.hasConnection()).thenAnswer((_) async => true);
    when(() => profileRepository.watch())
        .thenAnswer((_) => const Stream.empty());
    when(() => profileRepository.save(any()))
        .thenAnswer((_) async => const Success(null));
    when(() => signatureRepository.watch(any()))
        .thenAnswer((_) => const Stream.empty());
    when(() => signatureRepository.save(any(), any()))
        .thenAnswer((_) async => const Success(null));
  }

  @override
  ProfileViewModel createViewModel() => ProfileViewModel(
    connectivity,
    profileRepository,
    signatureRepository,
  );

  @override
  void tests() {
    test('InitProfile carica profilo e firme per entrambe le sezioni', () async {
      const profile = Profile(
        userId: 'user-1',
        fullName: 'giuseppe longhitano',
        roleTitle: 'Consulente',
        phone: '340123',
        contactLine: 'g@casacrew.it',
        organizationName: 'Platinum',
      );
      const studioSig = DraftSignature(
        name: 'Giuseppe',
        role: 'Agente',
        contact: '340123',
      );
      const socialSig = DraftSignature(text: 'Firma social');

      when(() => profileRepository.watch())
          .thenAnswer((_) => Stream.value(const Success(profile)));
      when(() => signatureRepository.watch(DraftKind.property))
          .thenAnswer((_) => Stream.value(const Success(studioSig)));
      when(() => signatureRepository.watch(DraftKind.topic))
          .thenAnswer((_) => Stream.value(const Success(socialSig)));

      await pump();

      expect(vm.state.data?.userId, 'user-1');
      expect(vm.state.data?.fullName, 'giuseppe longhitano');
      expect(vm.state.data?.organizationName, 'Platinum');
      expect(vm.state.data?.studioName, 'Giuseppe');
      expect(vm.state.data?.socialText, 'Firma social');
    });

    test('ProfileFieldChanged aggiorna i dati personali senza salvare', () async {
      await pump();

      vm.dispatch(
        const ProfileFieldChanged(fullName: 'Mario Rossi', phone: '123456'),
      );
      await pump();

      expect(vm.state.data?.fullName, 'Mario Rossi');
      expect(vm.state.data?.phone, '123456');
      expect(vm.state.data?.hasUnsavedProfileChanges, isTrue);
      verifyNever(() => profileRepository.save(any()));
    });

    test('ProfileSignatureTabChanged cambia sezione tra Studio e Social',
        () async {
      await pump();
      expect(vm.state.data?.selectedSignatureTab, ProfileSignatureTab.studio);

      vm.dispatch(
        const ProfileSignatureTabChanged(ProfileSignatureTab.social),
      );
      await pump();

      expect(vm.state.data?.selectedSignatureTab, ProfileSignatureTab.social);
    });

    test('ProfileStudioSignatureChanged, ProfileSocialSignatureChanged e ProfileSignatureMediaChanged aggiornano lo stato',
        () async {
      await pump();

      vm.dispatch(
        const ProfileStudioSignatureChanged(name: 'Studio Nome'),
      );
      vm.dispatch(
        const ProfileSocialSignatureChanged(text: 'Nuovo testo social'),
      );
      vm.dispatch(
        const ProfileSignatureMediaChanged(
          portraitUrl: '/tmp/portrait.jpg',
          logoOnDark: true,
        ),
      );
      await pump();

      expect(vm.state.data?.studioName, 'Studio Nome');
      expect(vm.state.data?.socialText, 'Nuovo testo social');
      expect(vm.state.data?.portraitUrl, '/tmp/portrait.jpg');
      expect(vm.state.data?.logoOnDark, isTrue);
    });

    test('ProfileSavePersonalRequested salva solo i dati personali',
        () async {
      when(() => profileRepository.watch()).thenAnswer(
        (_) => Stream.value(const Success(Profile(userId: 'user-1'))),
      );
      await pump();

      vm.dispatch(const ProfileFieldChanged(fullName: 'Giuseppe'));
      await pump();

      vm.dispatch(const ProfileSavePersonalRequested());
      await pump();

      verify(
        () => profileRepository.save(
          any(that: predicate<Profile>((p) => p.fullName == 'Giuseppe')),
        ),
      ).called(1);
      verifyNever(() => signatureRepository.save(any(), any()));
      expect(vm.state.data?.hasUnsavedProfileChanges, isFalse);
    });

    test('ProfileSaveSignaturesRequested salva solo entrambe le firme con media condivisi',
        () async {
      when(() => profileRepository.watch()).thenAnswer(
        (_) => Stream.value(const Success(Profile(userId: 'user-1'))),
      );
      await pump();

      vm.dispatch(const ProfileStudioSignatureChanged(name: 'Firma Studio'));
      vm.dispatch(const ProfileSocialSignatureChanged(text: 'Firma Social'));
      vm.dispatch(
        const ProfileSignatureMediaChanged(
          portraitUrl: '/tmp/portrait.jpg',
          logoUrl: '/tmp/logo.png',
          logoDarkUrl: '/tmp/logo_dark.png',
          logoOnDark: true,
        ),
      );
      await pump();

      vm.dispatch(const ProfileSaveSignaturesRequested());
      await pump();

      verifyNever(() => profileRepository.save(any()));
      verify(
        () => signatureRepository.save(
          DraftKind.property,
          any(
            that: predicate<DraftSignature>(
              (s) =>
                  s.name == 'Firma Studio' &&
                  s.portraitUrl == '/tmp/portrait.jpg' &&
                  s.logoUrl == '/tmp/logo.png' &&
                  s.logoDarkUrl == '/tmp/logo_dark.png' &&
                  s.logoOnDark == true,
            ),
          ),
        ),
      ).called(1);
      verify(
        () => signatureRepository.save(
          DraftKind.topic,
          any(
            that: predicate<DraftSignature>(
              (s) =>
                  s.text == 'Firma Social' &&
                  s.portraitUrl == '/tmp/portrait.jpg' &&
                  s.logoUrl == '/tmp/logo.png' &&
                  s.logoDarkUrl == '/tmp/logo_dark.png' &&
                  s.logoOnDark == true,
            ),
          ),
        ),
      ).called(1);
      expect(vm.state.data?.hasUnsavedSignatureChanges, isFalse);
    });

    test('ProfileBackRequested emette NavigationEffect.pop', () async {
      await pump();

      final expectation = expectLater(vm.uiEvents, emits(isA<NavigationEffect>()));
      vm.dispatch(const ProfileBackRequested());
      await expectation;
    });
  }
}

void main() => ProfileViewModelTest().run();
