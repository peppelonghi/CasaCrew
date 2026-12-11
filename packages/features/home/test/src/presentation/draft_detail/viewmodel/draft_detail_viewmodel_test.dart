import 'dart:typed_data';

import 'package:casacrew_core/casacrew_core.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_graphics/casacrew_graphics.dart';
import 'package:casacrew_home/src/presentation/draft_detail/event/draft_detail_event.dart';
import 'package:casacrew_home/src/presentation/draft_detail/viewmodel/draft_detail_viewmodel.dart';
import 'package:casacrew_home/src/presentation/studio_shared/studio_graphic_exporter.dart';
import 'package:casacrew_home/src/routing/home_routing_module.dart';
import 'package:casacrew_navigation/casacrew_navigation.dart';
import 'package:casacrew_test_utils/casacrew_test_utils.dart';

class MockDraftRepository extends Mock implements DraftRepository {}

class MockConnectivityService extends Mock implements ConnectivityService {}

class MockCaptionWriter extends Mock implements CaptionWriter {}

class MockCrewRepository extends Mock implements CrewRepository {}

class MockStudioGraphicExporter extends Mock
    implements StudioGraphicExporter {}

class DraftDetailViewModelTest extends ViewModelTest<DraftDetailViewModel> {
  late MockDraftRepository draftRepository;
  late MockConnectivityService connectivity;
  late MockStudioGraphicExporter exporter;
  late MockCaptionWriter captionWriter;
  late MockCrewRepository crewRepository;

  static final _sampleDraft = Draft(
    id: 'draft-1',
    caption: 'Testo iniziale',
    format: DraftFormat.square,
    subject: const TopicSubject(title: 'Consigli'),
    channels: const {DraftChannel.instagram},
    placement: SocialPublishType.feed,
    image: Uint8List.fromList([1, 2, 3]),
  );

  @override
  void setUpEach() {
    draftRepository = MockDraftRepository();
    connectivity = MockConnectivityService();
    exporter = MockStudioGraphicExporter();
    captionWriter = MockCaptionWriter();
    crewRepository = MockCrewRepository();
    registerFallbackValue(Character.empathetic);
    when(() => crewRepository.watchAll()).thenAnswer(
      (_) => Stream.value(
        const Success([
          CrewMember(
            role: CrewRole.marketing,
            name: 'Mia',
            character: Character.brilliant,
          ),
        ]),
      ),
    );
    registerFallbackValue(_sampleDraft);
    registerFallbackValue(Uint8List(0));
    registerFallbackValue(GraphicExportFormat.jpg);
    when(() => connectivity.hasConnection()).thenAnswer((_) async => true);
    when(() => draftRepository.update(any()))
        .thenAnswer((_) async => const Success(null));
    when(() => draftRepository.delete(any()))
        .thenAnswer((_) async => const Success(null));
    when(
      () => exporter.saveBytes(
        fileName: any(named: 'fileName'),
        bytes: any(named: 'bytes'),
        format: any(named: 'format'),
      ),
    ).thenAnswer((_) async => true);
  }

  @override
  DraftDetailViewModel createViewModel() =>
      DraftDetailViewModel(
        connectivity,
        draftRepository,
        exporter,
        captionWriter,
        crewRepository,
      );

