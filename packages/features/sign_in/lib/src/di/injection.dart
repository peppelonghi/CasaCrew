import 'package:casacrew_signin/casacrew_signin.dart';
import 'package:injectable/injectable.dart';
import 'package:casacrew_core/casacrew_core.dart';
import 'package:casacrew_domain/casacrew_domain.dart';
import '../presentation/signin_view/viewmodel/signin_viewmodel.dart';
import '../presentation/sign_up/viewmodel/sign_up_viewmodel.dart';

@InjectableInit.microPackage()
void generateSigninModule() {}

@module
abstract class SigninInjectionModule {
  @injectable
  SigninViewModel signinViewModel(
    ConnectivityService connectivityService,
    SessionRepository sessionRepository,
    AuthStrategyFactory strategyFactory,
    SigninCoordinator coordinator,
  ) => SigninViewModel(
    connectivityService,
    sessionRepository,
    coordinator,
    strategyFactory,
  );

  @injectable
  SignUpViewModel signUpViewModel(
    ConnectivityService connectivityService,
    SessionRepository sessionRepository,
    SigninCoordinator coordinator,
  ) => SignUpViewModel(connectivityService, sessionRepository, coordinator);
  // MASON: screen-viewmodels (signin)
}
