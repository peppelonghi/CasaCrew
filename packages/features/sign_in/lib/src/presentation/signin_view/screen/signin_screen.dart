import 'package:flutter/material.dart';
import 'package:casacrew_design_system/casacrew_design_system.dart';
import '../../../../l10n/signin_localizations.dart';
import '../event/signin_event.dart';
import 'widgets/google_sign_in_button.dart';
import '../uimodel/signin_state.dart';
import '../viewmodel/signin_viewmodel.dart';

enum _SigninLayoutMode { compact, landscape, wide }

class SigninScreen
    extends BaseScreen<SigninViewModel, UiState<SigninData>, SigninIntent> {
  SigninScreen({super.key, required SigninViewModel viewModel})
    : super(
        viewModel: viewModel,
        compactBuilder: (_, state, vm, _) =>
            _buildContent(state, vm, _SigninLayoutMode.compact),
        compactLandscapeBuilder: (_, state, vm, _) =>
            _buildContent(state, vm, _SigninLayoutMode.landscape),
        mediumBuilder: (_, state, vm, _) =>
            _buildContent(state, vm, _SigninLayoutMode.wide),
        expandedBuilder: (_, state, vm, _) =>
            _buildContent(state, vm, _SigninLayoutMode.wide),
      );

  static Widget _buildContent(
    UiState<SigninData> state,
    SigninViewModel vm,
    _SigninLayoutMode mode,
  ) {
    final data = state.data;
    if (data == null) return const SizedBox.shrink();
    return _SigninContent(
      data: data,
      errorMessage: state.error?.message,
      onIntent: vm.dispatch,
      layoutMode: mode,
    );
  }
}

class _SigninContent extends StatefulWidget {
  const _SigninContent({
    required this.data,
    this.errorMessage,
    required this.onIntent,
    required this.layoutMode,
  });

  final SigninData data;
  final String? errorMessage;
  final void Function(SigninIntent intent) onIntent;
  final _SigninLayoutMode layoutMode;

  @override
  State<_SigninContent> createState() => _SigninContentState();
}

class _SigninContentState extends State<_SigninContent> {
  late final TextEditingController _emailController = TextEditingController(
    text: widget.data.email,
  );
  late final TextEditingController _passwordController = TextEditingController(
    text: widget.data.password,
  );

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Widget _buildHeader(SigninLocalizations l10n) => CrewAuthHeader(
    heading: l10n.signinHeading,
    subtitle: l10n.signinSubtitle,
  );

  Widget _buildFormSection(SigninLocalizations l10n) {
    final data = widget.data;
    final emailError = data.showValidationErrors && !data.isEmailValid
        ? l10n.signinInvalidEmail
        : null;
    final passwordError = data.showValidationErrors && !data.isPasswordValid
        ? l10n.signinInvalidPassword
        : null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        CrewFormCard(
          fields: [
            CrewTextField(
              label: l10n.signinEmailLabel,
              controller: _emailController,
              hintText: l10n.signinEmailHint,
              errorText: emailError,
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.next,
              autofillHints: const [AutofillHints.email],
              onChanged: (value) => widget.onIntent(SigninEmailChanged(value)),
            ),
            CrewTextField(
              label: l10n.signinPasswordLabel,
              controller: _passwordController,
              hintText: l10n.signinPasswordHint,
              errorText: passwordError,
              isPassword: true,
              textInputAction: TextInputAction.done,
              autofillHints: const [AutofillHints.password],
              onChanged: (value) =>
                  widget.onIntent(SigninPasswordChanged(value)),
            ),
          ],
          forgotLabel: l10n.signinForgotPassword,
          onForgotPressed: () =>
              widget.onIntent(const ForgotPasswordRequested()),
          submitLabel: l10n.signinSubmit,
          onSubmit: () => widget.onIntent(const SigninSubmitted()),
        ),
        const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
        GoogleSignInButton(
          label: l10n.signinWithGoogle,
          onPressed: () => widget.onIntent(const SigninWithGoogleRequested()),
          onIdToken: (idToken) =>
              widget.onIntent(SigninWithGoogleRequested(idToken: idToken)),
        ),
        if (widget.errorMessage != null && widget.errorMessage!.isNotEmpty) ...[
          const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
          CrewInlineNotice(
            message: widget.errorMessage!,
            tone: CrewNoticeTone.error,
          ),
        ],
      ],
    );
  }

  Widget _buildRegisterRow(SigninLocalizations l10n) => Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      CrewText.bodyMedium(l10n.signinNoAccount),
      CrewButton(
        label: l10n.signinRegisterAction,
        style: CrewButtonStyle.text,
        onPressed: () => widget.onIntent(const GoToSignUp()),
      ),
    ],
  );

  Widget _buildCompact(SigninLocalizations l10n) => LayoutBuilder(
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
                _buildHeader(l10n),
                const SizedBox(height: CasacrewSpacing.kCasacrewSpacingL),
                _buildFormSection(l10n),
                const Spacer(),
                const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
                _buildRegisterRow(l10n),
              ],
            ),
          ),
        ),
      ),
    ),
  );

  Widget _buildLandscape(SigninLocalizations l10n) => Padding(
    padding: const EdgeInsets.symmetric(
      horizontal: CasacrewSpacing.kCasacrewSpacingL,
      vertical: CasacrewSpacing.kCasacrewSpacingM,
    ),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(l10n),
              const SizedBox(height: CasacrewSpacing.kCasacrewSpacingL),
              _buildRegisterRow(l10n),
            ],
          ),
        ),
        const SizedBox(width: CasacrewSpacing.kCasacrewSpacingL),
        Expanded(
          child: SingleChildScrollView(
            child: _buildFormSection(l10n),
          ),
        ),
      ],
    ),
  );

  Widget _buildWide(SigninLocalizations l10n) => Center(
    child: SingleChildScrollView(
      padding: const EdgeInsets.all(CasacrewSpacing.kCasacrewSpacingXL),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: CrewBreakpoints.compactMax),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildHeader(l10n),
            const SizedBox(height: CasacrewSpacing.kCasacrewSpacingL),
            _buildFormSection(l10n),
            const SizedBox(height: CasacrewSpacing.kCasacrewSpacingM),
            _buildRegisterRow(l10n),
          ],
        ),
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final l10n = SigninLocalizations.of(context)!;

    return CrewBackdrop(
      child: SafeArea(
        child: switch (widget.layoutMode) {
          _SigninLayoutMode.compact => _buildCompact(l10n),
          _SigninLayoutMode.landscape => _buildLandscape(l10n),
          _SigninLayoutMode.wide => _buildWide(l10n),
        },
      ),
    );
  }
}
