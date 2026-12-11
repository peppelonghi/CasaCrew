import 'dart:io';
import 'dart:typed_data';

import 'package:casacrew_data/casacrew_data.dart';
import 'package:casacrew_data/src/datasource/signature/signature_remote_client.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_local/casacrew_local.dart';
import 'package:casacrew_network/casacrew_network.dart';
import 'package:casacrew_test_utils/casacrew_test_utils.dart';

class MockSignatureRemoteClient extends Mock implements SignatureRemoteClient {}

class SignatureRepositoryImplTest extends BaseTest {
  late InMemorySyncLocalDataSource<SignatureEntity> local;
  late MockSignatureRemoteClient remote;
  late Map<String, Uint8List> fakeFiles;
  late Directory mediaCacheDir;
  late SignatureRepositoryImpl repository;

  void goOffline() {
    when(() => remote.fetchAll()).thenThrow(Exception('niente rete'));
    when(() => remote.fetch(any())).thenThrow(Exception('niente rete'));
    when(
      () => remote.save(any(), expectedUpdatedAt: any(named: 'expectedUpdatedAt')),
    ).thenThrow(Exception('niente rete'));
  }

  void goOnline() {
    when(() => remote.fetchAll()).thenAnswer((_) async => []);
    when(() => remote.fetch(any())).thenAnswer((_) async => null);
    when(
      () => remote.save(any(), expectedUpdatedAt: any(named: 'expectedUpdatedAt')),
    ).thenAnswer((inv) async {
      final dto = inv.positionalArguments.first as SignatureDto;
      return SavedRow(
        SignatureDto(
          id: dto.id,
          kind: dto.kind,
          name: dto.name,
          role: dto.role,
          contact: dto.contact,
          signatureText: dto.signatureText,
          portraitRef: dto.portraitRef,
          logoRef: dto.logoRef,
          logoDarkRef: dto.logoDarkRef,
          logoOnDark: dto.logoOnDark,
          revision: (dto.revision ?? 0) + 1,
        ),
      );
    });
  }

  @override
  void setUpEach() {
    registerFallbackValue(
      const SignatureDto(
        id: 'fallback-id',
        kind: 'property',
      ),
    );
    registerFallbackValue(Uint8List(0));

    local = InMemorySyncLocalDataSource<SignatureEntity>((a, b) => a.id.compareTo(b.id));
    remote = MockSignatureRemoteClient();
    fakeFiles = {};
    mediaCacheDir = Directory.systemTemp.createTempSync('sig_media_test_');

    when(() => remote.currentUserId).thenReturn('user-1');
    goOnline();

    repository = SignatureRepositoryImpl.forTest(
      localDataSource: local,
      remoteClient: remote,
      mediaCacheDirPath: mediaCacheDir.path,
      readLocalFile: (path) async {
        final bytes = fakeFiles[path];
        if (bytes == null) throw StateError('File non trovato: $path');
        return bytes;
      },
    );
  }

  @override
  Future<void> tearDownEach() async {
    if (await mediaCacheDir.exists()) {
      await mediaCacheDir.delete(recursive: true);
    }
    super.tearDownEach();
  }

