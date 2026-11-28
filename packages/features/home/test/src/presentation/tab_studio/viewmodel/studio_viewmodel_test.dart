import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_graphics/casacrew_graphics.dart';
import 'package:casacrew_navigation/casacrew_navigation.dart';
import 'package:casacrew_home/src/presentation/tab_studio/event/studio_event.dart';
import 'package:casacrew_home/src/presentation/tab_studio/uimodel/studio_state.dart';
import 'package:casacrew_home/src/presentation/tab_studio/viewmodel/studio_viewmodel.dart';
import 'package:casacrew_test_utils/casacrew_test_utils.dart';

class MockListingImportRepository extends Mock
    implements ListingImportRepository {}

class MockGraphicTemplateRepository extends Mock
    implements GraphicTemplateRepository {}

const _firma = GraphicTemplate(
  id: 'firma',
  name: 'Firma',
  description: 'Bianco, titolo deciso, firma ampia.',
  layout: GraphicTemplateLayout.firma,
  paper: '#ffffff',
  ink: '#162434',
  accent: '#e52529',
  fontPreset: GraphicFontPreset.sans,
  titleSize: 68,
);

const _classico = GraphicTemplate(
  id: 'classico',
  name: 'Classico',
  description: 'Foto a tutta larghezza e fascia colorata.',
  layout: GraphicTemplateLayout.classico,
  paper: '#051b50',
  ink: '#ffffff',
  accent: '#e5231f',
  fontPreset: GraphicFontPreset.sans,
  titleSize: 68,
);

class StudioViewModelTest extends ViewModelTest<StudioViewModel> {
  late MockConnectivityService connectivity;
  late MockListingImportRepository importRepository;
  late MockGraphicTemplateRepository templateRepository;

