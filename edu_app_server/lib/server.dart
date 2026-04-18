import 'dart:io';

import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/core.dart';
import 'package:serverpod_auth_idp_server/providers/email.dart';

import 'src/generated/endpoints.dart';
import 'src/generated/protocol.dart';
import 'src/services/emailjs_service.dart';
import 'src/web/routes/admin_login_route.dart';
import 'src/web/routes/admin_panel_route.dart';
import 'src/web/routes/admin_user_avatar_route.dart';
import 'src/web/routes/app_config_route.dart';
import 'src/web/routes/root_login_route.dart';

/// The starting point of the Serverpod server.
void run(List<String> args) async {
  // Initialize Serverpod and connect it with your generated code.
  final pod = Serverpod(args, Protocol(), Endpoints());

  // Initialize authentication services for the server.
  // Token managers will be used to validate and issue authentication keys,
  // and the identity providers will be the authentication options available for users.
  pod.initializeAuthServices(
    tokenManagerBuilders: [
      // Use JWT for authentication keys towards the server.
      JwtConfigFromPasswords(),
    ],
    identityProviderBuilders: [
      // Configure the email identity provider for email/password authentication.
      EmailIdpConfigFromPasswords(
        sendRegistrationVerificationCode: _sendRegistrationCode,
        sendPasswordResetVerificationCode: _sendPasswordResetCode,
      ),
    ],
  );

  pod.webServer.addRoute(RootLoginRoute(), '/');
  pod.webServer.addRoute(RootLoginRoute(), '/index.html');
  pod.webServer.addRoute(AdminLoginRoute(), '/admin/login');

  final staticRoot = Directory(Uri(path: 'web/static').toFilePath());
  pod.webServer.addRoute(StaticRoute.directory(staticRoot), '/static');

  // Setup the app config route.
  // We build this configuration based on the servers api url and serve it to
  // the flutter app.
  pod.webServer.addRoute(
    AppConfigRoute(apiConfig: pod.config.apiServer),
    '/edu/assets/assets/config.json',
  );

  pod.webServer.addRoute(AdminUserAvatarRoute(), '/admin/user-avatar');
  pod.webServer.addRoute(AdminPanelRoute(), '/admin');

  // Checks if the flutter web app has been built and serves it if it has.
  final appDir = Directory(Uri(path: 'web/edu').toFilePath());
  if (appDir.existsSync()) {
    pod.webServer.addRoute(
      FlutterRoute(
        Directory(
          Uri(path: 'web/edu').toFilePath(),
        ),
      ),
      '/edu',
    );
  } else {
    pod.webServer.addRoute(
      StaticRoute.file(
        File(
          Uri(path: 'web/pages/build_flutter_app.html').toFilePath(),
        ),
      ),
      '/edu/**',
    );
  }

  // Start the server.
  await pod.start();
}

Future<void> _sendRegistrationCode(
  Session session, {
  required String email,
  required UuidValue accountRequestId,
  required String verificationCode,
  required Transaction? transaction,
}) async {
  final success = await EmailJsService.sendTemplateEmail(
    session,
    toEmail: email,
    passwordFieldValue: verificationCode,
    extraTemplateParams: {
      'request_id': accountRequestId.uuid,
      'kind': 'registration',
    },
  );
  if (!success) {
    session.log('[EmailIdp] Registration code fallback ($email): $verificationCode');
  }
}

Future<void> _sendPasswordResetCode(
  Session session, {
  required String email,
  required UuidValue passwordResetRequestId,
  required String verificationCode,
  required Transaction? transaction,
}) async {
  final success = await EmailJsService.sendTemplateEmail(
    session,
    toEmail: email,
    passwordFieldValue: verificationCode,
    extraTemplateParams: {
      'request_id': passwordResetRequestId.uuid,
      'kind': 'password_reset',
    },
  );
  if (!success) {
    session.log('[EmailIdp] Password reset code fallback ($email): $verificationCode');
  }
}