  @override
  void tests() {
    test('lettura locale per sezione restituisce null se assente o la firma corrispondente',
        () async {
      expect((await repository.watch(DraftKind.property).first).dataOrNull, isNull);
      expect((await repository.watch(DraftKind.topic).first).dataOrNull, isNull);

      await local.save(
        const SignatureEntity(
          id: 'sig-prop',
          kind: 'property',
          name: 'Mario Rossi',
          role: 'Consulente',
          contact: 'mario@casacrew.it',
        ),
      );

      final prop = (await repository.watch(DraftKind.property).first).dataOrNull;
      final topic = (await repository.watch(DraftKind.topic).first).dataOrNull;

      expect(prop, isNotNull);
      expect(prop!.name, 'Mario Rossi');
      expect(prop.role, 'Consulente');
      expect(prop.contact, 'mario@casacrew.it');
      expect(topic, isNull);
    });

    test('senza rete la scrittura locale salva su Drift e marca pending', () async {
      goOffline();
      const signature = DraftSignature(
        name: 'Elena Bianchi',
        role: 'Broker',
        contact: 'elena@casacrew.it',
      );

      final result = await repository.save(DraftKind.property, signature);
      expect(result.isSuccess, isTrue);

      final savedRows = await local.watchAll().first;
      expect(savedRows, hasLength(1));
      expect(savedRows.single.kind, 'property');
      expect(savedRows.single.name, 'Elena Bianchi');
      expect(savedRows.single.pending, isTrue);
    });

    test('le due sezioni property e topic sono indipendenti e non si influenzano', () async {
      await repository.save(
        DraftKind.property,
        const DraftSignature(name: 'Nome Grafiche', role: 'Agente', contact: '111'),
      );
      await repository.save(
        DraftKind.topic,
        const DraftSignature(text: 'Testo Social'),
      );

      // Aggiorna solo topic
      await repository.save(
        DraftKind.topic,
        const DraftSignature(text: 'Testo Social Aggiornato'),
      );

      final prop = (await repository.watch(DraftKind.property).first).dataOrNull;
      final topic = (await repository.watch(DraftKind.topic).first).dataOrNull;

      expect(prop?.name, 'Nome Grafiche');
      expect(prop?.role, 'Agente');
      expect(topic?.text, 'Testo Social Aggiornato');

      final rows = await local.watchAll().first;
      expect(rows, hasLength(2));
      expect(rows.map((e) => e.id).toSet(), hasLength(2));
    });

    test('refresh carica i media locali su Storage con prefisso media: in modo idempotente',
        () async {
      final portraitBytes = Uint8List.fromList([1, 2, 3, 4]);
      final logoBytes = Uint8List.fromList([5, 6, 7, 8]);
      fakeFiles['/tmp/portrait.png'] = portraitBytes;
      fakeFiles['/tmp/logo.png'] = logoBytes;

      when(
        () => remote.uploadMedia(
          section: 'property',
          slot: 'portrait',
          extension: 'png',
          bytes: portraitBytes,
        ),
      ).thenAnswer((_) async => 'org-1/personal/user-1/signatures/property/portrait.png');

      when(
        () => remote.uploadMedia(
          section: 'property',
          slot: 'logo',
          extension: 'png',
          bytes: logoBytes,
        ),
      ).thenAnswer((_) async => 'org-1/personal/user-1/signatures/property/logo.png');

      goOffline();
      await repository.save(
        DraftKind.property,
        const DraftSignature(
          name: 'Mario',
          portraitUrl: '/tmp/portrait.png',
          logoUrl: '/tmp/logo.png',
        ),
      );

      goOnline();
      clearInteractions(remote);
      final firstRefresh = await repository.refresh();
      expect(firstRefresh.isSuccess, isTrue);

      final captured = verify(
        () => remote.save(captureAny(), expectedUpdatedAt: any(named: 'expectedUpdatedAt')),
      ).captured;
      final pushedDto = captured.single as SignatureDto;
      // La copia su disco del percorso fisso contiene il file appena caricato.
      final cachedPortrait = File(
        '${mediaCacheDir.path}/org-1_personal_user-1_signatures_property_portrait.png',
      );
      expect(await cachedPortrait.readAsBytes(), portraitBytes);
      expect(
        pushedDto.portraitRef,
        'media:org-1/personal/user-1/signatures/property/portrait.png',
      );
      expect(
        pushedDto.logoRef,
        'media:org-1/personal/user-1/signatures/property/logo.png',
      );

      // Un nuovo save con gli stessi file locali non deve ri-caricare su Storage.
      goOffline();
      await repository.save(
        DraftKind.property,
        const DraftSignature(
          name: 'Mario Bis',
          portraitUrl: '/tmp/portrait.png',
          logoUrl: '/tmp/logo.png',
        ),
      );

      goOnline();
      final secondRefresh = await repository.refresh();
      expect(secondRefresh.isSuccess, isTrue);

      verify(
        () => remote.uploadMedia(
          section: 'property',
          slot: 'portrait',
          extension: 'png',
          bytes: portraitBytes,
        ),
      ).called(1);
      verify(
        () => remote.uploadMedia(
          section: 'property',
          slot: 'logo',
          extension: 'png',
          bytes: logoBytes,
        ),
      ).called(1);
    });

    test('loadMedia risolve un riferimento media: ricevuto dal remoto e lo mette in cache',
        () async {
      const remotePath = 'org-1/personal/user-1/signatures/topic/portrait.jpg';
      const mediaRef = 'media:$remotePath';
      final remoteBytes = Uint8List.fromList([10, 20, 30]);

      when(() => remote.fetchAll()).thenAnswer(
        (_) async => [
          const SignatureDto(
            id: 'sig-topic',
            kind: 'topic',
            signatureText: 'Firma remota',
            portraitRef: mediaRef,
            revision: 1,
          ),
        ],
      );
      when(() => remote.downloadMedia(remotePath)).thenAnswer((_) async => remoteBytes);

      await repository.refresh();

      final watched = (await repository.watch(DraftKind.topic).first).dataOrNull;
      expect(watched?.portraitUrl, isNotNull);
      expect(watched!.portraitUrl, isNot(startsWith('media:')));
      expect(File(watched.portraitUrl!).readAsBytesSync(), remoteBytes);

      final firstLoad = await repository.loadMedia(mediaRef);
      expect(firstLoad.dataOrNull, remoteBytes);

      final secondLoad = await repository.loadMedia(mediaRef);
      expect(secondLoad.dataOrNull, remoteBytes);

      verify(() => remote.downloadMedia(remotePath)).called(1);
    });

    test('sync in conflitto di revisione unisce campi diversi senza perdere le modifiche locali',
        () async {
      const sigId = 'sig-conflict';
      const baseDto = SignatureDto(
        id: sigId,
        kind: 'property',
        name: 'Mario',
        role: 'Agente',
        contact: 'mario@casacrew.it',
        revision: 1,
      );

      // 1. Scarica stato iniziale a revision 1
      when(() => remote.fetchAll()).thenAnswer((_) async => [baseDto]);
      await repository.refresh();

      // 2. Modifica locale offline di `name`
      goOffline();
      await repository.save(
        DraftKind.property,
        const DraftSignature(
          name: 'Mario Rossi',
          role: 'Agente',
          contact: 'mario@casacrew.it',
        ),
      );

      // 3. Nel frattempo il server è passato a revision 2 cambiando `role`
      const remoteUpdatedDto = SignatureDto(
        id: sigId,
        kind: 'property',
        name: 'Mario',
        role: 'Broker',
        contact: 'mario@casacrew.it',
        revision: 2,
      );

      when(() => remote.save(any(), expectedUpdatedAt: '1'))
          .thenAnswer((_) async => const SaveConflict());
      when(() => remote.fetch(sigId)).thenAnswer((_) async => remoteUpdatedDto);
      when(() => remote.save(any(), expectedUpdatedAt: '2')).thenAnswer((inv) async {
        final dto = inv.positionalArguments.first as SignatureDto;
        return SavedRow(
          SignatureDto(
            id: dto.id,
            kind: dto.kind,
            name: dto.name,
            role: dto.role,
            contact: dto.contact,
            revision: 3,
          ),
        );
      });
      when(() => remote.fetchAll()).thenAnswer(
        (_) async => [
          const SignatureDto(
            id: sigId,
            kind: 'property',
            name: 'Mario Rossi',
            role: 'Broker',
            contact: 'mario@casacrew.it',
            revision: 3,
          ),
        ],
      );

      final result = await repository.refresh();
      expect(result.isSuccess, isTrue);

      final merged = (await repository.watch(DraftKind.property).first).dataOrNull;
      expect(merged?.name, 'Mario Rossi');
      expect(merged?.role, 'Broker');
      expect(merged?.contact, 'mario@casacrew.it');
    });
  }
}

void main() => SignatureRepositoryImplTest().run();
