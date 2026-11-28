/// Form state for [SigninScreen].
class SigninData {
  final String email;
  final String password;
  final bool showValidationErrors;

  const SigninData({
    this.email = '',
    this.password = '',
    this.showValidationErrors = false,
  });

  bool get isEmailValid {
    final trimmed = email.trim();
    return trimmed.contains('@') && trimmed.contains('.');
  }

  bool get isPasswordValid => password.isNotEmpty;

  bool get canSubmit => isEmailValid && isPasswordValid;

  SigninData copyWith({
    String? email,
    String? password,
    bool? showValidationErrors,
  }) => SigninData(
    email: email ?? this.email,
    password: password ?? this.password,
    showValidationErrors: showValidationErrors ?? this.showValidationErrors,
  );
}
