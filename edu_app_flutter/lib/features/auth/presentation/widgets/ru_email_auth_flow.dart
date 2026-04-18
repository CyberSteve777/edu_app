import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:edu_app_flutter/l10n/app_localizations.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';
import 'package:serverpod_auth_idp_flutter/widgets.dart' as idp;

/// Полный поток email-аутентификации на русском (или по l10n), без SignInWidget.
class RuEmailAuthFlow extends StatefulWidget {
  const RuEmailAuthFlow({
    super.key,
    required this.controller,
    required this.colorScheme,
    this.onRegisterByInvite,
  });

  final EmailAuthController controller;
  final ColorScheme colorScheme;

  /// Если задано, кнопка «Регистрация» на экране входа вызывает это вместо email-регистрации (например, ввод кода приглашения).
  final VoidCallback? onRegisterByInvite;

  @override
  State<RuEmailAuthFlow> createState() => _RuEmailAuthFlowState();
}

class _RuEmailAuthFlowState extends State<RuEmailAuthFlow> {
  final _verifyFocus = FocusNode();

  EmailAuthController get c => widget.controller;

  @override
  void initState() {
    super.initState();
    c.addListener(_onCtrl);
    c.verificationCodeController.addListener(_onCtrl);
  }

  void _onCtrl() {
    if (!mounted) return;
    setState(() {});
    if (c.state == EmailAuthState.error &&
        (c.currentScreen == EmailFlowScreen.verifyRegistration ||
            c.currentScreen == EmailFlowScreen.verifyPasswordReset)) {
      _verifyFocus.requestFocus();
    }
  }