  @override
  void setUpEach() {
    connectivity = MockConnectivityService();
    importRepository = MockListingImportRepository();
    templateRepository = MockGraphicTemplateRepository();
    when(() => templateRepository.getTemplates())
        .thenAnswer((_) async => const Success([_firma, _classico]));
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
      StudioViewModel(connectivity, importRepository, templateRepository);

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

    test('InitStudio carica i template e sceglie il primo disegnabile', () async {
      await pump();

      expect(vm.state.data?.templates, [_firma, _classico]);
      expect(vm.state.data?.templateId, 'firma');
      expect(vm.state.data?.templatesFailed, isFalse);
    });

    test('InitStudio segnala l’errore se i template non arrivano', () async {
      when(() => templateRepository.getTemplates())
          .thenAnswer((_) async => const Failure(GenericError('offline')));

      await pump();

      expect(vm.state.data?.templatesFailed, isTrue);
      expect(vm.state.data?.templates, isEmpty);
    });

    test('StudioTemplateSelected cambia il template della grafica', () async {
      await pump();

      vm.dispatch(const StudioTemplateSelected('notte'));
      await pump();

      expect(vm.state.data?.templateId, 'notte');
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

    test('StudioOpenListingRequested emette NavigationEffect.external dopo import', () async {
      await pump();

      final emitted = <Object?>[];
      final sub = vm.uiEvents.listen(emitted.add);
      addTearDown(sub.cancel);

      vm.dispatch(const StudioOpenListingRequested());
      await pump();
      expect(emitted, isEmpty);

      vm.dispatch(
        const StudioListingUrlChanged(
          'https://platinum.remax.it/vendita-villa-singola/san-giovanni-la-punta/centro-30721228-354',
        ),
      );
      vm.dispatch(const StudioImportRequested());
      await pump();
      vm.dispatch(const StudioOpenListingRequested());
      await pump();

      final nav = emitted.whereType<NavigationEffect>().single;
      expect(nav.type, NavigationType.external);
      expect(
        nav.path,
        'https://platinum.remax.it/vendita-villa-singola/san-giovanni-la-punta/centro-30721228-354',
      );
    });

    test('StudioCoverPhotoSelected aggiorna coverImageUrl con il path locale', () async {
      await pump();

      vm.dispatch(const StudioCoverPhotoSelected('/tmp/foto_casa.jpg'));
      await pump();

      expect(vm.state.data?.coverImageUrl, '/tmp/foto_casa.jpg');
    });

    test('StudioFieldChanged aggiorna contratto e periodo prezzo', () async {
      await pump();

      vm.dispatch(
        const StudioFieldChanged(
          contract: ListingContract.affitto,
          pricePeriod: PricePeriod.mese,
        ),
      );
      await pump();

      expect(vm.state.data?.contract, ListingContract.affitto);
      expect(vm.state.data?.pricePeriod, PricePeriod.mese);
    });

    test('StudioRefreshCoverPhotoRequested riscarica solo la foto preservando i campi', () async {
      await pump();

      vm.dispatch(const StudioRefreshCoverPhotoRequested());
      await pump();
      verifyNever(() => importRepository.importFromUrl(any()));

      vm.dispatch(
        const StudioListingUrlChanged(
          'https://platinum.remax.it/vendita-villa-singola/san-giovanni-la-punta/centro-30721228-354',
        ),
      );
      vm.dispatch(const StudioImportRequested());
      await pump();

      vm.dispatch(const StudioFieldChanged(title: 'Titolo modificato'));
      vm.dispatch(const StudioCoverPhotoSelected('/tmp/locale.jpg'));
      await pump();

      vm.dispatch(const StudioRefreshCoverPhotoRequested());
      await pump();

      expect(vm.state.data?.title, 'Titolo modificato');
      expect(vm.state.data?.coverImageUrl, 'https://cdn.remax.it/foto1.jpg');
    });

    test('StudioPostOptionsChanged aggiorna tipo grafica, formato, crop e switch', () async {
      await pump();

      final openDate = DateTime(2026, 12, 5);
      vm.dispatch(
        StudioPostOptionsChanged(
          postKind: PostKind.openHouse,
          openHouseDate: openDate,
          openHouseStart: '11:00',
          openHouseEnd: '13:30',
          graphicFormat: GraphicFormat.quadrato,
          cropX: 25,
          cropY: 75,
          showPrice: false,
          showFacts: false,
        ),
      );
      await pump();

      expect(vm.state.data?.postKind, PostKind.openHouse);
      expect(vm.state.data?.openHouseDate, openDate);
      expect(vm.state.data?.openHouseStart, '11:00');
      expect(vm.state.data?.openHouseEnd, '13:30');
      expect(vm.state.data?.graphicFormat, GraphicFormat.quadrato);
      expect(vm.state.data?.cropX, 25);
      expect(vm.state.data?.cropY, 75);
      expect(vm.state.data?.showPrice, isFalse);
      expect(vm.state.data?.showFacts, isFalse);
    });

    test('StudioSignatureChanged, reset posizione e rimozione ritratto/logo', () async {
      await pump();

      vm.dispatch(
        const StudioSignatureChanged(
          brandName: 'Giulia Bianchi',
          brandRole: 'Broker',
          brandContact: '+39 333 1234567',
          portraitUrl: '/tmp/portrait.png',
          portraitScale: 140,
          portraitX: 20,
          portraitY: -15,
          logoUrl: '/tmp/logo.png',
          logoOnDark: true,
        ),
      );
      await pump();

      expect(vm.state.data?.brandName, 'Giulia Bianchi');
      expect(vm.state.data?.portraitUrl, '/tmp/portrait.png');
      expect(vm.state.data?.logoUrl, '/tmp/logo.png');
      expect(vm.state.data?.logoOnDark, isTrue);

      vm.dispatch(const StudioPortraitPositionReset());
      await pump();
      expect(vm.state.data?.portraitScale, 100);
      expect(vm.state.data?.portraitX, 0);
      expect(vm.state.data?.portraitY, 0);

      vm.dispatch(const StudioPortraitRemoved());
      vm.dispatch(const StudioLogoRemoved());
      await pump();
      expect(vm.state.data?.portraitUrl, isNull);
      expect(vm.state.data?.logoUrl, isNull);

      vm.dispatch(const StudioDemoSignatureRequested());
      await pump();
      expect(vm.state.data?.brandName, 'Marco Rossi');
      expect(vm.state.data?.logoOnDark, isFalse);
    });

    test('StudioPrepareSocialPostRequested emette ShowSocialPostComposerEffect', () async {
      await pump();

      final emitted = <Object?>[];
      final sub = vm.uiEvents.listen(emitted.add);
      addTearDown(sub.cancel);

      vm.dispatch(const StudioPrepareSocialPostRequested());
      await pump();

      final effect = emitted.whereType<ShowSocialPostComposerEffect>().single;
      expect(effect.initialCaption, contains('APPENA MESSO IN VENDITA'));
      expect(effect.initialCaption, contains('Villa indipendente'));
    });
  }
}

void main() => StudioViewModelTest().run();
