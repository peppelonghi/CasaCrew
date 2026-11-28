import 'package:casacrew_core/casacrew_core.dart';

sealed class SigninIntent extends UiIntent {
  const SigninIntent();
}

class InitSignin extends SigninIntent {
  const InitSignin();
}

class SigninEmailChanged extends SigninIntent {
  final String email;

  const SigninEmailChanged(this.email);
}

class SigninPasswordChanged extends SigninIntent {
  final String password;

  const SigninPasswordChanged(this.password);
}

class SigninSubmitted extends SigninIntent {
  const SigninSubmitted();
}

class SigninWithGoogleRequested extends SigninIntent {
  final String? idToken;
  final String? accessToken;

  const SigninWithGoogleRequested({
    this.idToken,
    this.accessToken,
  });
}

class ForgotPasswordRequested extends SigninIntent {
  const ForgotPasswordRequested();
}

class GoToSignUp extends SigninIntent {
  const GoToSignUp();
}
