import 'dart:developer' as dev;

import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_network/casacrew_network.dart';
import 'package:injectable/injectable.dart';
import 'package:rxdart/rxdart.dart';
import '../auth/supabase_session_mapper.dart';

/// Provider-agnostic implementation of [SessionRepository] using [AuthRemoteDataSource]
/// and polymorphic [AuthStrategy].
@LazySingleton(as: SessionRepository)
class SessionRepositoryImpl implements SessionRepository {
  final AuthRemoteDataSource _remote;
  final CalendarRepository _calendarRepository;
  final _verified = BehaviorSubject<UserSession?>.seeded(null);

  SessionRepositoryImpl(this._remote, this._calendarRepository) {
    // Se la sessione Supabase finisce o cambia utente, l'accesso verificato
    // non vale più.
    _remote.watchSession().listen((dto) {
      if (dto == null || dto.userId != _verified.value?.userId) _setVerified(null);
    });
  }

  void _setVerified(UserSession? session) {
    if (session?.userId != _verified.value?.userId) _verified.add(session);
  }

  @override
  UserSession? get verifiedSession => _verified.value;

  @override
  Stream<UserSession?> watchVerifiedSession() => _verified.stream;

  @override
  Future<Result<UserSession>> signIn(AuthStrategy strategy) async {
    try {
      final session = await strategy.authenticate();
      // authenticate() ha già controllato l'invito (claimAndCheckAccess).
      _setVerified(session);
      return Success(session);
    } on NoInvitationException catch (e) {
      return Failure(NoInvitation(e.message));
    } on AuthRemoteException catch (e) {
      return Failure(GenericError(e.message));
    } catch (e) {
      return Failure(GenericError(e.toString()));
    }
  }

  @override
  Future<Result<UserSession>> signUp({
    required String email,
    required String password,
    String? fullName,
  }) async {
    try {
      final dto = await _remote.signUp(
        email: email,
        password: password,
        fullName: fullName,
      );
      if (dto == null) {
        return const Failure(
          GenericError('Sign up succeeded, check email for confirmation.'),
        );
      }
      return Success(mapAuthSessionDtoToDomain(dto));
    } on NoInvitationException catch (e) {
      return Failure(NoInvitation(e.message));
    } on AuthRemoteException catch (e) {
      return Failure(GenericError(e.message));
    } catch (e) {
      return Failure(GenericError(e.toString()));
    }
  }

  @override
  Future<Result<void>> resetPassword(String email) async {
    try {
      await _remote.resetPassword(email);
      return const Success(null);
    } on NoInvitationException catch (e) {
      return Failure(NoInvitation(e.message));
    } on AuthRemoteException catch (e) {
      return Failure(GenericError(e.message));
    } catch (e) {
      return Failure(GenericError(e.toString()));
    }
  }

  @override
  Future<Result<void>> signOut() async {
    try {
      _setVerified(null);
      await _remote.signOut();
      await _disconnectCalendarQuietly();
      return const Success(null);
    } on NoInvitationException catch (e) {
      return Failure(NoInvitation(e.message));
    } on AuthRemoteException catch (e) {
      return Failure(GenericError(e.message));
    } catch (e) {
      return Failure(GenericError(e.toString()));
    }
  }

  Future<void> _disconnectCalendarQuietly() async {
    final result = await _calendarRepository.disconnect();
    if (result is Failure<void>) {
      dev.log(
        'Calendar disconnect during signOut failed: ${result.error.message}',
        name: 'Casacrew.Calendar',
      );
    }
  }

  @override
  Future<Result<bool>> checkAccess() async {
    try {
      final hasAccess = await _remote.claimAndCheckAccess();
      if (!hasAccess) {
        _setVerified(null);
        await _remote.signOut();
      } else {
        _setVerified(currentSession);
      }
      return Success(hasAccess);
    } on NoInvitationException catch (e) {
      return Failure(NoInvitation(e.message));
    } on AuthRemoteException catch (e) {
      return Failure(GenericError(e.message));
    } catch (e) {
      return Failure(GenericError(e.toString()));
    }
  }

  @override
  UserSession? get currentSession {
    final dto = _remote.currentSession;
    return dto == null ? null : mapAuthSessionDtoToDomain(dto);
  }

  @override
  Stream<UserSession?> watchSession() {
    return _remote.watchSession().map(
      (dto) => dto == null ? null : mapAuthSessionDtoToDomain(dto),
    );
  }
}
