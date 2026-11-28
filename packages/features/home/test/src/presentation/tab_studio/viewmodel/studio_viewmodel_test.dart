import 'package:casacrew_core/casacrew_core.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_home/src/presentation/tab_studio/event/studio_event.dart';
import 'package:casacrew_home/src/presentation/tab_studio/uimodel/studio_state.dart';
import 'package:casacrew_home/src/presentation/tab_studio/viewmodel/studio_viewmodel.dart';
import 'package:casacrew_test_utils/casacrew_test_utils.dart';

class MockListingImportRepository extends Mock
    implements ListingImportRepository {}

class StudioViewModelTest extends ViewModelTest<StudioViewModel> {
  late MockConnectivityService connectivity;
  late MockListingImportRepository importRepository;

  @override
  void setUpEach() {
    connectivity = MockConnectivityService();
    importRepository = MockListingImportRepository();
    when(() => connectivity.hasConnection()).thenAnswer((_) async => true);
    when(() => importRepository.importFromUrl(any())).thenAnswer(
      (_) async => Success(
        ImportedListing(
          sourceUrl: 'https://platinum.remax.it/vendita-villa-singola/san-giovanni-la-punta/centro-30721228-354',
          title: 'Villa Singola',
          contract: 'Vendita',
          city: 'San Giovanni La Punta',
          area: 'Centro',
          sqm: '220',
          rooms: '5',
          baths: '3',
          price: '385000',
          referenceCode: '30721228-354',
          coverImageUrl: 'https://cdn.remax.it/foto1.jpg',
          importedAt: DateTime(2026, 11, 27, 17, 30),
        ),
      ),
    );
  }

  @override
  StudioViewModel createViewModel() =>
      StudioViewModel(connectivity, importRepository);

  @override
  void tests() {
    test('InitStudio lascia lo stato senza errori e senza loader', () async {
      await pump();

      expect(vm.state.isLoading, isFalse);
      expect(vm.state.error, isNull);
    });

    test('StudioSectionChanged e StudioSyncChanged aggiornano lo stato', () async {
      await pump();

      vm.dispatch(const StudioSectionChanged(StudioSection.template));
      vm.dispatch(const StudioSyncChanged(true));
      await pump();

      expect(vm.state.data?.selectedSection, StudioSection.template);
      expect(vm.state.data?.syncWithTeam, isTrue);
    });

    test('StudioDemoDataRequested popola titolo e città per il download', () async {
      await pump();

      vm.dispatch(const StudioDemoDataRequested());
      await pump();

      expect(vm.state.data?.canDownload, isTrue);
      expect(vm.state.data?.city, 'Aci Castello');
    });

    test('StudioImportRequested chiama repository e popola i dati estratti', () async {
      await pump();

      vm.dispatch(
        const StudioListingUrlChanged(
          'https://platinum.remax.it/vendita-villa-singola/san-giovanni-la-punta/centro-30721228-354',
        ),
      );
      vm.dispatch(const StudioImportRequested());
      await pump();

      verify(
        () => importRepository.importFromUrl(
          'https://platinum.remax.it/vendita-villa-singola/san-giovanni-la-punta/centro-30721228-354',
        ),
      ).called(1);
      expect(vm.state.data?.title, 'Villa Singola');
      expect(vm.state.data?.city, 'San Giovanni La Punta');
      expect(vm.state.data?.referenceCode, '30721228-354');
      expect(vm.state.data?.coverImageUrl, 'https://cdn.remax.it/foto1.jpg');
    });
  }
}

void main() => StudioViewModelTest().run();
