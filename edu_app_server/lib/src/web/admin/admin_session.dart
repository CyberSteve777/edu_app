import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:serverpod/serverpod.dart';

const adminCookieName = 'edu_admin_session';

/// Signed cookie payload: `base64url(payload).base64url(hmac)` where payload is json {u, r, exp}.
class AdminSession {
  AdminSession._();

  static String signingSecret(Session session) {
    final s = session.passwords['AdminSessionSigningSecret'];
    if (s == null || s.isEmpty) {
      throw StateError('AdminSessionSigningSecret missing in passwords (shared).');
    }
    return s;
  }

  static String issueToken({
    required Session session,
    required String username,
    required String role,
    Duration ttl = const Duration(hours: 8),
  }) {
    final exp = DateTime.now().toUtc().add(ttl).millisecondsSinceEpoch ~/ 1000;
    final payload = jsonEncode({'u': username, 'r': role, 'exp': exp});
    final payloadB64 = base64Url.encode(utf8.encode(payload));
    final mac = Hmac(sha256, utf8.encode(signingSecret(session)));
    final sig = mac.convert(utf8.encode(payloadB64)).bytes;
    final sigB64 = base64Url.encode(sig);
    return '$payloadB64.$sigB64';
  }

  static ({String username, String role})? verify(Session session, String? rawToken) {
    if (rawToken == null || rawToken.isEmpty) return null;
    final parts = rawToken.split('.');
    if (parts.length != 2) return null;
    final payloadB64 = parts[0];
    final sigB64 = parts[1];
    final mac = Hmac(sha256, utf8.encode(signingSecret(session)));
    final expected = mac.convert(utf8.encode(payloadB64)).bytes;
    List<int> sig;
    try {
      sig = base64Url.decode(sigB64);
    } catch (_) {
      return null;
    }
    if (expected.length != sig.length) return null;
    for (var i = 0; i < expected.length; i++) {
      if (expected[i] != sig[i]) return null;
    }
    Map<String, dynamic> json;
    try {
      json = jsonDecode(utf8.decode(base64Url.decode(payloadB64))) as Map<String, dynamic>;
    } catch (_) {
      return null;
    }
    final exp = json['exp'];
    if (exp is! int) return null;
    final now = DateTime.now().toUtc().millisecondsSinceEpoch ~/ 1000;
    if (now > exp) return null;
    final u = json['u'];
    final r = json['r'];
    if (u is! String || r is! String) return null;
    return (username: u, role: r);
  }

  static String? readCookieFromRequest(Request request) {
    final raw = request.headers['cookie'];
    if (raw == null || raw.isEmpty) return null;
    final joined = raw.join('; ');
    for (final part in joined.split(';')) {
      final trimmed = part.trim();
      if (trimmed.startsWith('$adminCookieName=')) {
        return Uri.decodeComponent(trimmed.substring(adminCookieName.length + 1));
      }
    }
    return null;
  }

  static bool isSuper(String role) => role == 'super';

  static bool canCreateAdmins(String role) => role == 'super';
}
