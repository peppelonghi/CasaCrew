import 'dart:typed_data';

import 'package:casacrew_common/casacrew_common.dart' show NotFoundError;
import 'package:casacrew_data/src/datasource/draft/draft_local_datasource.dart';
import 'package:casacrew_data/src/datasource/draft/draft_remote_client.dart';
import 'package:casacrew_data/src/repositories/draft_repository_impl.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_local/casacrew_local.dart';
import 'package:casacrew_network/casacrew_network.dart' show DraftDto, SavedRow;
import 'package:casacrew_test_utils/casacrew_test_utils.dart';

class MockDraftRemoteClient extends Mock implements DraftRemoteClient {}

/// Drift simulato in memoria: stesso comportamento del DAO.
class InMemoryDraftLocal extends InMemorySyncLocalDataSource<DraftEntity> implements DraftLocalDataSource {
  InMemoryDraftLocal() : super((a, b) => a.id.compareTo(b.id));

  /// Come il DAO: la grafica sul dispositivo resta, dal server non arriva.
  @override
  Future<void> mirrorRemote(List<DraftEntity> rows) async {
    final known = {for (final d in await findAll(rows.map((r) => r.id))) d.id: d};
    await super.mirrorRemote([
      for (final r in rows) r.image == null && known[r.id]?.image != null ? r.copyWith(image: known[r.id]!.image) : r,
    ]);
  }
}

class DraftRepositoryImplTest extends BaseTest {
  late MockDraftRemoteClient remote;
  late InMemoryDraftLocal local;
  late DraftRepositoryImpl repository;
  late List<DraftDto> serverRows;
  final image = Uint8List.fromList([0xff, 0xd8, 0xff, 0xe0]);

  void goOffline() {
    when(() => remote.uploadImage(any(), any())).thenThrow(Exception('niente rete'));
    when(() => remote.downloadImage(any())).thenThrow(Exception('niente rete'));
    when(() => remote.deleteImage(any())).thenThrow(Exception('niente rete'));
    when(() => remote.fetchAll()).thenThrow(Exception('niente rete'));
    when(() => remote.save(any(), expectedUpdatedAt: any(named: 'expectedUpdatedAt')))
        .thenThrow(Exception('niente rete'));
  }

  /// Server finto: salva quello che riceve con la revisione successiva.
  void goOnline() {
    when(() => remote.uploadImage(any(), any()))
        .thenAnswer((invocation) async => 'org/personal/me/social_drafts/${invocation.positionalArguments.first}.jpg');
    when(() => remote.downloadImage(any())).thenAnswer((_) async => image);
    when(() => remote.deleteImage(any())).thenAnswer((_) async {});
    when(() => remote.fetchAll()).thenAnswer((_) async => serverRows);
    when(() => remote.save(any(), expectedUpdatedAt: any(named: 'expectedUpdatedAt'))).thenAnswer((invocation) async {
      final sent = invocation.positionalArguments.first as DraftDto;
      final saved = DraftDto(
        id: sent.id,
        caption: sent.caption,
        format: sent.format,
        channels: sent.channels,
        placement: sent.placement,
        imagePath: sent.imagePath,
        revision: (sent.revision ?? -1) + 1,
        editedAt: '2026-11-30T10:00:00Z',
        deletedAt: sent.deletedAt,
      );
      serverRows = [...serverRows.where((r) => r.id != saved.id), saved];
      return SavedRow(saved);
    });
  }

  Future<List<Draft>> drafts() async => (await repository.watchAll().first).dataOrNull!;

  @override
  void setUpEach() {
    registerFallbackValue(const DraftDto(id: '', caption: '', format: 'verticale'));
    registerFallbackValue(Uint8List(0));
    remote = MockDraftRemoteClient();
    local = InMemoryDraftLocal();
    serverRows = [];
    repository = DraftRepositoryImpl(localDataSource: local, remoteClient: remote);
  }

