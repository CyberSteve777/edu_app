import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:edu_app_flutter/l10n/app_localizations.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/di/service_locator.dart';
import '../../../main.dart';
import '../../lms/data/university_repository.dart';
import 'widgets/ru_email_auth_flow.dart';

const _kPendingInviteCode = 'edu_pending_invite_code';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool _authenticated = false;
  final _codeController = TextEditingController();
  bool _inviteMode = false;
  bool? _inviteValid;
  String? _inviteEmailHint;
  late final EmailAuthController _emailAuth;

  void _onEmailAuthUi() {
    if (!mounted) return;
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    _authenticated = client.auth.isAuthenticated;
    client.auth.authInfoListenable.addListener(_onAuthUpdated);
    _emailAuth = EmailAuthController(
      client: client,
      startScreen: EmailFlowScreen.login,
      onError: (error) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('$error')),
        );
      },
    );
    _emailAuth.addListener(_onEmailAuthUi);
  }

  @override
  void dispose() {
    _emailAuth.removeListener(_onEmailAuthUi);
    _emailAuth.dispose();
    client.auth.authInfoListenable.removeListener(_onAuthUpdated);
    _codeController.dispose();
    super.dispose();
  }

  Future<void> _onAuthUpdated() async {
    if (!mounted) return;
    setState(() {
      _authenticated = client.auth.isAuthenticated;
    });
    if (_authenticated) {
      await _tryClaimInvite();
      if (!mounted) return;
      context.go('/dashboard');
    }
  }

  Future<void> _tryClaimInvite() async {
    final prefs = await SharedPreferences.getInstance();
    final code = prefs.getString(_kPendingInviteCode);
    if (code == null || code.isEmpty) return;
    try {
      await client.lms.claimInvite(code);
      await prefs.remove(_kPendingInviteCode);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('$e')),
        );
      }
    }
  }

  Future<void> _validateInvite() async {
    final raw = _codeController.text.trim().toUpperCase();
    final l10n = AppLocalizations.of(context);
    final repo = locator<UniversityRepository>();
    try {
      final preview = await repo.validateInviteCode(raw);
      if (!mounted) return;
      if (!preview.valid) {
        setState(() {
          _inviteValid = false;
          _inviteEmailHint = null;
        });
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.inviteInvalid)));
        return;
      }
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_kPendingInviteCode, raw);
      setState(() {
        _inviteValid = true;
        _inviteEmailHint = preview.registeredEmail;
      });
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('$e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = ColorScheme.fromSeed(seedColor: const Color(0xFF0B3A68));

    if (_authenticated) {
      return const SizedBox.shrink();
    }

    return Theme(
      data: ThemeData(colorScheme: scheme, useMaterial3: true),
      child: Scaffold(
        body: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: Card(
              margin: const EdgeInsets.all(24),
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      l10n.appTitle,
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: scheme.primary,
                          ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      l10n.loginSubtitle,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: scheme.onSurfaceVariant),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 20),
                    if (_inviteMode) ...[
                      Text(l10n.registrationFlowHint, style: Theme.of(context).textTheme.bodySmall),
                      const SizedBox(height: 8),
                      TextField(
                        controller: _codeController,
                        decoration: InputDecoration(
                          labelText: l10n.inviteCodeLabel,
                          border: const OutlineInputBorder(),
                          counterText: '',
                        ),
                        maxLength: 20,
                        inputFormatters: [
                          FilteringTextInputFormatter.allow(RegExp(r'[A-Za-z0-9]')),
                          TextInputFormatter.withFunction((oldValue, newValue) {
                            return TextEditingValue(
                              text: newValue.text.toUpperCase(),
                              selection: newValue.selection,
                            );
                          }),
                        ],
                        textCapitalization: TextCapitalization.characters,
                      ),
                      const SizedBox(height: 8),
                      FilledButton(
                        onPressed: _validateInvite,
                        child: Text(l10n.inviteValidate),
                      ),
                      if (_inviteValid == true && _inviteEmailHint != null) ...[
                        const SizedBox(height: 12),
                        Text(
                          l10n.inviteValidEmailHint(_inviteEmailHint!),
                          style: TextStyle(color: scheme.primary, fontWeight: FontWeight.w500),
                        ),
                      ],
                      const SizedBox(height: 8),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: TextButton(
                          onPressed: () async {
                            setState(() {
                              _inviteMode = false;
                              _inviteValid = null;
                              _inviteEmailHint = null;
                            });
                            final prefs = await SharedPreferences.getInstance();
                            await prefs.remove(_kPendingInviteCode);
                          },
                          child: Text(l10n.authBackToSignIn),
                        ),
                      ),
                    ],
                    if (!_inviteMode || _inviteValid == true) ...[
                      if (_inviteValid == true) const SizedBox(height: 16),
                      RuEmailAuthFlow(
                        controller: _emailAuth,
                        colorScheme: scheme,
                        onRegisterByInvite: () {
                          setState(() {
                            _inviteMode = true;
                            _inviteValid = null;
                            _inviteEmailHint = null;
                          });
                        },
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
