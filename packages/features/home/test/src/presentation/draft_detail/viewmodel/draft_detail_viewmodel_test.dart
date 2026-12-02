import 'dart:typed_data';

import 'package:casacrew_core/casacrew_core.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_home/src/presentation/draft_detail/event/draft_detail_event.dart';
import 'package:casacrew_home/src/presentation/draft_detail/viewmodel/draft_detail_viewmodel.dart';
import 'package:casacrew_home/src/presentation/studio_shared/studio_graphic_exporter.dart';
import 'package:casacrew_navigation/casacrew_navigation.dart';
import 'package:casacrew_test_utils/casacrew_test_utils.dart';

class MockDraftRepository extends Mock implements DraftRepository {}

class MockConnectivityService extends Mock implements ConnectivityService {}

class MockStudioGraphicExporter extends Mock
    implements StudioGraphicExporter {}

class DraftDetailViewModelTest extends ViewModelTest<DraftDetailViewModel> {
  late MockDraftRepository draftRepository;
  late MockConnectivityService connectivity;
  late MockStudioGraphicExporter exporter;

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
    registerFallbackValue(_sampleDraft);
    registerFallbackValue(Uint8List(0));
    when(() => connectivity.hasConnection()).thenAnswer((_) async => true);
    when(() => draftRepository.update(any()))
        .thenAnswer((_) async => Success(_sampleDraft));
    when(() => draftRepository.delete(any()))
        .thenAnswer((_) async => const Success(null));
    when(
      () => exporter.saveBytes(
        fileName: any(named: 'fileName'),
        bytes: any(named: 'bytes'),
      ),
    ).thenAnswer((_) async => true);
  }

  @override
  DraftDetailViewModel createViewModel() =>
      DraftDetailViewModel(connectivity, draftRepository, exporter);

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
  }
}

void main() => DraftDetailViewModelTest().run();
