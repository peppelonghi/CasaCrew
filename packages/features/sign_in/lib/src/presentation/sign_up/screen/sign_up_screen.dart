import 'package:flutter/material.dart';
import 'package:casacrew_design_system/casacrew_design_system.dart';
import '../../../../l10n/signin_localizations.dart';
import '../event/sign_up_event.dart';
import '../uimodel/sign_up_state.dart';
import '../viewmodel/sign_up_viewmodel.dart';

class SignUpScreen
    extends BaseScreen<SignUpViewModel, UiState<SignUpData>, SignUpIntent> {
  SignUpScreen({
    super.key,
    required SignUpViewModel viewModel,
  }) : super(
         viewModel: viewModel,
         compactBuilder: (_, state, vm, _) {
           final data = state.data;
           if (data == null) return const SizedBox.shrink();
           return _SignUpContent(
             data: data,
             errorMessage: state.error?.message,
             onIntent: (intent) => vm.dispatch(intent),
           );
         },
       );
}

class _SignUpContent extends StatefulWidget {
  const _SignUpContent({
    required this.data,
    this.errorMessage,
    required this.onIntent,
  });

  final SignUpData data;
  final String? errorMessage;
  final void Function(SignUpIntent intent) onIntent;

  @override
  State<_SignUpContent> createState() => _SignUpContentState();
}

class _SignUpContentState extends State<_SignUpContent> {
  late final TextEditingController _nameController = TextEditingController(
    text: widget.data.fullName,
  );
  late final TextEditingController _emailController = TextEditingController(
    text: widget.data.email,
  );
  late final TextEditingController _passwordController = TextEditingController(
    text: widget.data.password,
  );
  late final TextEditingController _confirmPasswordController =
      TextEditingController(text: widget.data.confirmPassword);

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = SigninLocalizations.of(context)!;
    final data = widget.data;
    final nameError =
        data.showValidationErrors && !data.isFullNameValid
            ? l10n.signUpInvalidName
            : null;
    final emailError =
        data.showValidationErrors && !data.isEmailValid
            ? l10n.signinInvalidEmail
            : null;
    final passwordError =
        data.showValidationErrors && !data.isPasswordValid
            ? l10n.signUpInvalidPasswordLength
            : null;
    final confirmPasswordError =
        data.showValidationErrors && !data.isConfirmPasswordValid
            ? l10n.signUpPasswordMismatch
            : null;

    return CrewBackdrop(
      child: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) => SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: IntrinsicHeight(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: CasacrewSpacing.kCasacrewSpacingM,
                    vertical: CasacrewSpacing.kCasacrewSpacingL,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      CrewAuthHeader(
                        heading: l10n.signUpHeading,
                        subtitle: l10n.signUpSubtitle,
                      ),
                      const SizedBox(height: CasacrewSpacing.kCasacrewSpacingL),
                      CrewFormCard(
                        fields: [
                          CrewTextField(
                            label: l10n.signUpNameLabel,
                            controller: _nameController,
                            hintText: l10n.signUpNameHint,
                            errorText: nameError,
                            keyboardType: TextInputType.name,
                            textInputAction: TextInputAction.next,
                            autofillHints: const [AutofillHints.name],
                            onChanged: (value) =>
                                widget.onIntent(SignUpFullNameChanged(value)),
                          ),
                          CrewTextField(
                            label: l10n.signinEmailLabel,
                            controller: _emailController,
                            hintText: l10n.signinEmailHint,
                            errorText: emailError,
                            keyboardType: TextInputType.emailAddress,
                            textInputAction: TextInputAction.next,
                            autofillHints: const [AutofillHints.email],
                            onChanged: (value) =>
                                widget.onIntent(SignUpEmailChanged(value)),
                          ),
                          CrewTextField(
                            label: l10n.signinPasswordLabel,
                            controller: _passwordController,
                            hintText: l10n.signUpPasswordHint,
                            helperText: l10n.signUpPasswordHelper,
                            errorText: passwordError,
                            isPassword: true,
                            textInputAction: TextInputAction.next,
                            autofillHints: const [AutofillHints.newPassword],
                            onChanged: (value) =>
                                widget.onIntent(SignUpPasswordChanged(value)),
                          ),
                          CrewTextField(
                            label: l10n.signUpConfirmPasswordLabel,
                            controller: _confirmPasswordController,
                            hintText: l10n.signUpConfirmPasswordHint,
                            errorText: confirmPasswordError,
                            isPassword: true,
                            textInputAction: TextInputAction.done,
                            autofillHints: const [AutofillHints.newPassword],
                            onChanged: (value) => widget.onIntent(
                              SignUpConfirmPasswordChanged(value),
                            ),
                          ),
                        ],
                        consent: CrewCheckbox(
                          value: data.consentAccepted,
                          onChanged: (value) =>
                              widget.onIntent(SignUpConsentChanged(value)),
                          label: l10n.signUpConsentLabel,
                        ),
                        submitLabel: l10n.signUpSubmit,
                        onSubmit: () =>
                            widget.onIntent(const SignUpSubmitted()),
                      ),
                      if (widget.errorMessage != null &&
                          widget.errorMessage!.isNotEmpty) ...[
                        const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
                        CrewInlineNotice(
                          message: widget.errorMessage!,
                          tone: CrewNoticeTone.error,
                        ),
                      ],
                      const Spacer(),
                      const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CrewText.bodyMedium(l10n.signUpAlreadyHaveAccount),
                          CrewButton(
                            label: l10n.signUpSignInAction,
                            style: CrewButtonStyle.text,
                            onPressed: () =>
                                widget.onIntent(const GoToSignIn()),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
