import 'dart:convert';
import 'dart:io';

import 'package:serverpod/serverpod.dart';

/// Sends transactional email via EmailJS REST API (`/api/v1.0/email/send`).
/// Reads keys from session passwords:
/// `EmailJS_ServiceID`, `EmailJS_TemplateID`, `EmailJS_PublicKey`, `EmailJS_PrivateKey`.
///
/// Template params passed to EmailJS include `email` (recipient), `password` (payload
/// string for your template — verification code / reset token context), plus helpers.
class EmailJsService {
  const EmailJsService._();

  static Future<bool> sendTemplateEmail(
    Session session, {
    required String toEmail,
    required String passwordFieldValue,
    required Map<String, String> extraTemplateParams,
  }) async {
    final serviceId = session.passwords['EmailJS_ServiceID'];
    final templateId = session.passwords['EmailJS_TemplateID'];
    final publicKey = session.passwords['EmailJS_PublicKey'];
    final privateKey = session.passwords['EmailJS_PrivateKey'];

    if (serviceId == null ||
        templateId == null ||
        publicKey == null ||
        serviceId.isEmpty ||
        templateId.isEmpty ||
        publicKey.isEmpty) {
      session.log('[EmailJS] Missing EmailJS_ServiceID, EmailJS_TemplateID or EmailJS_PublicKey.');
      return false;
    }

    final templateParams = <String, String>{
      'email': toEmail,
      'password': passwordFieldValue,
      ...extraTemplateParams,
    };

    final payload = <String, dynamic>{
      'service_id': serviceId,
      'template_id': templateId,
      'user_id': publicKey,
      'template_params': templateParams,
    };

    if (privateKey != null && privateKey.isNotEmpty) {
      payload['accessToken'] = privateKey;
    }

    final client = HttpClient();
    try {
      final request = await client.postUrl(
        Uri.parse('https://api.emailjs.com/api/v1.0/email/send'),
      );
      request.headers.contentType = ContentType.json;
      request.write(jsonEncode(payload));

      final response = await request.close();
      final body = await utf8.decodeStream(response);
      if (response.statusCode < 200 || response.statusCode >= 300) {
        session.log(
          '[EmailJS] Send failed status=${response.statusCode} body=$body',
          level: LogLevel.warning,
        );
        return false;
      }
      return true;
    } catch (error, stackTrace) {
      session.log(
        '[EmailJS] Error: $error',
        level: LogLevel.error,
        exception: error,
        stackTrace: stackTrace,
      );
      return false;
    } finally {
      client.close(force: true);
    }
  }
}