  @override
  void tests() {
    test('InitDraftDetail carica bozza, canali e mostra avviso storia se formato non è storia', () async {
      vm.dispatch(InitDraftDetail(_sampleDraft));
      await pump();

      expect(vm.state.data?.draft, _sampleDraft);
      expect(vm.state.data?.caption, 'Testo iniziale');
      expect(vm.state.data?.showStoryWarning, isFalse);

      vm.dispatch(const DraftDetailPlacementChanged(SocialPublishType.story));
      await pump();

      expect(vm.state.data?.showStoryWarning, isTrue);
    });

    test('DraftDetailSaveRequested aggiorna la bozza ed emette snackbar di successo', () async {
      vm.dispatch(InitDraftDetail(_sampleDraft));
      await pump();

      final emitted = <Object?>[];
      final sub = vm.uiEvents.listen(emitted.add);
      addTearDown(sub.cancel);

      vm.dispatch(const DraftDetailChannelToggled(DraftChannel.facebook));
      vm.dispatch(const DraftDetailCaptionChanged('Nuova didascalia'));
      vm.dispatch(const DraftDetailSaveRequested());
      await pump();

      verify(() => draftRepository.update(any())).called(1);
      final snack =
          emitted.whereType<MessageEvent>().single.message as ShowSnackBar;
      expect(snack.style, SnackBarStyle.success);
    });

    test('DraftDetailDeleteRequested elimina la bozza e torna indietro', () async {
      vm.dispatch(InitDraftDetail(_sampleDraft));
      await pump();

      final emitted = <Object?>[];
      final sub = vm.uiEvents.listen(emitted.add);
      addTearDown(sub.cancel);

      vm.dispatch(const DraftDetailDeleteRequested());
      await pump();

      verify(() => draftRepository.delete('draft-1')).called(1);
      expect(emitted.whereType<NavigationEffect>(), hasLength(1));
    });

    test('DraftDetailDownloadRequested salva JPEG come .jpg e PNG come .png', () async {
      vm.dispatch(InitDraftDetail(_sampleDraft));
      await pump();

      vm.dispatch(const DraftDetailDownloadRequested());
      await pump();

      verify(
        () => exporter.saveBytes(
          fileName: 'casacrew_bozza_draft-1.jpg',
          bytes: _sampleDraft.image!,
          format: GraphicExportFormat.jpg,
        ),
      ).called(1);

      final pngDraft = _sampleDraft.copyWith(
        image: Uint8List.fromList([0x89, 0x50, 0x4E, 0x47, 0x0D]),
      );
      vm.dispatch(InitDraftDetail(pngDraft));
      await pump();
      vm.dispatch(const DraftDetailDownloadRequested());
      await pump();

      verify(
        () => exporter.saveBytes(
          fileName: 'casacrew_bozza_draft-1.png',
          bytes: pngDraft.image!,
          format: GraphicExportFormat.png,
        ),
      ).called(1);
    });

    test('DraftDetailEditGraphicRequested naviga a Studio o Contenuti social con la bozza', () async {
      vm.dispatch(InitDraftDetail(_sampleDraft));
      await pump();

      final emitted = <Object?>[];
      final sub = vm.uiEvents.listen(emitted.add);
      addTearDown(sub.cancel);

      vm.dispatch(const DraftDetailEditGraphicRequested());
      await pump();

      final nav = emitted.whereType<NavigationEffect>().single;
      expect(nav.type, NavigationType.go);
      expect(nav.node, HomeRoutingModule.postNode);
      expect((nav.extra as StudioDraftArgs).draft, _sampleDraft);

      const propertyDraft = Draft(
        id: 'draft-2',
        caption: 'Immobile',
        format: DraftFormat.square,
        subject: PropertySubject(title: 'Attico'),
      );
      vm.dispatch(const InitDraftDetail(propertyDraft));
      await pump();
      vm.dispatch(const DraftDetailEditGraphicRequested());
      await pump();

      final nav2 = emitted.whereType<NavigationEffect>().last;
      expect(nav2.type, NavigationType.go);
      expect(nav2.node, HomeRoutingModule.studioNode);
      expect((nav2.extra as StudioDraftArgs).draft, propertyDraft);
    });

    final propertyDraft = _sampleDraft.copyWith(
      subject: const PropertySubject(title: 'Trilocale'),
    );

    test('Crea con l\'AI: tono del Marketing e avviso se c\'è già una didascalia', () async {
      vm.dispatch(InitDraftDetail(propertyDraft));
      await pump();
      final effects = <Object?>[];
      final sub = vm.uiEvents.listen(effects.add);
      addTearDown(sub.cancel);
      vm.dispatch(const DraftDetailWriteCaptionOpened());
      await pump();
      final effect = effects.whereType<ShowWriteCaptionEffect>().single;
      expect(effect.tone, Character.brilliant);
      expect(effect.replacesCaption, isTrue);
    });

    test('Crea con l\'AI: la didascalia scritta finisce nel campo', () async {
      when(() => captionWriter.write(any(), any()))
          .thenAnswer((_) async => const Success('Nuova didascalia'));
      vm.dispatch(InitDraftDetail(propertyDraft));
      await pump();
      vm.dispatch(const DraftDetailWriteCaptionRequested(Character.brilliant));
      await pump();
      expect(vm.state.data?.caption, 'Nuova didascalia');
      expect(vm.state.data?.isWritingCaption, isFalse);
      verify(() => captionWriter.write(propertyDraft, Character.brilliant)).called(1);
    });

    test('Crea con l\'AI: non disponibile per i post su un argomento', () async {
      vm.dispatch(InitDraftDetail(_sampleDraft));
      await pump();
      expect(vm.state.data?.showWriteCaption, isFalse);
      vm.dispatch(const DraftDetailWriteCaptionRequested(Character.brilliant));
      await pump();
      verifyNever(() => captionWriter.write(any(), any()));
      expect(vm.state.data?.caption, 'Testo iniziale');
    });
  }
}

void main() => DraftDetailViewModelTest().run();
