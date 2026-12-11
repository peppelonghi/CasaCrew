import 'package:casacrew_assistant/src/domain/domain.dart';
import 'package:casacrew_test_utils/casacrew_test_utils.dart' hide Answer;

class MockOnDeviceAiRepository extends Mock implements OnDeviceAiRepository {}

void main() {
  late MockOnDeviceAiRepository repository;
  late MockConnectivityService connectivity;
  late PrepareOnDeviceAi prepare;

  setUp(() {
    repository = MockOnDeviceAiRepository();
    connectivity = MockConnectivityService();
    prepare = PrepareOnDeviceAi(repository, connectivity);
    when(() => connectivity.isOnWifi()).thenAnswer((_) async => true);
    when(() => repository.download()).thenAnswer((_) async {});
  });

  test('compatibile, da scaricare e su Wi-Fi: scarica', () async {
    when(() => repository.status())
        .thenAnswer((_) async => OnDeviceAiStatus.downloadable);

    await prepare();

    verify(() => repository.download()).called(1);
  });

  for (final status in [
    OnDeviceAiStatus.available,
    OnDeviceAiStatus.downloading,
    OnDeviceAiStatus.unavailable,
  ]) {
    test('stato ${status.name}: non scarica', () async {
      when(() => repository.status()).thenAnswer((_) async => status);

      await prepare();

      verifyNever(() => repository.download());
    });
  }

  test('senza Wi-Fi non scarica, e una chiamata dopo riprova', () async {
    when(() => repository.status())
        .thenAnswer((_) async => OnDeviceAiStatus.downloadable);
    when(() => connectivity.isOnWifi()).thenAnswer((_) async => false);

    await prepare();
    verifyNever(() => repository.download());

    when(() => connectivity.isOnWifi()).thenAnswer((_) async => true);
    await prepare();
    verify(() => repository.download()).called(1);
  });

  test('gira una volta sola per avvio', () async {
    when(() => repository.status())
        .thenAnswer((_) async => OnDeviceAiStatus.downloadable);

    await Future.wait([prepare(), prepare()]);
    await prepare();

    verify(() => repository.status()).called(1);
    verify(() => repository.download()).called(1);
  });

  test('un errore non esce dallo use case', () async {
    when(() => repository.status()).thenThrow(Exception('AICore giù'));

    await expectLater(prepare(), completes);
  });
}
