/// Form state for [SignUpScreen].
class SignUpData {
  final String fullName;
  final String email;
  final String password;
  final String confirmPassword;
  final bool consentAccepted;
  final bool showValidationErrors;

  const SignUpData({
    this.fullName = '',
    this.email = '',
    this.password = '',
    this.confirmPassword = '',
    this.consentAccepted = false,
    this.showValidationErrors = false,
  });

  bool get isFullNameValid => fullName.trim().isNotEmpty;

  bool get isEmailValid {
    final trimmed = email.trim();
    return trimmed.contains('@') && trimmed.contains('.');
  }

  bool get isPasswordValid => password.length >= 8;

  bool get isConfirmPasswordValid =>
      confirmPassword.isNotEmpty && confirmPassword == password;

  bool get canSubmit =>
      isFullNameValid &&
      isEmailValid &&
      isPasswordValid &&
      isConfirmPasswordValid &&
      consentAccepted;

  SignUpData copyWith({
    String? fullName,
    String? email,
    String? password,
    String? confirmPassword,
    bool? consentAccepted,
    bool? showValidationErrors,
  }) => SignUpData(
    fullName: fullName ?? this.fullName,
    email: email ?? this.email,
    password: password ?? this.password,
    confirmPassword: confirmPassword ?? this.confirmPassword,
    consentAccepted: consentAccepted ?? this.consentAccepted,
    showValidationErrors: showValidationErrors ?? this.showValidationErrors,
  );
}
