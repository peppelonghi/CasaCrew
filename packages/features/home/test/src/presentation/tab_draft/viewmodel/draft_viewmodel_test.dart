import 'dart:async';

import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_home/src/presentation/tab_draft/event/draft_event.dart';
import 'package:casacrew_home/src/presentation/tab_draft/uimodel/draft_ui_models.dart';
import 'package:casacrew_home/src/presentation/tab_draft/viewmodel/draft_viewmodel.dart';
import 'package:casacrew_home/src/routing/home_routing_module.dart';
import 'package:casacrew_navigation/casacrew_navigation.dart';
import 'package:casacrew_test_utils/casacrew_test_utils.dart';

class MockDraftRepository extends Mock implements DraftRepository {}

class DraftViewModelTest extends ViewModelTest<DraftViewModel> {
  late MockConnectivityService connectivity;
  late MockDraftRepository draftRepository;
  late StreamController<Result<List<Draft>>> draftsController;

  @override
  void setUpEach() {
    connectivity = MockConnectivityService();
    draftRepository = MockDraftRepository();
    draftsController = StreamController<Result<List<Draft>>>.broadcast();
    when(() => connectivity.hasConnection()).thenAnswer((_) async => true);
    when(() => draftRepository.watchAll())
        .thenAnswer((_) => draftsController.stream);
    when(() => draftRepository.refresh())
        .thenAnswer((_) async => const Success(null));
    when(() => draftRepository.delete(any()))
        .thenAnswer((_) async => const Success(null));
  }

  @override
  DraftViewModel createViewModel() =>
      DraftViewModel(connectivity, draftRepository);

  @override
  void tests() {
    test('InitDraft con elenco vuoto imposta DraftListStatus.empty', () async {
      await pump();
      draftsController.add(const Success([]));
      await pump();

      expect(vm.state.isLoading, isFalse);
      expect(vm.state.error, isNull);
      expect(vm.state.data?.status, DraftListStatus.empty);
      expect(vm.state.data?.drafts, isEmpty);
    });

    test('InitDraft con bozze emette DraftListStatus.list', () async {
      await pump();
      const draft = Draft(
        id: 'd1',
        caption: 'Villa indipendente',
        format: DraftFormat.vertical,
        subject: PropertySubject(),
        channels: {DraftChannel.instagram},
      );
      draftsController.add(const Success([draft]));
      await pump();

      expect(vm.state.data?.status, DraftListStatus.list);
      expect(vm.state.data?.drafts, [draft]);
    });

    test('InitDraft con Failure imposta DraftListStatus.error', () async {
      await pump();
      draftsController.add(const Failure(GenericError('errore')));
      await pump();

      expect(vm.state.data?.status, DraftListStatus.error);
    });

    test('DraftRefreshRequested chiama refresh sul repository', () async {
      await pump();
      vm.dispatch(const DraftRefreshRequested());
      await pump();

      verify(() => draftRepository.refresh()).called(1);
    });

    test('DraftDeleteConfirmationRequested emette ConfirmDeleteDraftEffect', () async {
      await pump();
      final emitted = <Object?>[];
      final sub = vm.uiEvents.listen(emitted.add);
      addTearDown(sub.cancel);

      vm.dispatch(const DraftDeleteConfirmationRequested('d1'));
      await pump();

      final effect = emitted.whereType<ConfirmDeleteDraftEffect>().single;
      expect(effect.id, 'd1');
    });

    test('DraftDeleteRequested elimina la bozza tramite repository', () async {
      await pump();
      vm.dispatch(const DraftDeleteRequested('d1'));
      await pump();

      verify(() => draftRepository.delete('d1')).called(1);
    });

    test('DraftCreateGraphicRequested naviga verso Studio', () async {
      await pump();
      final emitted = <Object?>[];
      final sub = vm.uiEvents.listen(emitted.add);
      addTearDown(sub.cancel);

      vm.dispatch(const DraftCreateGraphicRequested());
      await pump();

      final effect = emitted.whereType<NavigationEffect>().single;
      expect(effect.extra, isA<StudioDraftArgs>());
      expect((effect.extra as StudioDraftArgs).draft, isNull);
    });

    test('DraftEditRequested apre la schermata dettaglio Bozza senza bottom bar', () async {
      await pump();
      final emitted = <Object?>[];
      final sub = vm.uiEvents.listen(emitted.add);
      addTearDown(sub.cancel);

      const draft = Draft(
        id: 'd1',
        caption: 'Villa indipendente',
        format: DraftFormat.vertical,
        subject: PropertySubject(),
      );
      vm.dispatch(const DraftEditRequested(draft));
      await pump();

      final effect = emitted.whereType<NavigationEffect>().single;
      expect(effect.node, HomeRoutingModule.draftDetailNode);
      expect(effect.extra, isA<StudioDraftArgs>());
      expect((effect.extra as StudioDraftArgs).draft, draft);
    });

    test('DraftFilterChanged filtra le bozze per tipo', () async {
      const propertyDraft = Draft(
        id: 'd1',
        caption: 'Villa',
        format: DraftFormat.vertical,
        subject: PropertySubject(title: 'Villa'),
      );
      const topicDraft = Draft(
        id: 'p1',
        caption: 'Consigli',
        format: DraftFormat.vertical,
        subject: TopicSubject(title: 'Consigli'),
      );
      when(() => draftRepository.watchAll()).thenAnswer(
        (_) => Stream.value(const Success([propertyDraft, topicDraft])),
      );

      vm.dispatch(const InitDraft());
      await pump();

      expect(vm.state.data?.filteredDrafts, [propertyDraft, topicDraft]);

      vm.dispatch(const DraftFilterChanged(DraftKindFilter.property));
      await pump();
      expect(vm.state.data?.filteredDrafts, [propertyDraft]);

      vm.dispatch(const DraftFilterChanged(DraftKindFilter.topic));
      await pump();
      expect(vm.state.data?.filteredDrafts, [topicDraft]);
    });
  }
}

void main() => DraftViewModelTest().run();
