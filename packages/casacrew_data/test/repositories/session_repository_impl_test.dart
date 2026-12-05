import 'dart:async';

import 'package:casacrew_data/src/repositories/session_repository_impl.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_network/casacrew_network.dart';
import 'package:casacrew_test_utils/casacrew_test_utils.dart';

class MockAuthRemoteDataSource extends Mock implements AuthRemoteDataSource {}

class MockCalendarRepository extends Mock implements CalendarRepository {}

class SessionRepositoryImplTest extends BaseTest {
  late MockAuthRemoteDataSource remote;
  late MockCalendarRepository calendarRepository;
  late StreamController<AuthSessionDto?> sessionController;
  late SessionRepositoryImpl repository;

  @override
  void setUpEach() {
    remote = MockAuthRemoteDataSource();
    calendarRepository = MockCalendarRepository();
    sessionController = StreamController<AuthSessionDto?>.broadcast();
    when(() => remote.watchSession()).thenAnswer((_) => sessionController.stream);
    when(() => remote.signOut()).thenAnswer((_) async {});
    when(
      () => calendarRepository.disconnect(),
    ).thenAnswer((_) async => const Success(null));
    repository = SessionRepositoryImpl(remote, calendarRepository);
  }

  @override
  Future<void> tearDownEach() async {
    await sessionController.close();
    await super.tearDownEach();
  }

  @override
  void tests() {
    test('signOut disconnects Google Calendar as well', () async {
      final result = await repository.signOut();

      expect(result, isA<Success<void>>());
      verify(() => remote.signOut()).called(1);
      verify(() => calendarRepository.disconnect()).called(1);
    });

    test('signOut succeeds even if calendar disconnect fails', () async {
      when(
        () => calendarRepository.disconnect(),
      ).thenAnswer((_) async => const Failure(GenericError('gms error')));

      final result = await repository.signOut();

      expect(result, isA<Success<void>>());
      verify(() => remote.signOut()).called(1);
    });
  }
}

void main() => SessionRepositoryImplTest().run();