  @override
  void tests() {
    test('senza rete la bozza si crea lo stesso e resta in attesa', () async {
      goOffline();

      final result = await repository.create(image: image, caption: 'Villa al mare', format: DraftFormat.vertical);

      expect(result.isSuccess, isTrue);
      final draft = (await drafts()).single;
      expect(draft.caption, 'Villa al mare');
      expect(draft.image, image);
      expect(draft.syncState, DraftSyncState.pending);
    });

    test('con la rete carica la grafica e invia la bozza', () async {
      goOnline();

      await repository.create(
        image: image,
        caption: 'Villa al mare',
        format: DraftFormat.story,
        channels: {DraftChannel.instagram},
        placement: SocialPublishType.story,
      );

      final sent = serverRows.single;
      expect(sent.imagePath, 'org/personal/me/social_drafts/${sent.id}.jpg');
      expect(sent.format, 'storia');
      expect(sent.channels, ['instagram']);
      final draft = (await drafts()).single;
      expect(draft.syncState, DraftSyncState.synced);
      expect(draft.image, image); // la grafica resta sul dispositivo
    });

    test('refresh carica prima la grafica rimasta indietro, poi la bozza', () async {
      goOffline();
      await repository.create(image: image, caption: 'Attico', format: DraftFormat.square);
      goOnline();

      final result = await repository.refresh();

      expect(result.isSuccess, isTrue);
      expect(serverRows.single.imagePath, endsWith('/social_drafts/${serverRows.single.id}.jpg'));
      expect((await drafts()).single.syncState, DraftSyncState.synced);
    });

    test('una bozza cancellata senza rete sparisce e parte come cancellazione', () async {
      goOffline();
      await repository.create(image: image, caption: 'Attico', format: DraftFormat.square);
      final id = (await drafts()).single.id;

      await repository.delete(id);
      expect(await drafts(), isEmpty);

      goOnline();
      await repository.refresh();
      expect(serverRows.single.deletedAt, isNotNull);
      expect(await drafts(), isEmpty);
    });

    test('update cambia la didascalia e la invia', () async {
      goOnline();
      await repository.create(image: image, caption: 'Prima', format: DraftFormat.vertical);
      final draft = (await drafts()).single;

      await repository.update(draft.copyWith(caption: 'Dopo'));

      expect(serverRows.single.caption, 'Dopo');
      expect(serverRows.single.revision, 1);
    });

    test('refresh scarica la grafica per le bozze arrivate da un altro dispositivo', () async {
      goOnline();
      serverRows = [
        const DraftDto(
          id: 'remote-1',
          caption: 'Da altro device',
          format: 'verticale',
          imagePath: 'org/personal/me/social_drafts/remote-1.png',
          revision: 1,
          editedAt: '2026-11-30T10:00:00Z',
        ),
      ];

      final result = await repository.refresh();

      expect(result.isSuccess, isTrue);
      final draft = (await drafts()).single;
      expect(draft.id, 'remote-1');
      expect(draft.image, image);
      verify(() => remote.downloadImage('org/personal/me/social_drafts/remote-1.png')).called(1);
    });

    test('refresh riscarica la grafica quando una bozza esistente viene modificata altrove', () async {
      goOnline();
      await repository.create(image: image, caption: 'Originale', format: DraftFormat.vertical);
      final created = (await drafts()).single;
      final updatedImage = Uint8List.fromList([0x89, 0x50, 0x4e, 0x47]);
      when(() => remote.downloadImage(any())).thenAnswer((_) async => updatedImage);
      serverRows = [
        DraftDto(
          id: created.id,
          caption: 'Modificata da altro device',
          format: 'verticale',
          imagePath: 'org/personal/me/social_drafts/${created.id}.jpg',
          revision: 1,
          editedAt: '2026-11-30T11:00:00Z',
        ),
      ];

      final result = await repository.refresh();

      expect(result.isSuccess, isTrue);
      final refreshed = (await drafts()).single;
      expect(refreshed.caption, 'Modificata da altro device');
      expect(refreshed.image, updatedImage);
    });

    test('update su bozza inesistente o cancellata restituisce NotFoundError', () async {
      const missing = Draft(
        id: 'missing-id',
        caption: 'Non esiste',
        format: DraftFormat.vertical,
      );

      final result = await repository.update(missing);

      expect(result.isFailure, isTrue);
      expect(result.errorOrNull, isA<NotFoundError>());
    });
  }
}

void main() => DraftRepositoryImplTest().run();
