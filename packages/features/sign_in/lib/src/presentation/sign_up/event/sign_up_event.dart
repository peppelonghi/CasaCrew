import 'package:casacrew_core/casacrew_core.dart';

sealed class SignUpIntent extends UiIntent {
  const SignUpIntent();
}

class InitSignUp extends SignUpIntent {
  const InitSignUp();
}

class SignUpFullNameChanged extends SignUpIntent {
  final String fullName;

  const SignUpFullNameChanged(this.fullName);
}

class SignUpEmailChanged extends SignUpIntent {
  final String email;

  const SignUpEmailChanged(this.email);
}

class SignUpPasswordChanged extends SignUpIntent {
  final String password;

  const SignUpPasswordChanged(this.password);
}

class SignUpConfirmPasswordChanged extends SignUpIntent {
  final String confirmPassword;

  const SignUpConfirmPasswordChanged(this.confirmPassword);
}

class SignUpConsentChanged extends SignUpIntent {
  final bool accepted;

  const SignUpConsentChanged(this.accepted);
}

class SignUpSubmitted extends SignUpIntent {
  const SignUpSubmitted();
}

class GoToSignIn extends SignUpIntent {
  const GoToSignIn();
}
