import 'package:casacrew_domain/casacrew_domain.dart';
import 'package:casacrew_network/casacrew_network.dart';
import 'package:injectable/injectable.dart';
import 'supabase_session_mapper.dart';

/// Concrete [AuthStrategy] for email & password authentication.
class EmailAuthStrategy implements AuthStrategy {
  final AuthRemoteDataSource _remote;
  final String email;
  final String password;

  const EmailAuthStrategy(
    this._remote, {
    required this.email,
    required this.password,
  });

  @override
  Future<UserSession> authenticate() async {
    final dto = await _remote.signIn(
      SupabaseEmailAuthStrategy(email: email, password: password),
    );
    return mapAuthSessionDtoToDomain(dto);
  }
}

/// Concrete [AuthStrategy] for Google authentication.
class GoogleAuthStrategy implements AuthStrategy {
  final AuthRemoteDataSource _remote;
  final GoogleNativeLoginClient? _nativeLoginClient;
  final String? idToken;
  final String? accessToken;

  const GoogleAuthStrategy(
    this._remote, {
    GoogleNativeLoginClient? nativeLoginClient,
    this.idToken,
    this.accessToken,
  }) : _nativeLoginClient = nativeLoginClient;

  @override
  Future<UserSession> authenticate() async {
    final dto = await _remote.signIn(
      SupabaseGoogleAuthStrategy(
        idToken: idToken,
        accessToken: accessToken,
        nativeLoginClient: _nativeLoginClient,
      ),
    );
    return mapAuthSessionDtoToDomain(dto);
  }
}

/// Data-layer implementation of [AuthStrategyFactory].
@LazySingleton(as: AuthStrategyFactory)
class AuthStrategyFactoryImpl implements AuthStrategyFactory {
  final AuthRemoteDataSource _remote;
  final GoogleNativeLoginClient _nativeLoginClient;

  AuthStrategyFactoryImpl(this._remote, this._nativeLoginClient);

  @override
  AuthStrategy emailPassword({
    required String email,
    required String password,
  }) => EmailAuthStrategy(_remote, email: email, password: password);

  @override
  AuthStrategy google({
    String? idToken,
    String? accessToken,
  }) => GoogleAuthStrategy(
    _remote,
    nativeLoginClient: _nativeLoginClient,
    idToken: idToken,
    accessToken: accessToken,
  );
}
