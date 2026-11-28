import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../config/supabase_constants.dart';
import 'auth_remote_data_source.dart';
import 'auth_session_dto.dart';
import 'supabase_auth_strategies.dart';

/// Supabase implementation of [AuthRemoteDataSource].
@LazySingleton(as: AuthRemoteDataSource)
class SupabaseAuthRemoteDataSource implements AuthRemoteDataSource {
  final SupabaseClient _supabase;

  SupabaseAuthRemoteDataSource(this._supabase);

  @override
  Future<AuthSessionDto> signIn(RemoteAuthStrategy strategy) async {
    debugPrint('[SupabaseAuth] signIn with ${strategy.runtimeType}');
    try {
      final session = await strategy.execute(_supabase);
      final hasAccess = await claimAndCheckAccess();
      if (!hasAccess) {
        await _supabase.auth.signOut();
        throw const NoInvitationException();
      }
      debugPrint('[SupabaseAuth] signIn success userId=${session.userId}');
      return session;
    } on AuthRemoteException {
      rethrow;
    } on AuthException catch (e) {
      debugPrint('[SupabaseAuth] AuthException: ${e.statusCode} ${e.message}');
      if (e.message.contains('no_invitation')) {
        throw const NoInvitationException();
      }
      throw AuthRemoteException(e.message);
    } catch (e, st) {
      debugPrint('[SupabaseAuth] signIn error: $e\n$st');
      rethrow;
    }
  }

  @override
  Future<AuthSessionDto?> signUp({
    required String email,
    required String password,
    String? fullName,
  }) async {
    debugPrint('[SupabaseAuth] signUp email=$email');
    try {
      final response = await _supabase.auth.signUp(
        email: email,
        password: password,
        data: fullName != null ? {'full_name': fullName} : null,
      );
      final user = response.user;
      final session = response.session;
      debugPrint(
        '[SupabaseAuth] signUp userId=${user?.id}, hasSession=${session != null}',
      );
      if (user == null || session == null) return null;
      final hasAccess = await claimAndCheckAccess();
      if (!hasAccess) {
        await _supabase.auth.signOut();
        throw const NoInvitationException();
      }
      return mapSupabaseUserToDto(user, overrideProvider: 'email');
    } on AuthRemoteException {
      rethrow;
    } on AuthException catch (e) {
      debugPrint('[SupabaseAuth] signUp AuthException: ${e.statusCode} ${e.message}');
      if (e.message.contains('no_invitation')) {
        throw const NoInvitationException();
      }
      throw AuthRemoteException(e.message);
    } catch (e, st) {
      debugPrint('[SupabaseAuth] signUp error: $e\n$st');
      rethrow;
    }
  }

  @override
  Future<bool> claimAndCheckAccess() async {
    final user = _supabase.auth.currentUser;
    if (user == null) {
      return false;
    }

    await _supabase.rpc(SupabaseRpc.claimInvitations);

    final rows = await _supabase
        .from(SupabaseTables.memberships)
        .select('${SupabaseColumns.organizationId}, ${SupabaseColumns.role}')
        .eq(SupabaseColumns.userId, user.id);

    return (rows as List).isNotEmpty;
  }

  @override
  Future<void> resetPassword(String email) async {
    debugPrint('[SupabaseAuth] resetPassword email=$email');
    try {
      await _supabase.auth.resetPasswordForEmail(email);
    } on AuthException catch (e) {
      debugPrint('[SupabaseAuth] resetPassword AuthException: ${e.message}');
      throw AuthRemoteException(e.message);
    }
  }

  @override
  Future<void> signOut() async {
    debugPrint('[SupabaseAuth] signOut');
    try {
      await _supabase.auth.signOut();
    } on AuthException catch (e) {
      debugPrint('[SupabaseAuth] signOut AuthException: ${e.message}');
      throw AuthRemoteException(e.message);
    }
  }

  @override
  AuthSessionDto? get currentSession {
    final user = _supabase.auth.currentUser;
    return user == null ? null : mapSupabaseUserToDto(user);
  }

  @override
  Stream<AuthSessionDto?> watchSession() {
    return _supabase.auth.onAuthStateChange.map((authState) {
      final user = authState.session?.user;
      return user == null ? null : mapSupabaseUserToDto(user);
    });
  }
}
