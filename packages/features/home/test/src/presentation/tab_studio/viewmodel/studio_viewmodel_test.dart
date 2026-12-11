import 'dart:async';
import 'dart:typed_data';
import 'dart:ui' show Color;

import 'package:casacrew_core/casacrew_core.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_graphics/casacrew_graphics.dart';
import 'package:casacrew_navigation/casacrew_navigation.dart';
import 'package:casacrew_home/src/presentation/tab_studio/event/studio_event.dart';
import 'package:casacrew_home/src/presentation/tab_studio/uimodel/studio_state.dart';
import 'package:casacrew_home/src/presentation/studio_shared/studio_graphic_exporter.dart';
import 'package:casacrew_home/src/presentation/tab_studio/viewmodel/studio_viewmodel.dart';
import 'package:casacrew_home/src/routing/home_routing_module.dart';
import 'package:casacrew_test_utils/casacrew_test_utils.dart';

class MockListingImportRepository extends Mock
    implements ListingImportRepository {}

class MockGraphicTemplateRepository extends Mock
    implements GraphicTemplateRepository {}

class MockDraftRepository extends Mock implements DraftRepository {}

class MockSignatureRepository extends Mock implements SignatureRepository {}

class MockStudioGraphicExporter extends Mock implements StudioGraphicExporter {}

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
  late MockDraftRepository draftRepository;
  late MockSignatureRepository signatureRepository;
  late MockStudioGraphicExporter exporter;

  @override
  void setUpEach() {
    registerFallbackValue(
      GraphicSpec(
        template: const TemplateStyle(
          layout: TemplateLayout.classic,
          paper: Color(0xFF051B50),
          ink: Color(0xFFFFFFFF),
          accent: Color(0xFFE5231F),
          font: GraphicFont.sans,
          titleSize: 68,
        ),
        data: const ListingData(),
        brand: const AgentBrand(),
        settings: const GraphicSettings(),
        photo: graphicImage(demoPropertyPhoto),
      ),
    );
    registerFallbackValue(GraphicExportFormat.png);
    registerFallbackValue(DraftFormat.vertical);
    registerFallbackValue(DraftKind.property);
    registerFallbackValue(const PropertySubject());
    registerFallbackValue(const DraftLayout());
    registerFallbackValue(const DraftSignature());
    registerFallbackValue(Uint8List(0));
    registerFallbackValue(
      const Draft(
        id: 'fallback',
        caption: '',
        format: DraftFormat.vertical,
        subject: PropertySubject(),
      ),
    );
    connectivity = MockConnectivityService();
    importRepository = MockListingImportRepository();
    templateRepository = MockGraphicTemplateRepository();
    draftRepository = MockDraftRepository();
    signatureRepository = MockSignatureRepository();
    exporter = MockStudioGraphicExporter();
    when(() => exporter.exportAndSave(any(), any())).thenAnswer((_) async => true);
    when(() => exporter.checkText(any())).thenAnswer((_) async => null);
    when(() => exporter.render(any(), any(), jpgQuality: any(named: 'jpgQuality')))
        .thenAnswer((_) async => Uint8List.fromList([1, 2, 3]));
    when(
      () => draftRepository.create(
        image: any(named: 'image'),
        caption: any(named: 'caption'),
        format: any(named: 'format'),
        channels: any(named: 'channels'),
        placement: any(named: 'placement'),
        subject: any(named: 'subject'),
        layout: any(named: 'layout'),
        signature: any(named: 'signature'),
      ),
    ).thenAnswer(
      (_) async => const Success(
        Draft(
          id: 'draft-1',
          caption: 'Villa indipendente',
          format: DraftFormat.vertical,
          subject: PropertySubject(),
        ),
      ),
    );
    when(() => draftRepository.update(any()))
        .thenAnswer((_) async => const Success(null));
    when(() => draftRepository.watchAll())
        .thenAnswer((_) => const Stream.empty());
    when(() => signatureRepository.watch(any()))
        .thenAnswer((_) => const Stream.empty());
    when(() => signatureRepository.save(any(), any()))
        .thenAnswer((_) async => const Success(null));
    when(() => templateRepository.getTemplates())
        .thenAnswer((_) async => const Success([_firma, _classico]));
    when(() => connectivity.hasConnection()).thenAnswer((_) async => true);
    when(() => importRepository.importFromUrl(any())).thenAnswer(
      (_) async => Success(
        ImportedListing(
          sourceUrl: 'https://platinum.remax.it/vendita-villa-singola/san-giovanni-la-punta/centro-30721228-354',
          title: 'Villa Singola',
          contract: ListingContract.sale,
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
  StudioViewModel createViewModel() => StudioViewModel(
    connectivity,
    importRepository,
    templateRepository,
    draftRepository,
    signatureRepository,
    exporter,
  );

  @override
  void tests() {
    test('InitStudio lascia lo stato senza errori e senza loader', () async {
      await pump();

      expect(vm.state.isLoading, isFalse);
      expect(vm.state.error, isNull);
    });

    test('InitStudio carica la firma salvata da SignatureRepository', () async {
      const saved = DraftSignature(
        name: 'Giulia Verdi',
        role: 'Team Leader',
        contact: 'giulia@casacrew.it',
      );
      when(() => signatureRepository.watch(DraftKind.property))
          .thenAnswer((_) => Stream.value(const Success(saved)));

      await pump();

      expect(vm.state.data?.draft.signature, saved);
    });

    test('StudioSignatureChanged e StudioSaveDraftRequested non sovrascrivono la firma globale',
        () async {
      await pump();

      vm.dispatch(const StudioCoverPhotoSelected('https://cdn.remax.it/foto1.jpg'));
      vm.dispatch(const StudioSignatureChanged(brandName: 'Nuovo Nome'));
      await pump();

      verifyNever(() => signatureRepository.save(any(), any()));

      vm.dispatch(const StudioSaveDraftRequested(caption: 'Test'));
      await pump();

      verifyNever(() => signatureRepository.save(any(), any()));
      verify(
        () => draftRepository.create(
          image: any(named: 'image'),
          caption: any(named: 'caption'),
          format: any(named: 'format'),
          channels: any(named: 'channels'),
          placement: any(named: 'placement'),
          subject: any(named: 'subject'),
          layout: any(named: 'layout'),
          signature: any(
            named: 'signature',
            that: predicate<DraftSignature>((s) => s.name == 'Nuovo Nome'),
          ),
        ),
      ).called(1);
    });

    test('InitStudio con bozza esistente preserva la firma salvata nella bozza',
        () async {
      const globalSaved = DraftSignature(
        name: 'Firma Globale',
        portraitUrl: '/tmp/cache/portrait.jpg',
        logoUrl: '/tmp/cache/logo.png',
      );
      const draftCustom = DraftSignature(
        name: 'Firma Bozza',
        portraitUrl: '__profile__',
        logoUrl: '__profile__',
      );
      when(() => signatureRepository.watch(DraftKind.property))
          .thenAnswer((_) => Stream.value(const Success(globalSaved)));
      await pump();

      const existing = Draft(
        id: 'draft-custom',
        caption: 'Bozza',
        format: DraftFormat.vertical,
        subject: PropertySubject(
          title: 'Attico',
          city: 'Catania',
          coverImageUrl: 'https://cdn.remax.it/foto1.jpg',
        ),
        signature: draftCustom,
      );
      vm.dispatch(const InitStudio(draft: existing));
      await pump();

      expect(vm.state.data?.draft.signature.name, 'Firma Bozza');
      expect(
        vm.state.data?.draft.signature.portraitUrl,
        '/tmp/cache/portrait.jpg',
      );
      expect(vm.state.data?.draft.signature.logoUrl, '/tmp/cache/logo.png');
    });

    test('bozza esistente aperta: il ritratto nuovo del Profilo arriva, il nome personalizzato resta',
        () async {
      const before = DraftSignature(
        name: 'Firma Globale',
        portraitUrl: '/tmp/cache/portrait.jpg',
      );
      const after = DraftSignature(
        name: 'Firma Globale',
        portraitUrl: '/tmp/picked/portrait_nuovo.jpg',
      );
      final controller = StreamController<Result<DraftSignature?>>.broadcast();
      when(() => signatureRepository.watch(DraftKind.property))
          .thenAnswer((_) => controller.stream);
      await pump();
      controller.add(const Success(before));
      await pump();

      const existing = Draft(
        id: 'draft-profilo',
        caption: 'Bozza',
        format: DraftFormat.vertical,
        subject: PropertySubject(title: 'Attico'),
        signature: DraftSignature(
          name: 'Firma Bozza',
          portraitUrl: '__profile__',
        ),
      );
      vm.dispatch(const InitStudio(draft: existing));
      await pump();
      expect(vm.state.data?.draft.signature.portraitUrl, '/tmp/cache/portrait.jpg');

      controller.add(const Success(after));
      await pump();

      expect(
        vm.state.data?.draft.signature.portraitUrl,
        '/tmp/picked/portrait_nuovo.jpg',
      );
      expect(vm.state.data?.draft.signature.name, 'Firma Bozza');
      await controller.close();
    });

    test('bozza esistente aperta: un ritratto messo a mano sulla bozza non cambia col Profilo',
        () async {
      const before = DraftSignature(
        name: 'Firma Globale',
        portraitUrl: '/tmp/cache/portrait.jpg',
      );
      const after = DraftSignature(
        name: 'Firma Globale',
        portraitUrl: '/tmp/picked/portrait_nuovo.jpg',
      );
      final controller = StreamController<Result<DraftSignature?>>.broadcast();
      when(() => signatureRepository.watch(DraftKind.property))
          .thenAnswer((_) => controller.stream);
      await pump();
      controller.add(const Success(before));
      await pump();

      const existing = Draft(
        id: 'draft-custom-ritratto',
        caption: 'Bozza',
        format: DraftFormat.vertical,
        subject: PropertySubject(title: 'Attico'),
        signature: DraftSignature(
          name: 'Firma Bozza',
          portraitUrl: 'https://cdn.example.com/ritratto_bozza.jpg',
        ),
      );
      vm.dispatch(const InitStudio(draft: existing));
      await pump();

      controller.add(const Success(after));
      await pump();

      expect(
        vm.state.data?.draft.signature.portraitUrl,
        'https://cdn.example.com/ritratto_bozza.jpg',
      );
      await controller.close();
    });

    test('StudioSaveDraftRequested salva marker __profile__ invece dei path locali e rispetta la rimozione al Riprendi',
        () async {
      const globalSaved = DraftSignature(
        name: 'Firma Globale',
        portraitUrl: '/tmp/cache/portrait.jpg',
        logoUrl: '/tmp/cache/logo.png',
      );
      when(() => signatureRepository.watch(DraftKind.property))
          .thenAnswer((_) => Stream.value(const Success(globalSaved)));
      await pump();

      vm.dispatch(const StudioCoverPhotoSelected('https://cdn.remax.it/foto1.jpg'));
      vm.dispatch(const StudioSignatureChanged(brandName: 'Solo Testo'));
      vm.dispatch(const StudioPortraitRemoved());
      vm.dispatch(const StudioLogoRemoved());
      vm.dispatch(const StudioSaveDraftRequested(caption: 'Test'));
      await pump();

      final savedSig = verify(
        () => draftRepository.create(
          image: any(named: 'image'),
          caption: any(named: 'caption'),
          format: any(named: 'format'),
          channels: any(named: 'channels'),
          placement: any(named: 'placement'),
          subject: any(named: 'subject'),
          layout: any(named: 'layout'),
          signature: captureAny(named: 'signature'),
        ),
      ).captured.single as DraftSignature;

      expect(savedSig.name, 'Solo Testo');
      expect(savedSig.portraitUrl, isNull);
      expect(savedSig.logoUrl, isNull);

      final resumed = Draft(
        id: 'draft-no-media',
        caption: 'Test',
        format: DraftFormat.vertical,
        subject: const PropertySubject(
          title: 'Attico',
          city: 'Catania',
          coverImageUrl: 'https://cdn.remax.it/foto1.jpg',
        ),
        signature: savedSig,
      );
      vm.dispatch(InitStudio(draft: resumed));
      await pump();

      expect(vm.state.data?.draft.signature.name, 'Solo Testo');
      expect(vm.state.data?.draft.signature.portraitUrl, isNull);
      expect(vm.state.data?.draft.signature.logoUrl, isNull);
    });

    test('bozza salvata con la firma del Profilo: riaperta dopo un cambio di Profilo mostra la firma nuova',
        () async {
      const before = DraftSignature(
        name: 'Mario Rossi',
        role: 'Consulente',
        contact: 'mario@casacrew.it',
      );
      const after = DraftSignature(
        name: 'Mario Rossi',
        role: 'Team Leader',
        contact: 'mario.rossi@casacrew.it',
      );
      final controller = StreamController<Result<DraftSignature?>>.broadcast();
      when(() => signatureRepository.watch(DraftKind.property))
          .thenAnswer((_) => controller.stream);
      await pump();
      controller.add(const Success(before));
      await pump();

      vm.dispatch(const StudioCoverPhotoSelected('https://cdn.remax.it/foto1.jpg'));
      // Contatto scritto a mano solo per questa bozza.
      vm.dispatch(const StudioSignatureChanged(brandContact: '333 1234567'));
      vm.dispatch(const StudioSaveDraftRequested(caption: 'Test'));
      await pump();

      final savedSig = verify(
        () => draftRepository.create(
          image: any(named: 'image'),
          caption: any(named: 'caption'),
          format: any(named: 'format'),
          channels: any(named: 'channels'),
          placement: any(named: 'placement'),
          subject: any(named: 'subject'),
          layout: any(named: 'layout'),
          signature: captureAny(named: 'signature'),
        ),
      ).captured.single as DraftSignature;
      expect(savedSig.name, '__profile__');
      expect(savedSig.role, '__profile__');
      expect(savedSig.contact, '333 1234567');

      // Il Profilo cambia, poi la bozza si riapre.
      controller.add(const Success(after));
      await pump();
      vm.dispatch(
        InitStudio(
          draft: Draft(
            id: 'draft-firma',
            caption: 'Test',
            format: DraftFormat.vertical,
            subject: const PropertySubject(title: 'Attico'),
            signature: savedSig,
          ),
        ),
      );
      await pump();

      final sig = vm.state.data?.draft.signature;
      expect(sig?.name, 'Mario Rossi');
      expect(sig?.role, 'Team Leader');
      expect(sig?.contact, '333 1234567');
      await controller.close();
    });

    test('firma tolta dal Profilo: la bozza aperta perde il ritratto del Profilo, il nome scritto a mano resta',
        () async {
      const before = DraftSignature(portraitUrl: '/tmp/cache/portrait.jpg');
      final controller = StreamController<Result<DraftSignature?>>.broadcast();
      when(() => signatureRepository.watch(DraftKind.property))
          .thenAnswer((_) => controller.stream);
      await pump();
      controller.add(const Success(before));
      await pump();

      vm.dispatch(
        const InitStudio(
          draft: Draft(
            id: 'draft-senza-firma',
            caption: 'Bozza',
            format: DraftFormat.vertical,
            subject: PropertySubject(title: 'Attico'),
            signature: DraftSignature(
              name: 'Scritto a mano',
              portraitUrl: '__profile__',
            ),
          ),
        ),
      );
      await pump();
      expect(vm.state.data?.draft.signature.portraitUrl, '/tmp/cache/portrait.jpg');

      // Nel Profilo non resta nessuna firma.
      controller.add(const Success(null));
      await pump();

      expect(vm.state.data?.draft.signature.portraitUrl, isNull);
      expect(vm.state.data?.draft.signature.name, 'Scritto a mano');
      expect(vm.state.data?.hasSavedSignature, isFalse);
      await controller.close();
    });

    test('StudioDemoDataRequested mantiene la firma salvata se esiste', () async {
      const saved = DraftSignature(
        name: 'Giulia Verdi',
        role: 'Team Leader',
        contact: 'giulia@casacrew.it',
      );
      when(() => signatureRepository.watch(DraftKind.property))
          .thenAnswer((_) => Stream.value(const Success(saved)));

      await pump();
      vm.dispatch(const StudioDemoDataRequested());
      await pump();

      expect(vm.state.data?.draft.signature, saved);
    });

    test('StudioSignatureSynced non sovrascrive le modifiche locali non ancora salvate',
        () async {
      const saved = DraftSignature(
        name: 'Giulia Verdi',
        role: 'Team Leader',
        contact: 'giulia@casacrew.it',
      );
      final controller = StreamController<Result<DraftSignature?>>.broadcast();
      when(() => signatureRepository.watch(DraftKind.property))
          .thenAnswer((_) => controller.stream);

      await pump();
      controller.add(const Success(saved));
      await pump();
      expect(vm.state.data?.draft.signature, saved);

      // L'utente modifica il ritratto in memoria senza aver ancora salvato
      vm.dispatch(const StudioSignatureChanged(portraitUrl: '/tmp/new_portrait.png'));
      await pump();

      // Un nuovo evento dallo stream (es. syncNow su onResume del file picker)
      // non deve ripristinare la firma precedente.
      controller.add(const Success(saved));
      await pump();

      expect(vm.state.data?.draft.signature.portraitUrl, '/tmp/new_portrait.png');
      await controller.close();
    });

    test('StudioDemoDataRequested ripristina i dati immobile demo senza demoSignature',
        () async {
      await pump();
      vm.dispatch(const StudioSignatureChanged(brandName: 'Temporaneo'));
      await pump();

      vm.dispatch(const StudioDemoDataRequested());
      await pump();

      expect(
        vm.state.data?.draft.signature,
        const DraftSignature(name: 'Temporaneo'),
      );
      expect(vm.state.data?.hasSavedSignature, isFalse);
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
          contract: ListingContract.rent,
          pricePeriod: PricePeriod.month,
        ),
      );
      await pump();

      expect(vm.state.data?.contract, ListingContract.rent);
      expect(vm.state.data?.pricePeriod, PricePeriod.month);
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
          graphicFormat: GraphicFormat.square,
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
      expect(vm.state.data?.graphicFormat, GraphicFormat.square);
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
    });

    test('la firma di partenza di Grafiche è vuota finché non esiste una firma salvata', () async {
      await pump();

      expect(vm.state.data?.draft.signature, const DraftSignature());
      expect(vm.state.data?.hasSavedSignature, isFalse);
    });

    test('l\'altra versione del logo Platinum cambia logo e sfondo', () async {
      await pump();

      vm.dispatch(const StudioOtherPlatinumLogoRequested());
      await pump();
      expect(vm.state.data?.logoUrl, demoPlatinumLogoLight);
      expect(vm.state.data?.logoOnDark, isTrue);

      vm.dispatch(const StudioOtherPlatinumLogoRequested());
      await pump();
      expect(vm.state.data?.logoUrl, demoPlatinumLogoDark);
      expect(vm.state.data?.logoOnDark, isFalse);
    });

    test('StudioPrepareSocialPostRequested salva la bozza e naviga a DraftDetail',
        () async {
      await pump();

      final emitted = <Object?>[];
      final sub = vm.uiEvents.listen(emitted.add);
      addTearDown(sub.cancel);

      vm.dispatch(const StudioCoverPhotoSelected('https://cdn.remax.it/foto1.jpg'));
      vm.dispatch(
        const StudioPrepareSocialPostRequested(caption: 'Caption social'),
      );
      await pump();

      final nav = emitted.whereType<NavigationEffect>().single;
      expect(nav.node, HomeRoutingModule.draftDetailNode);
      expect(nav.extra, isA<StudioDraftArgs>());

      vm.dispatch(const StudioCopyPostDataRequested());
      await pump();

      expect(emitted.whereType<CopyPostDataToClipboardEffect>(), hasLength(1));
    });

    test('StudioExportFormatChanged e StudioExportRequested esportano dal ViewModel', () async {
      await pump();

      final emitted = <Object?>[];
      final sub = vm.uiEvents.listen(emitted.add);
      addTearDown(sub.cancel);

      vm.dispatch(const StudioExportFormatChanged(GraphicExportFormat.jpg));
      await pump();
      expect(vm.state.data?.exportFormat, GraphicExportFormat.jpg);

      vm.dispatch(const StudioExportRequested());
      await pump();

      verify(() => exporter.exportAndSave(any(), GraphicExportFormat.jpg)).called(1);
      expect(vm.state.data?.isExporting, isFalse);
      final snack =
          emitted.whereType<MessageEvent>().single.message as ShowSnackBar;
      expect(snack.style, SnackBarStyle.success);
    });

    test('passare ad Affitto da Open House imposta In affitto', () async {
      await pump();

      vm.dispatch(const StudioPostOptionsChanged(postKind: PostKind.openHouse));
      await pump();
      expect(vm.state.data?.postKind, PostKind.openHouse);

      vm.dispatch(const StudioFieldChanged(contract: ListingContract.rent));
      await pump();

      expect(vm.state.data?.contract, ListingContract.rent);
      expect(vm.state.data?.postKind, PostKind.newListing);
    });

    test('StudioExportRequested blocca export se la validazione del post fallisce', () async {
      await pump();

      final emitted = <Object?>[];
      final sub = vm.uiEvents.listen(emitted.add);
      addTearDown(sub.cancel);

      vm.dispatch(const StudioFieldChanged(contract: ListingContract.sale));
      vm.dispatch(const StudioPostOptionsChanged(postKind: PostKind.sold));
      vm.dispatch(const StudioExportRequested());
      await pump();

      verifyNever(() => exporter.exportAndSave(any(), any()));
      expect(
        (emitted.whereType<MessageEvent>().last.message as ShowSnackBar).style,
        SnackBarStyle.warning,
      );

      vm.dispatch(const StudioPostOptionsChanged(postKind: PostKind.openHouse));
      vm.dispatch(const StudioExportRequested());
      await pump();

      verifyNever(() => exporter.exportAndSave(any(), any()));
      expect(
        (emitted.whereType<MessageEvent>().last.message as ShowSnackBar).style,
        SnackBarStyle.warning,
      );
    });

    test('Validazione numeri controlla m², prezzo > 0 e locali/bagni interi', () async {
      await pump();

      final emitted = <Object?>[];
      final sub = vm.uiEvents.listen(emitted.add);
      addTearDown(sub.cancel);

      vm.dispatch(const StudioFieldChanged(sqm: '0', rooms: '2.5', price: '-10'));
      await pump();

      expect(vm.state.data?.isSqmValid, isFalse);
      expect(vm.state.data?.isRoomsValid, isFalse);
      expect(vm.state.data?.isPriceValid, isFalse);
      expect(vm.state.data?.isBathsValid, isTrue);
      expect(vm.state.data?.hasInvalidNumbers, isTrue);

      vm.dispatch(const StudioExportRequested());
      await pump();

      verifyNever(() => exporter.exportAndSave(any(), any()));
      expect(
        (emitted.whereType<MessageEvent>().single.message as ShowSnackBar).style,
        SnackBarStyle.warning,
      );

      vm.dispatch(const StudioFieldChanged(sqm: '120,5', rooms: '4', price: '250000'));
      await pump();
      expect(vm.state.data?.hasInvalidNumbers, isFalse);
    });

    test('Campi Studio rispettano le lunghezze massime', () async {
      await pump();

      vm.dispatch(
        StudioFieldChanged(
          area: 'a' * 150,
          sqm: '1' * 20,
          rooms: '2' * 10,
          baths: '3' * 10,
          price: '4' * 30,
          energyClass: 'E' * 40,
          referenceCode: 'R' * 80,
        ),
      );
      vm.dispatch(
        StudioPostOptionsChanged(postKind: PostKind.sold, soldInDays: '9' * 10),
      );
      vm.dispatch(
        StudioSignatureChanged(
          brandName: 'N' * 80,
          brandRole: 'Q' * 80,
          brandContact: 'C' * 120,
        ),
      );
      await pump();

      final data = vm.state.data!;
      expect(data.area.length, StudioFieldLimits.area);
      expect(data.sqm.length, StudioFieldLimits.sqm);
      expect(data.rooms.length, StudioFieldLimits.rooms);
      expect(data.baths.length, StudioFieldLimits.baths);
      expect(data.price.length, StudioFieldLimits.price);
      expect(data.energyClass.length, StudioFieldLimits.energyClass);
      expect(data.referenceCode.length, StudioFieldLimits.referenceCode);
      expect(data.soldInDays.length, StudioFieldLimits.soldInDays);
      expect(data.brandName.length, StudioFieldLimits.brandName);
      expect(data.brandRole.length, StudioFieldLimits.brandRole);
      expect(data.brandContact.length, StudioFieldLimits.brandContact);
    });

    test('StudioSaveDraftRequested salva la bozza tramite DraftRepository', () async {
      await pump();

      final emitted = <Object?>[];
      final sub = vm.uiEvents.listen(emitted.add);
      addTearDown(sub.cancel);

      vm.dispatch(const StudioCoverPhotoSelected('https://cdn.remax.it/foto1.jpg'));
      vm.dispatch(
        const StudioSaveDraftRequested(
          caption: 'Villa indipendente ad Aci Castello',
          channels: {DraftChannel.instagram},
          placement: SocialPublishType.feed,
        ),
      );
      await pump();

      verify(
        () => draftRepository.create(
          image: any(named: 'image'),
          caption: 'Villa indipendente ad Aci Castello',
          format: DraftFormat.vertical,
          channels: {DraftChannel.instagram},
          placement: SocialPublishType.feed,
          subject: any(named: 'subject'),
          layout: any(named: 'layout'),
          signature: any(named: 'signature'),
        ),
      ).called(1);
      final snack =
          emitted.whereType<MessageEvent>().single.message as ShowSnackBar;
      expect(snack.style, SnackBarStyle.success);
      expect(vm.state.data?.isSavingDraft, isFalse);
      expect(vm.state.data?.isEditingExistingDraft, isTrue);

      vm.dispatch(
        const StudioSaveDraftRequested(
          caption: 'Villa indipendente aggiornata',
          channels: {DraftChannel.instagram},
          placement: SocialPublishType.feed,
        ),
      );
      await pump();

      verify(() => draftRepository.update(any())).called(1);
      expect(vm.state.data?.isEditingExistingDraft, isTrue);
    });

    test('StudioSaveDraftRequested con dati di prova emette warning e non salva', () async {
      await pump();

      final emitted = <Object?>[];
      final sub = vm.uiEvents.listen(emitted.add);
      addTearDown(sub.cancel);

      vm.dispatch(
        const StudioSaveDraftRequested(caption: 'Villa indipendente'),
      );
      await pump();

      verifyNever(
        () => draftRepository.create(
          image: any(named: 'image'),
          caption: any(named: 'caption'),
          format: any(named: 'format'),
          channels: any(named: 'channels'),
          placement: any(named: 'placement'),
          subject: any(named: 'subject'),
          layout: any(named: 'layout'),
          signature: any(named: 'signature'),
        ),
      );
      final event = emitted.whereType<MessageEvent>().single;
      expect(event.message, isA<ShowSnackBar>());
      expect((event.message as ShowSnackBar).style, SnackBarStyle.warning);
    });

    test('StudioSaveDraftRequested non salva se ci sono numeri non validi', () async {
      await pump();

      final emitted = <Object?>[];
      final sub = vm.uiEvents.listen(emitted.add);
      addTearDown(sub.cancel);

      vm.dispatch(const StudioCoverPhotoSelected('https://cdn.remax.it/foto1.jpg'));
      vm.dispatch(const StudioFieldChanged(price: '0'));
      vm.dispatch(
        const StudioSaveDraftRequested(caption: 'Villa indipendente'),
      );
      await pump();

      verifyNever(
        () => draftRepository.create(
          image: any(named: 'image'),
          caption: any(named: 'caption'),
          format: any(named: 'format'),
          channels: any(named: 'channels'),
          placement: any(named: 'placement'),
          subject: any(named: 'subject'),
          layout: any(named: 'layout'),
          signature: any(named: 'signature'),
        ),
      );
      expect(
        (emitted.whereType<MessageEvent>().single.message as ShowSnackBar).style,
        SnackBarStyle.warning,
      );
    });

    test('InitStudio con draft carica la bozza e salva con update', () async {
      await pump();

      const existing = Draft(
        id: 'draft-42',
        caption: 'Vecchia caption',
        format: DraftFormat.square,
        subject: PropertySubject(
          title: 'Attico in centro',
          city: 'Catania',
          price: '310000',
          coverImageUrl: 'https://cdn.remax.it/foto1.jpg',
        ),
      );
      vm.dispatch(const InitStudio(draft: existing));
      await pump();

      expect(vm.state.data?.isEditingExistingDraft, isTrue);
      expect(vm.state.data?.title, 'Attico in centro');
      expect(vm.state.data?.graphicFormat, GraphicFormat.square);

      vm.dispatch(
        const StudioSaveDraftRequested(
          caption: 'Nuova caption',
          channels: {DraftChannel.facebook},
          placement: SocialPublishType.story,
        ),
      );
      await pump();

      // La didascalia della bozza vince su quella composta dai dati.
      final saved =
          verify(() => draftRepository.update(captureAny())).captured.single
              as Draft;
      expect(saved.caption, 'Vecchia caption');
    });

    test(
      'StudioImportRequested dopo una bozza esistente avvia una nuova bozza',
      () async {
        const existing = Draft(
          id: 'draft-42',
          caption: 'Vecchia caption',
          format: DraftFormat.square,
          subject: PropertySubject(
            title: 'Attico in centro',
            city: 'Catania',
            price: '310000',
            coverImageUrl: 'https://cdn.remax.it/foto1.jpg',
          ),
        );
        vm.dispatch(const InitStudio(draft: existing));
        await pump();
        expect(vm.state.data?.isEditingExistingDraft, isTrue);

        vm.dispatch(
          const StudioListingUrlChanged('https://platinum.remax.it/nuovo'),
        );
        vm.dispatch(const StudioImportRequested());
        await pump();

        expect(vm.state.data?.isEditingExistingDraft, isFalse);

        vm.dispatch(
          const StudioSaveDraftRequested(
            caption: 'Nuovo annuncio importato',
            channels: {DraftChannel.instagram},
            placement: SocialPublishType.feed,
          ),
        );
        await pump();

        verify(
          () => draftRepository.create(
            image: any(named: 'image'),
            caption: 'Nuovo annuncio importato',
            format: any(named: 'format'),
            channels: {DraftChannel.instagram},
            placement: SocialPublishType.feed,
            subject: any(named: 'subject'),
            layout: any(named: 'layout'),
            signature: any(named: 'signature'),
          ),
        ).called(1);
        verifyNever(() => draftRepository.update(any()));
      },
    );

    test(
      'StudioDraftArgs(null) su una bozza aperta chiede conferma, poi ripristina i dati dimostrativi',
      () async {
        const existing = Draft(
          id: 'draft-42',
          caption: 'Vecchia caption',
          format: DraftFormat.square,
          subject: PropertySubject(
            title: 'Attico in centro',
            city: 'Catania',
            price: '310000',
            coverImageUrl: 'https://cdn.remax.it/foto1.jpg',
          ),
        );
        vm.onArguments(const StudioDraftArgs(existing));
        await pump();
        expect(vm.state.data?.isEditingExistingDraft, isTrue);
        expect(vm.state.data?.isDemoData, isFalse);

        vm.onArguments(const StudioDraftArgs(null));
        await pump();
        // Prima di perdere la bozza aperta chiede conferma.
        expect(vm.state.data?.isEditingExistingDraft, isTrue);

        vm.dispatch(const StudioOpenConfirmed(null));
        await pump();

        expect(vm.state.data?.isEditingExistingDraft, isFalse);
        expect(vm.state.data?.draft.subject, demoPropertySubject);
      },
    );

    test(
      'watchAll senza il draft aperto azzera draft.id e il salvataggio successivo chiama create',
      () async {
        final controller = StreamController<Result<List<Draft>>>.broadcast();
        addTearDown(controller.close);
        when(() => draftRepository.watchAll())
            .thenAnswer((_) => controller.stream);

        const existing = Draft(
          id: 'draft-42',
          caption: 'Vecchia caption',
          format: DraftFormat.square,
          subject: PropertySubject(
            title: 'Attico in centro',
            city: 'Catania',
            price: '310000',
            coverImageUrl: 'https://cdn.remax.it/foto1.jpg',
          ),
        );
        vm.dispatch(const InitStudio(draft: existing));
        await pump();
        expect(vm.state.data?.isEditingExistingDraft, isTrue);

        controller.add(const Success([]));
        await pump();

        expect(vm.state.data?.isEditingExistingDraft, isFalse);
        expect(vm.state.data?.title, 'Attico in centro');

        vm.dispatch(
          const StudioSaveDraftRequested(
            caption: 'Salvata come nuova',
            channels: {DraftChannel.instagram},
            placement: SocialPublishType.feed,
          ),
        );
        await pump();

        verify(
          () => draftRepository.create(
            image: any(named: 'image'),
            caption: 'Salvata come nuova',
            format: any(named: 'format'),
            channels: {DraftChannel.instagram},
            placement: SocialPublishType.feed,
            subject: any(named: 'subject'),
            layout: any(named: 'layout'),
            signature: any(named: 'signature'),
          ),
        ).called(1);
        verifyNever(() => draftRepository.update(any()));
      },
    );

    test(
      'StudioSaveDraftRequested su update con NotFoundError fa fallback a create',
      () async {
        when(() => draftRepository.update(any()))
            .thenAnswer((_) async => Result.failure(const NotFoundError()));

        const existing = Draft(
          id: 'draft-42',
          caption: 'Vecchia caption',
          format: DraftFormat.square,
          subject: PropertySubject(
            title: 'Attico in centro',
            city: 'Catania',
            price: '310000',
            coverImageUrl: 'https://cdn.remax.it/foto1.jpg',
          ),
        );
        vm.dispatch(const InitStudio(draft: existing));
        await pump();

        final emitted = <Object?>[];
        final sub = vm.uiEvents.listen(emitted.add);
        addTearDown(sub.cancel);

        vm.dispatch(
          const StudioSaveDraftRequested(
            caption: 'Nuova bozza recuperata',
            channels: {DraftChannel.instagram},
            placement: SocialPublishType.feed,
          ),
        );
        await pump();

        verify(() => draftRepository.update(any())).called(1);
        verify(
          () => draftRepository.create(
            image: any(named: 'image'),
            caption: 'Nuova bozza recuperata',
            format: any(named: 'format'),
            channels: {DraftChannel.instagram},
            placement: SocialPublishType.feed,
            subject: any(named: 'subject'),
            layout: any(named: 'layout'),
            signature: any(named: 'signature'),
          ),
        ).called(1);
        expect(vm.state.data?.draft.id, 'draft-1');
        final snack =
            emitted.whereType<MessageEvent>().single.message as ShowSnackBar;
        expect(snack.style, SnackBarStyle.success);
      },
    );

    test(
      'StudioRefreshRequested senza id non chiama refresh',
      () async {
        await pump();
        final completer = Completer<void>();

        vm.dispatch(StudioRefreshRequested(completer: completer));
        await pump();

        expect(completer.isCompleted, isTrue);
        verifyNever(() => draftRepository.refresh());
      },
    );

    test(
      'StudioRefreshRequested con id aggiorna la bozza se cambiata sul server',
      () async {
        const existing = Draft(
          id: 'draft-42',
          caption: 'Vecchia caption',
          format: DraftFormat.square,
          subject: PropertySubject(
            title: 'Attico in centro',
            city: 'Catania',
            price: '310000',
            coverImageUrl: 'https://cdn.remax.it/foto1.jpg',
          ),
        );
        const updatedFromServer = Draft(
          id: 'draft-42',
          caption: 'Caption aggiornata',
          format: DraftFormat.story,
          subject: PropertySubject(
            title: 'Attico panoramico',
            city: 'Catania',
            price: '330000',
            coverImageUrl: 'https://cdn.remax.it/foto1.jpg',
          ),
        );
        when(() => draftRepository.refresh())
            .thenAnswer((_) async => const Success(null));
        when(() => draftRepository.watchAll()).thenAnswer(
          (_) => Stream.value(const Success([updatedFromServer])),
        );

        vm.dispatch(const InitStudio(draft: existing));
        await pump();

        final completer = Completer<void>();
        vm.dispatch(StudioRefreshRequested(completer: completer));
        await pump();

        expect(completer.isCompleted, isTrue);
        verify(() => draftRepository.refresh()).called(1);
        expect(vm.state.data?.title, 'Attico panoramico');
        expect(vm.state.data?.price, '330000');
        expect(vm.state.data?.graphicFormat, GraphicFormat.story);
      },
    );

    test('StudioExportRequested con testo troppo lungo non esporta', () async {
      when(() => exporter.checkText(any()))
          .thenAnswer((_) async => GraphicOverflow.title);
      await pump();

      final emitted = <Object?>[];
      final sub = vm.uiEvents.listen(emitted.add);
      addTearDown(sub.cancel);

      vm.dispatch(const StudioExportRequested());
      await pump();

      verifyNever(() => exporter.exportAndSave(any(), any()));
      final snack =
          emitted.whereType<MessageEvent>().single.message as ShowSnackBar;
      expect(snack.style, SnackBarStyle.warning);
    });

    test('StudioExportRequested senza font del template non esporta', () async {
      when(() => exporter.checkText(any()))
          .thenThrow(const GraphicFontUnavailable(GraphicFont.sans));
      await pump();

      final emitted = <Object?>[];
      final sub = vm.uiEvents.listen(emitted.add);
      addTearDown(sub.cancel);

      vm.dispatch(const StudioExportRequested());
      await pump();

      verifyNever(() => exporter.exportAndSave(any(), any()));
      final snack =
          emitted.whereType<MessageEvent>().single.message as ShowSnackBar;
      expect(snack.style, SnackBarStyle.error);
    });

    group('aprire da Bozze', () {
      const other = Draft(
        id: 'draft-99',
        caption: 'Altra bozza',
        format: DraftFormat.vertical,
        subject: PropertySubject(
          title: 'Attico',
          city: 'Catania',
          coverImageUrl: 'https://cdn.remax.it/attico.jpg',
        ),
      );

      List<Object?> listen() {
        final emitted = <Object?>[];
        final sub = vm.uiEvents.listen(emitted.add);
        addTearDown(sub.cancel);
        return emitted;
      }

      test('con i dati di prova apre subito, senza chiedere', () async {
        await pump();
        final emitted = listen();

        vm.onArguments(const StudioDraftArgs(other));
        await pump();

        expect(emitted.whereType<ConfirmReplaceWorkEffect>(), isEmpty);
        expect(vm.state.data?.draft.id, 'draft-99');
      });

      test('con un lavoro in corso chiede conferma e non sostituisce', () async {
        await pump();
        vm.dispatch(const StudioCoverPhotoSelected('/tmp/casa.jpg'));
        vm.dispatch(const StudioFieldChanged(title: 'Il mio lavoro'));
        await pump();
        final emitted = listen();

        vm.onArguments(const StudioDraftArgs(other));
        await pump();

        expect(emitted.whereType<ConfirmReplaceWorkEffect>().single.draft, other);
        expect(vm.state.data?.title, 'Il mio lavoro');
      });

      test('confermando si apre la bozza', () async {
        await pump();
        vm.dispatch(const StudioCoverPhotoSelected('/tmp/casa.jpg'));
        await pump();

        vm.dispatch(const StudioOpenConfirmed(other));
        await pump();

        expect(vm.state.data?.draft.id, 'draft-99');
        expect(vm.state.data?.title, 'Attico');
      });

      test('nuova grafica con un lavoro in corso chiede conferma', () async {
        await pump();
        vm.dispatch(const StudioCoverPhotoSelected('/tmp/casa.jpg'));
        await pump();
        final emitted = listen();

        vm.onArguments(const StudioDraftArgs());
        await pump();

        expect(emitted.whereType<ConfirmReplaceWorkEffect>().single.draft, isNull);
        expect(vm.state.data?.coverImageUrl, '/tmp/casa.jpg');
      });

      test('riaprire la stessa bozza non chiede conferma', () async {
        await pump();
        vm.dispatch(const StudioOpenConfirmed(other));
        await pump();
        final emitted = listen();

        vm.onArguments(const StudioDraftArgs(other));
        await pump();

        expect(emitted.whereType<ConfirmReplaceWorkEffect>(), isEmpty);
      });
    });

    test('StudioExportRequested usa il formato scelto nel pannello Scarica', () async {
      await pump();

      vm.dispatch(
        const StudioExportRequested(format: GraphicExportFormat.jpg),
      );
      await pump();

      verify(() => exporter.exportAndSave(any(), GraphicExportFormat.jpg))
          .called(1);
      // Lo stato non cambia: la scelta vale solo per questo download.
      expect(vm.state.data?.exportFormat, GraphicExportFormat.png);
    });

    test('Prova con Carla: dati della vecchia app senza sovrascrivere la firma', () async {
      await pump();
      vm.dispatch(const StudioSignatureChanged(brandName: 'Giulia Bianchi'));
      await pump();

      vm.dispatch(const StudioDemoDataRequested());
      await pump();

      expect(vm.state.data?.title, 'Una terrazza sul mare');
      expect(vm.state.data?.city, 'Aci Castello');
      expect(vm.state.data?.area, 'Catania');
      expect(vm.state.data?.price, '285000');
      expect(vm.state.data?.sqm, '125');
      expect(vm.state.data?.rooms, '4');
      expect(vm.state.data?.brandName, 'Giulia Bianchi');
    });

    test('Le mie bozze social porta al tab Bozze', () async {
      await pump();
      final emitted = <Object?>[];
      final sub = vm.uiEvents.listen(emitted.add);
      addTearDown(sub.cancel);

      vm.dispatch(const StudioOpenDraftsRequested());
      await pump();

      expect(
        emitted.whereType<NavigationEffect>().single.node,
        HomeRoutingModule.draftNode,
      );
    });

    test('StudioDraftArgs.copyWithQuery estrae URL condiviso dal testo', () {
      const args = StudioDraftArgs();
      final parsed = args.copyWithQuery(const {
        'text': 'Guarda questo annuncio https://www.remax.it/immobile/123.',
      });
      expect(parsed.importUrl, 'https://www.remax.it/immobile/123');
      expect(parsed.draft, isNull);

      final unsupported = args.copyWithQuery(const {
        'url': 'https://example.com/immobile/123',
      });
      expect(unsupported.importUrl, isNull);
    });

    test('link condiviso con dati demo importa subito in Studio', () async {
      await pump();

      vm.onArguments(
        const StudioDraftArgs(null, 'https://www.remax.it/immobile/123'),
      );
      await pump();

      verify(
        () => importRepository.importFromUrl(
          'https://www.remax.it/immobile/123',
        ),
      ).called(1);
    });

    test('link condiviso con lavoro in corso chiede conferma e poi importa', () async {
      await pump();
      vm.dispatch(const StudioCoverPhotoSelected('/tmp/mia-foto.jpg'));
      vm.dispatch(const StudioFieldChanged(title: 'Mia casa'));
      await pump();

      final emitted = <Object?>[];
      final sub = vm.uiEvents.listen(emitted.add);
      addTearDown(sub.cancel);

      vm.onArguments(
        const StudioDraftArgs(null, 'https://www.remax.it/immobile/456'),
      );
      await pump();

      final confirm = emitted.whereType<ConfirmReplaceWorkEffect>().single;
      expect(confirm.importUrl, 'https://www.remax.it/immobile/456');
      verifyNever(() => importRepository.importFromUrl(any()));

      vm.dispatch(
        StudioOpenConfirmed(confirm.draft, importUrl: confirm.importUrl),
      );
      await pump();

      verify(
        () => importRepository.importFromUrl(
          'https://www.remax.it/immobile/456',
        ),
      ).called(1);
    });
  }
}

void main() => StudioViewModelTest().run();
