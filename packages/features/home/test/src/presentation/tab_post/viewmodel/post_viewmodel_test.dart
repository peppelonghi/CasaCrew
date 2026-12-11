import 'dart:async';
import 'dart:typed_data';
import 'dart:ui' show Color;

import 'package:casacrew_core/casacrew_core.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_graphics/casacrew_graphics.dart';
import 'package:casacrew_home/src/presentation/tab_post/event/post_event.dart';
import 'package:casacrew_home/src/presentation/tab_post/uimodel/post_state.dart';
import 'package:casacrew_home/src/presentation/tab_post/viewmodel/post_viewmodel.dart';
import 'package:casacrew_home/src/presentation/studio_shared/signature_edit.dart';
import 'package:casacrew_home/src/presentation/studio_shared/studio_graphic_exporter.dart';
import 'package:casacrew_home/src/routing/home_routing_module.dart';
import 'package:casacrew_navigation/casacrew_navigation.dart';
import 'package:casacrew_test_utils/casacrew_test_utils.dart';

class MockGraphicTemplateRepository extends Mock
    implements GraphicTemplateRepository {}

class MockDraftRepository extends Mock implements DraftRepository {}

class MockSignatureRepository extends Mock implements SignatureRepository {}

class MockStudioGraphicExporter extends Mock implements StudioGraphicExporter {}

class MockTopicPostRepository extends Mock implements TopicPostRepository {}

class MockCrewRepository extends Mock implements CrewRepository {}

const _aiPost = TopicPost(
  topic: DraftTopic.consigliVendita,
  title: 'Tre errori da evitare',
  body: 'Prezzo fuori mercato, foto scure, documenti mancanti.',
  caption: 'Vendi casa? Evita questi tre errori. #casa',
);

const _classico = GraphicTemplate(
  id: 'classico',
  name: 'Classico',
  description: '',
  layout: GraphicTemplateLayout.classico,
  paper: '#051b50',
  ink: '#ffffff',
  accent: '#e5231f',
  fontPreset: GraphicFontPreset.sans,
  titleSize: 68,
);

// Tab Contenuti social.
class PostViewModelTest extends ViewModelTest<PostViewModel> {
  late MockConnectivityService connectivity;
  late MockDraftRepository draftRepository;
  late MockGraphicTemplateRepository templateRepository;
  late MockSignatureRepository signatureRepository;
  late MockStudioGraphicExporter exporter;
  late MockTopicPostRepository topicPosts;
  late MockCrewRepository crew;

  Future<Result<Draft>> createCall() => draftRepository.create(
        image: any(named: 'image'),
        caption: any(named: 'caption'),
        format: any(named: 'format'),
        channels: any(named: 'channels'),
        placement: any(named: 'placement'),
        subject: any(named: 'subject'),
        layout: any(named: 'layout'),
        signature: any(named: 'signature'),
      );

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
    registerFallbackValue(DraftTopic.curiosita);
    registerFallbackValue(Character.precise);
    topicPosts = MockTopicPostRepository();
    crew = MockCrewRepository();
    when(() => crew.watchAll()).thenAnswer(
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
    registerFallbackValue(DraftFormat.vertical);
    registerFallbackValue(DraftKind.topic);
    registerFallbackValue(const TopicSubject());
    registerFallbackValue(const DraftLayout());
    registerFallbackValue(const DraftSignature());
    registerFallbackValue(Uint8List(0));
    connectivity = MockConnectivityService();
    draftRepository = MockDraftRepository();
    templateRepository = MockGraphicTemplateRepository();
    signatureRepository = MockSignatureRepository();
    exporter = MockStudioGraphicExporter();
    when(() => connectivity.hasConnection()).thenAnswer((_) async => true);
    when(() => exporter.checkText(any())).thenAnswer((_) async => null);
    when(() => exporter.exportAndSave(any(), any()))
        .thenAnswer((_) async => true);
    when(() => exporter.render(any(), any(), jpgQuality: any(named: 'jpgQuality')))
        .thenAnswer((_) async => Uint8List.fromList([1, 2, 3]));
    when(createCall).thenAnswer(
      (_) async => const Success(
        Draft(
          id: 'post-1',
          caption: 'Consigli',
          format: DraftFormat.vertical,
          subject: TopicSubject(title: 'Consigli'),
        ),
      ),
    );
    when(() => draftRepository.watchAll())
        .thenAnswer((_) => const Stream.empty());
    when(() => signatureRepository.watch(any()))
        .thenAnswer((_) => const Stream.empty());
    when(() => signatureRepository.save(any(), any()))
        .thenAnswer((_) async => const Success(null));
    when(() => templateRepository.getTemplates())
        .thenAnswer((_) async => const Success([_classico]));
  }

