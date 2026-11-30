import 'package:casacrew_common/casacrew_common.dart';
import '../auth/auth_strategy.dart';
import '../models/user_session.dart';

/// Domain contract for user authentication and session lifecycle.
abstract class SessionRepository {
  /// Signs in using the provided [AuthStrategy].
  Future<Result<UserSession>> signIn(AuthStrategy strategy);

  /// Creates a new account with email and password.
  Future<Result<UserSession>> signUp({
    required String email,
    required String password,
    String? fullName,
  });

  /// Sends a password reset email.
  Future<Result<void>> resetPassword(String email);

  /// Signs out the current user.
  Future<Result<void>> signOut();

  /// Claims pending invitations and checks whether the current user has access.
  Future<Result<bool>> checkAccess();

  /// Returns the current active session, if any.
  UserSession? get currentSession;

  /// Emits session changes over time (`null` when signed out).
  Stream<UserSession?> watchSession();

  /// La sessione **con accesso verificato** (invito accettato, fa parte di
  /// un'agenzia): dopo un `signIn` riuscito o un `checkAccess` positivo.
  /// `null` finché non è verificata e dopo il logout.
  UserSession? get verifiedSession;

  /// Come [verifiedSession], nel tempo: emette subito il valore attuale.
  /// Il database del dispositivo si apre solo per questa sessione.
  Stream<UserSession?> watchVerifiedSession();
}