  @override
  void dispose() {
    c.verificationCodeController.removeListener(_onCtrl);
    c.removeListener(_onCtrl);
    _verifyFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = widget.colorScheme;

    return Theme(
      data: Theme.of(context).copyWith(
        extensions: <ThemeExtension<dynamic>>[
          AuthIdpTheme.defaultTheme(borderColor: scheme.primary),
        ],
      ),
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 250),
        child: KeyedSubtree(
          key: ValueKey(c.currentScreen),
          child: _buildScreen(context, l10n, scheme),
        ),
      ),
    );
  }

  Widget _buildScreen(BuildContext context, AppLocalizations l10n, ColorScheme scheme) {
    return switch (c.currentScreen) {
      EmailFlowScreen.login => _login(context, l10n, scheme),
      EmailFlowScreen.startRegistration => _startRegistration(context, l10n, scheme),
      EmailFlowScreen.verifyRegistration => _verify(context, l10n, scheme, registration: true),
      EmailFlowScreen.completeRegistration => _setPassword(
        context,
        l10n,
        scheme,
        title: l10n.authSetPasswordTitle,
        actionLabel: l10n.authCompleteRegister,
        onSubmitAsync: c.finishRegistration,
        bottom: TextButton(
          onPressed: c.isLoading ? null : () => c.navigateTo(EmailFlowScreen.startRegistration),
          child: Text(l10n.authBackToRegister),
        ),
      ),
      EmailFlowScreen.requestPasswordReset => _requestReset(context, l10n, scheme),
      EmailFlowScreen.verifyPasswordReset => _verify(context, l10n, scheme, registration: false),
      EmailFlowScreen.completePasswordReset => _setPassword(
        context,
        l10n,
        scheme,
        title: l10n.authNewPasswordTitle,
        actionLabel: l10n.authSaveNewPassword,
        onSubmitAsync: c.finishPasswordReset,
        bottom: TextButton(
          onPressed: c.isLoading ? null : () => c.navigateTo(EmailFlowScreen.login),
          child: Text(l10n.authBackToSignIn),
        ),
      ),
    };
  }

  InputDecoration _fieldDec(String label, {String? error}) {
    return InputDecoration(
      labelText: label,
      errorText: error,
      border: const OutlineInputBorder(),
    );
  }

  Widget _login(BuildContext context, AppLocalizations l10n, ColorScheme scheme) {
    final emailErr = c.error is InvalidEmailException ? c.errorMessage : null;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          l10n.authSignIn,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: scheme.primary,
              ),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: c.emailController,
          enabled: !c.isLoading,
          keyboardType: TextInputType.emailAddress,
          autofillHints: const [AutofillHints.email],
          decoration: _fieldDec(l10n.authEmail, error: emailErr),
          inputFormatters: [
            FilteringTextInputFormatter.deny(RegExp(r'[\s()<>[\]\\,;:]')),
          ],
        ),
        const SizedBox(height: 12),
        idp.PasswordField(
          labelText: l10n.authPassword,
          controller: c.passwordController,
          isLoading: c.isLoading,
        ),
        if (c.state == EmailAuthState.error && c.error is! InvalidEmailException) ...[
          const SizedBox(height: 8),
          Text(c.errorMessage ?? '', style: TextStyle(color: scheme.error, fontSize: 13)),
        ],
        const SizedBox(height: 8),
        Align(
          alignment: Alignment.centerRight,
          child: TextButton(
            onPressed: c.isLoading ? null : () => c.navigateTo(EmailFlowScreen.requestPasswordReset),
            child: Text(l10n.authForgotPassword),
          ),
        ),
        const SizedBox(height: 4),
        FilledButton(
          onPressed: c.isLoading ||
                  c.emailController.text.isEmpty ||
                  c.passwordController.text.isEmpty ||
                  c.state != EmailAuthState.idle
              ? null
              : () => unawaited(c.login()),
          child: c.isLoading && c.currentScreen == EmailFlowScreen.login
              ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2))
              : Text(l10n.authSignIn),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(l10n.authNoAccount),
            TextButton(
              onPressed: c.isLoading
                  ? null
                  : () {
                      if (widget.onRegisterByInvite != null) {
                        widget.onRegisterByInvite!();
                      } else {
                        c.navigateTo(EmailFlowScreen.startRegistration);
                      }
                    },
              child: Text(l10n.authSignUp),
            ),
          ],
        ),
      ],
    );
  }

  Widget _startRegistration(BuildContext context, AppLocalizations l10n, ColorScheme scheme) {
    final emailErr = c.error is InvalidEmailException ? c.errorMessage : null;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          l10n.authRegisterTitle,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: scheme.primary,
              ),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: c.emailController,
          enabled: !c.isLoading,
          keyboardType: TextInputType.emailAddress,
          decoration: _fieldDec(l10n.authEmail, error: emailErr),
          inputFormatters: [
            FilteringTextInputFormatter.deny(RegExp(r'[\s()<>[\]\\,;:]')),
          ],
        ),
        if (c.state == EmailAuthState.error && c.error is! InvalidEmailException) ...[
          const SizedBox(height: 8),
          Text(c.errorMessage ?? '', style: TextStyle(color: scheme.error, fontSize: 13)),
        ],
        const SizedBox(height: 16),
        FilledButton(
          onPressed: c.isLoading || c.emailController.text.isEmpty || c.state != EmailAuthState.idle
              ? null
              : () => unawaited(c.startRegistration()),
          child: c.isLoading ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2)) : Text(l10n.authContinue),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(l10n.authHasAccount),
            TextButton(
              onPressed: c.isLoading ? null : () => c.navigateTo(EmailFlowScreen.login),
              child: Text(l10n.authSignInShort),
            ),
          ],
        ),
      ],
    );
  }

  Widget _verify(BuildContext context, AppLocalizations l10n, ColorScheme scheme, {required bool registration}) {
    final title = registration ? l10n.authVerifyRegistrationTitle : l10n.authVerifyResetTitle;
    void submit() {
      if (registration) {
        unawaited(c.verifyRegistrationCode());
      } else {
        unawaited(c.verifyPasswordResetCode());
      }
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: scheme.primary,
              ),
        ),
        const SizedBox(height: 8),
        Text(l10n.authVerificationHint, style: Theme.of(context).textTheme.bodyMedium),
        const SizedBox(height: 12),
        idp.VerificationCodeInput(
          focusNode: _verifyFocus,
          verificationCodeController: c.verificationCodeController,
          onCompleted: submit,
          isLoading: c.isLoading,
          length: 8,
          keyboardType: TextInputType.number,
          allowedLetterCase: idp.LetterCase.lowercase,
          allowedCharactersPattern: RegExp(r'[1-9]'),
        ),
        if (c.state == EmailAuthState.error) ...[
          const SizedBox(height: 8),
          Text(c.errorMessage ?? '', style: TextStyle(color: scheme.error, fontSize: 13)),
        ],
        const SizedBox(height: 8),
        TextButton(
          onPressed: c.isLoading ? null : () => unawaited(c.resendVerificationCode()),
          child: Text(l10n.authResendCode),
        ),
        FilledButton(
          onPressed: c.isLoading || c.verificationCodeController.text.length < 8 ? null : submit,
          child: c.isLoading ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2)) : Text(l10n.authVerify),
        ),
        TextButton(
          onPressed: c.isLoading ? null : () => c.navigateTo(EmailFlowScreen.login),
          child: Text(l10n.authBackToSignIn),
        ),
      ],
    );
  }

  Widget _requestReset(BuildContext context, AppLocalizations l10n, ColorScheme scheme) {
    final emailErr = c.error is InvalidEmailException ? c.errorMessage : null;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          l10n.authResetTitle,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: scheme.primary,
              ),
        ),
        const SizedBox(height: 8),
        Text(l10n.authResetHint, style: Theme.of(context).textTheme.bodyMedium),
        const SizedBox(height: 12),
        TextField(
          controller: c.emailController,
          enabled: !c.isLoading,
          keyboardType: TextInputType.emailAddress,
          decoration: _fieldDec(l10n.authEmail, error: emailErr),
          inputFormatters: [
            FilteringTextInputFormatter.deny(RegExp(r'[\s()<>[\]\\,;:]')),
          ],
        ),
        if (c.state == EmailAuthState.error && c.error is! InvalidEmailException) ...[
          const SizedBox(height: 8),
          Text(c.errorMessage ?? '', style: TextStyle(color: scheme.error, fontSize: 13)),
        ],
        const SizedBox(height: 16),
        FilledButton(
          onPressed: c.isLoading || c.emailController.text.isEmpty || c.state != EmailAuthState.idle
              ? null
              : () => unawaited(c.startPasswordReset()),
          child: c.isLoading ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2)) : Text(l10n.authRequestReset),
        ),
        TextButton(
          onPressed: c.isLoading ? null : () => c.navigateTo(EmailFlowScreen.login),
          child: Text(l10n.authBackToSignIn),
        ),
      ],
    );
  }

  Widget _setPassword(
    BuildContext context,
    AppLocalizations l10n,
    ColorScheme scheme, {
    required String title,
    required String actionLabel,
    required Future<void> Function() onSubmitAsync,
    required Widget bottom,
  }) {
    final reqs = c.passwordRequirements;
    final pwd = c.passwordController.text;
    final ok = reqs.isValid(pwd);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: scheme.primary,
              ),
        ),
        const SizedBox(height: 12),
        idp.PasswordField(
          labelText: l10n.authPassword,
          controller: c.passwordController,
          isLoading: c.isLoading,
        ),
        if (reqs.isNotEmpty) ...[
          const SizedBox(height: 8),
          idp.PasswordRequirements(password: pwd, requirements: reqs),
        ],
        if (c.state == EmailAuthState.error) ...[
          const SizedBox(height: 8),
          Text(c.errorMessage ?? '', style: TextStyle(color: scheme.error, fontSize: 13)),
        ],
        const SizedBox(height: 16),
        FilledButton(
          onPressed: c.isLoading || !ok ? null : () => unawaited(onSubmitAsync()),
          child: c.isLoading ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2)) : Text(actionLabel),
        ),
        bottom,
      ],
    );
  }
}