  @override
  PostViewModel createViewModel() => PostViewModel(
        connectivity,
        templateRepository,
        draftRepository,
        signatureRepository,
        exporter,
        null,
        topicPosts,
        crew,
      );

  @override
  void tests() {
    test('parte dai dati di prova dell\'argomento', () async {
      await pump();

      expect(vm.state.data?.draft.kind, DraftKind.topic);
      expect(vm.state.data?.draft.subject, demoTopicSubject);
      expect(vm.state.data?.isDemoData, isTrue);
    });

    test('InitPost carica la firma salvata da SignatureRepository', () async {
      const saved = DraftSignature(text: 'Firma salvata social');
      when(() => signatureRepository.watch(DraftKind.topic))
          .thenAnswer((_) => Stream.value(const Success(saved)));

      await pump();

      expect(vm.state.data?.signature, saved);
    });

    test('PostSignatureChanged e PostSaveDraftRequested non sovrascrivono la firma globale',
        () async {
      await pump();

      vm.dispatch(const PostCoverPhotoSelected('/tmp/idea.jpg'));
      vm.dispatch(const PostSignatureChanged(SignatureEdit(text: 'Nuova firma')));
      await pump();

      verifyNever(() => signatureRepository.save(any(), any()));

      vm.dispatch(const PostSaveDraftRequested(caption: 'Test'));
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
            that: predicate<DraftSignature>((s) => s.text == 'Nuova firma'),
          ),
        ),
      ).called(1);
    });

    test('InitPost con bozza esistente preserva la firma salvata nella bozza',
        () async {
      const globalSaved = DraftSignature(text: 'Firma Globale');
      const draftCustom = DraftSignature(text: 'Firma Bozza');
      when(() => signatureRepository.watch(DraftKind.topic))
          .thenAnswer((_) => Stream.value(const Success(globalSaved)));
      await pump();

      const existing = Draft(
        id: 'post-custom',
        caption: 'Post',
        format: DraftFormat.vertical,
        subject: TopicSubject(
          topic: DraftTopic.curiosita,
          title: 'Titolo',
          body: 'Testo',
          coverImageUrl: '/tmp/idea.jpg',
        ),
        signature: draftCustom,
      );
      vm.dispatch(const InitPost(draft: existing));
      await pump();

      expect(vm.state.data?.signature, draftCustom);
    });

    test('PostSignatureSynced non sovrascrive le modifiche locali non ancora salvate',
        () async {
      const saved = DraftSignature(text: 'Firma salvata');
      final controller = StreamController<Result<DraftSignature?>>.broadcast();
      when(() => signatureRepository.watch(DraftKind.topic))
          .thenAnswer((_) => controller.stream);

      await pump();
      controller.add(const Success(saved));
      await pump();
      expect(vm.state.data?.signature, saved);

      vm.dispatch(const PostSignatureChanged(SignatureEdit(portraitUrl: '/tmp/p.png')));
      await pump();

      controller.add(const Success(saved));
      await pump();

      expect(vm.state.data?.signature.portraitUrl, '/tmp/p.png');
      await controller.close();
    });

    test('PostDemoDataRequested mantiene la firma salvata se esiste', () async {
      const saved = DraftSignature(text: 'Firma salvata');
      when(() => signatureRepository.watch(DraftKind.topic))
          .thenAnswer((_) => Stream.value(const Success(saved)));

      await pump();
      vm.dispatch(const PostDemoDataRequested());
      await pump();

      expect(vm.state.data?.signature, saved);
    });

    test('PostDemoDataRequested riporta ai dati di prova dell\'argomento', () async {
      await pump();
      vm.dispatch(const PostTopicChanged(title: 'Il mio titolo'));
      await pump();

      vm.dispatch(const PostDemoDataRequested());
      await pump();

      expect(vm.state.data?.draft.subject, demoTopicSubject);
    });

    test('PostTopicChanged aggiorna i campi e valida i limiti', () async {
      await pump();

      vm.dispatch(
        PostTopicChanged(
          topic: DraftTopic.consigliAcquisto,
          title: 'a' * (DraftLimits.topicTitle + 1),
          body: 'b' * (DraftLimits.topicBody + 1),
        ),
      );
      await pump();

      expect(vm.state.data?.topic, DraftTopic.consigliAcquisto);
      expect(
        vm.state.data?.issues,
        containsAll([DraftIssue.titleTooLong, DraftIssue.bodyTooLong]),
      );
      expect(vm.state.data?.canDownload, isFalse);
    });

    test('con i dati di prova non salva', () async {
      await pump();

      vm.dispatch(const PostSaveDraftRequested(caption: 'Curiosità'));
      await pump();

      verifyNever(createCall);
    });

    test('salva una bozza argomento', () async {
      await pump();
      vm.dispatch(const PostCoverPhotoSelected('/tmp/idea.jpg'));
      vm.dispatch(
        const PostTopicChanged(
          topic: DraftTopic.consigliVendita,
          title: '5 consigli per le visite',
          body: 'Luce, ordine, profumo.',
        ),
      );
      await pump();

      vm.dispatch(const PostSaveDraftRequested(caption: 'Consigli'));
      await pump();

      final subject = verify(
        () => draftRepository.create(
          image: any(named: 'image'),
          caption: any(named: 'caption'),
          format: any(named: 'format'),
          channels: any(named: 'channels'),
          placement: any(named: 'placement'),
          subject: captureAny(named: 'subject'),
          layout: any(named: 'layout'),
          signature: any(named: 'signature'),
        ),
      ).captured.single as TopicSubject;
      expect(subject.topic, DraftTopic.consigliVendita);
      expect(subject.title, '5 consigli per le visite');
      expect(subject.coverImageUrl, '/tmp/idea.jpg');
      expect(vm.state.data?.isEditingExistingDraft, isTrue);
    });

    test('la firma parte vuota finché non esiste una firma salvata', () async {
      await pump();

      final signature = vm.state.data!.signature;
      expect(signature, const DraftSignature());
      expect(vm.state.data?.hasSavedSignature, isFalse);
    });

    test('il testo della firma si ferma a 220 caratteri', () async {
      await pump();

      vm.dispatch(PostSignatureChanged(SignatureEdit(text: 'a' * 300)));
      await pump();

      expect(vm.state.data!.signature.text!.length, DraftLimits.signatureText);
    });

    test('Usa logo RE/MAX Platinum rimette il logo chiaro su scuro', () async {
      await pump();
      vm.dispatch(const PostLogoRemoved());
      await pump();
      expect(vm.state.data!.signature.logoUrl, isNull);

      vm.dispatch(const PostPlatinumLogoRequested());
      await pump();

      expect(vm.state.data!.signature.logoUrl, demoPlatinumLogoLight);
      expect(vm.state.data!.signature.logoOnDark, isTrue);
    });

    List<Object?> listen() {
      final emitted = <Object?>[];
      final sub = vm.uiEvents.listen(emitted.add);
      addTearDown(sub.cancel);
      return emitted;
    }

    const saved = Draft(
      id: 'post-9',
      caption: '',
      format: DraftFormat.square,
      subject: TopicSubject(
        topic: DraftTopic.consigliVendita,
        title: 'Luce e ordine',
        coverImageUrl: '/tmp/luce.jpg',
      ),
      layout: DraftLayout(templateId: 'classico', cropX: 50, cropY: 50),
      signature: DraftSignature(text: 'Carla'),
    );

    test('PostSectionChanged cambia scheda', () async {
      await pump();
      vm.dispatch(const PostSectionChanged(PostSection.signature));
      await pump();
      expect(vm.state.data!.selectedSection, PostSection.signature);
    });

    test('PostTemplateSelected sceglie il template', () async {
      await pump();
      vm.dispatch(const PostTemplateSelected('altro'));
      await pump();
      expect(vm.state.data!.templateId, 'altro');
    });

    test('PostLayoutChanged cambia formato e inquadratura', () async {
      await pump();
      vm.dispatch(
        const PostLayoutChanged(format: GraphicFormat.story, cropX: 20),
      );
      await pump();
      expect(vm.state.data!.graphicFormat, GraphicFormat.story);
      expect(vm.state.data!.cropX, 20);
      expect(vm.state.data!.cropY, 50);
    });

    test('PostCoverPhotoSelected mette la foto', () async {
      await pump();
      vm.dispatch(const PostCoverPhotoSelected('/tmp/idea.jpg'));
      await pump();
      expect(vm.state.data!.coverImageUrl, '/tmp/idea.jpg');
      expect(vm.state.data!.isDemoData, isFalse);
    });

    test('Modificare titolo o testo sblocca isDemoData anche con la foto demo', () async {
      await pump();
      expect(vm.state.data!.isDemoData, isTrue);

      vm.dispatch(const PostTopicChanged(title: 'Titolo personalizzato'));
      await pump();
      expect(vm.state.data!.isDemoData, isFalse);
    });

    test('PostCoverPhotoRemoved lascia il post senza foto', () async {
      await pump();
      vm.dispatch(const PostCoverPhotoSelected('/tmp/idea.jpg'));
      await pump();

      vm.dispatch(const PostCoverPhotoRemoved());
      await pump();

      expect(vm.state.data!.coverImageUrl, isNull);
      expect(vm.state.data!.title, 'Una casa racconta chi la abita.');
    });

    test('PostPortraitRemoved e PostPortraitPositionReset', () async {
      await pump();
      vm.dispatch(
        const PostSignatureChanged(
          SignatureEdit(portraitUrl: '/tmp/me.png', portraitScale: 150, portraitX: 30),
        ),
      );
      await pump();

      vm.dispatch(const PostPortraitPositionReset());
      await pump();
      expect(vm.state.data!.signature.portraitScale, 100);
      expect(vm.state.data!.signature.portraitX, 0);
      expect(vm.state.data!.signature.portraitUrl, '/tmp/me.png');

      vm.dispatch(const PostPortraitRemoved());
      await pump();
      expect(vm.state.data!.signature.portraitUrl, isNull);
    });

    test('PostPrepareSocialPostRequested salva la bozza e naviga a DraftDetail',
        () async {
      await pump();
      final emitted = listen();
      vm.dispatch(const PostCoverPhotoSelected('/tmp/idea.jpg'));
      vm.dispatch(
        const PostPrepareSocialPostRequested(caption: 'Caption post'),
      );
      await pump();
      final nav = emitted.whereType<NavigationEffect>().single;
      expect(nav.node, HomeRoutingModule.draftDetailNode);
      expect(nav.extra, isA<StudioDraftArgs>());
    });

    test('PostCopyPostDataRequested copia il testo del post', () async {
      await pump();
      final emitted = listen();
      vm.dispatch(const PostCopyPostDataRequested());
      await pump();
      expect(emitted.whereType<CopyPostCaptionEffect>(), hasLength(1));
    });

    test('PostExportRequested esporta nel formato scelto', () async {
      await pump();
      vm.dispatch(const PostExportRequested(format: GraphicExportFormat.jpg));
      await pump();
      verify(() => exporter.exportAndSave(any(), GraphicExportFormat.jpg))
          .called(1);
      expect(vm.state.data!.isExporting, isFalse);
    });

    test('PostExportRequested con il testo troppo lungo non esporta', () async {
      when(() => exporter.checkText(any()))
          .thenAnswer((_) async => GraphicOverflow.title);
      await pump();
      vm.dispatch(const PostExportRequested(format: GraphicExportFormat.png));
      await pump();
      verifyNever(() => exporter.exportAndSave(any(), any()));
    });

    test('PostExportRequested con la firma troppo lunga non esporta', () async {
      when(() => exporter.checkText(any()))
          .thenAnswer((_) async => GraphicOverflow.signature);
      await pump();
      vm.dispatch(const PostExportRequested(format: GraphicExportFormat.png));
      await pump();
      verifyNever(() => exporter.exportAndSave(any(), any()));
    });

    test('PostOpenDraftsRequested porta al tab Bozze', () async {
      await pump();
      final emitted = listen();
      vm.dispatch(const PostOpenDraftsRequested());
      await pump();
      expect(
        emitted.whereType<NavigationEffect>().single.node,
        HomeRoutingModule.draftNode,
      );
    });

    test('PostOpenRequested con i dati di prova apre subito la bozza', () async {
      await pump();
      vm.onArguments(const StudioDraftArgs(saved));
      await pump();
      expect(vm.state.data!.draft.id, 'post-9');
      expect(vm.state.data!.title, 'Luce e ordine');
    });

    test('PostOpenRequested con un lavoro in corso chiede conferma', () async {
      await pump();
      vm.dispatch(const PostCoverPhotoSelected('/tmp/idea.jpg'));
      await pump();
      final emitted = listen();

      vm.onArguments(const StudioDraftArgs(saved));
      await pump();

      expect(emitted.whereType<ConfirmReplacePostEffect>().single.draft, saved);
      expect(vm.state.data!.coverImageUrl, '/tmp/idea.jpg');
    });

    test('PostOpenConfirmed apre la bozza', () async {
      await pump();
      vm.dispatch(const PostCoverPhotoSelected('/tmp/idea.jpg'));
      await pump();
      vm.dispatch(const PostOpenConfirmed(saved));
      await pump();
      expect(vm.state.data!.draft.id, 'post-9');
    });

    test('PostDraftIdsSynced: bozza cancellata altrove diventa nuova', () async {
      await pump();
      vm.dispatch(const PostOpenConfirmed(saved));
      await pump();
      vm.dispatch(const PostDraftIdsSynced({'altro'}));
      await pump();
      expect(vm.state.data!.draft.id, isEmpty);
    });

    test('PostRefreshRequested aggiorna la bozza aperta', () async {
      await pump();
      vm.dispatch(const PostOpenConfirmed(saved));
      await pump();
      when(() => draftRepository.refresh())
          .thenAnswer((_) async => const Success(null));
      when(() => draftRepository.watchAll()).thenAnswer(
        (_) => Stream.value(
          Success([
            saved.copyWith(
              subject: const TopicSubject(
                topic: DraftTopic.consigliVendita,
                title: 'Luce, ordine e profumo',
                coverImageUrl: '/tmp/luce.jpg',
              ),
            ),
          ]),
        ),
      );

      final completer = Completer<void>();
      vm.dispatch(PostRefreshRequested(completer: completer));
      await pump();

      expect(completer.isCompleted, isTrue);
      expect(vm.state.data!.title, 'Luce, ordine e profumo');
    });

    test('una bozza immobile non si apre in Contenuti social', () async {
      await pump();
      const property = Draft(
        id: 'villa',
        caption: '',
        format: DraftFormat.vertical,
        subject: PropertySubject(title: 'Villa', city: 'Catania'),
      );

      vm.onArguments(const StudioDraftArgs(property));
      await pump();

      expect(vm.state.data?.draft.kind, DraftKind.topic);
      expect(vm.state.data?.draft.id, isEmpty);
    });

    test('Crea con l\'AI: apre il dialog con il tono del Marketing', () async {
      await pump();
      final effects = <Object>[];
      vm.uiEvents.listen(effects.add);

      vm.dispatch(const PostWriteWithAiOpened());
      await pump();

      final effect = effects.whereType<ShowWriteWithAiEffect>().single;
      expect(effect.tone, Character.brilliant);
    });

    test('Crea con l\'AI: titolo e testo nell\'editor, didascalia nella bozza', () async {
      await pump();
      vm.dispatch(const PostTopicChanged(topic: DraftTopic.consigliVendita));
      await pump();
      when(
        () => topicPosts.write(
          topic: any(named: 'topic'),
          brief: any(named: 'brief'),
          tone: any(named: 'tone'),
          previous: any(named: 'previous'),
          change: any(named: 'change'),
        ),
      ).thenAnswer((_) async => const Success(_aiPost));

      vm.dispatch(
        const PostWriteWithAiRequested('errori quando vendi', Character.precise),
      );
      await pump();

      verify(
        () => topicPosts.write(
          topic: DraftTopic.consigliVendita,
          brief: 'errori quando vendi',
          tone: Character.precise,
          previous: null,
          change: null,
        ),
      ).called(1);
      final data = vm.state.data!;
      expect(data.title, _aiPost.title);
      expect(data.body, _aiPost.body);
      expect(data.draft.caption, _aiPost.caption);
      expect(data.isWritingWithAi, isFalse);
    });

    test('Crea con l\'AI: errore, i testi restano e compare l\'errore', () async {
      await pump();
      final before = vm.state.data!;
      when(
        () => topicPosts.write(
          topic: any(named: 'topic'),
          brief: any(named: 'brief'),
          tone: any(named: 'tone'),
          previous: any(named: 'previous'),
          change: any(named: 'change'),
        ),
      ).thenAnswer((_) async => const Failure(GenericError()));
      final effects = <Object>[];
      vm.uiEvents.listen(effects.add);

      vm.dispatch(const PostWriteWithAiRequested('i mutui', Character.empathetic));
      await pump();

      expect(vm.state.data!.title, before.title);
      expect(vm.state.data!.isWritingWithAi, isFalse);
      final snack = effects.whereType<MessageEvent>().single.message as ShowSnackBar;
      expect(snack.style, SnackBarStyle.error);
    });
  }
}

void main() => PostViewModelTest().run();
