import 'package:serverpod/serverpod.dart';

import '../admin/admin_password.dart';
import '../admin/admin_session.dart';
import '../../generated/admin/junior_admin.dart';

/// POST /admin/login — проверка главного или младшего администратора, cookie-сессия.
class AdminLoginRoute extends Route {
  AdminLoginRoute() : super(methods: {Method.post});

  static Map<String, String> _parseForm(String body) {
    final m = <String, String>{};
    if (body.isEmpty) return m;
    for (final part in body.split('&')) {
      final i = part.indexOf('=');
      if (i <= 0) continue;
      final k = Uri.decodeQueryComponent(part.substring(0, i));
      final v = Uri.decodeQueryComponent(part.substring(i + 1));
      m[k] = v;
    }
    return m;
  }

  @override
  Future<Result> handleCall(Session session, Request request) async {
    final raw = await request.readAsString();
    final form = _parseForm(raw);
    final username = form['username']?.trim() ?? '';
    final password = form['password'] ?? '';
    if (username.isEmpty || password.isEmpty) {
      return Response.found(Uri(path: '/'));
    }

    final mainU = session.passwords['MainAdminUsername']?.trim();
    final mainP = session.passwords['MainAdminPassword'] ?? '';
    String role;
    if (mainU != null && mainU.isNotEmpty && username == mainU && password == mainP) {
      role = 'super';
    } else {
      final row = await JuniorAdmin.db.findFirstRow(
        session,
        where: (t) => t.username.equals(username),
      );
      if (row == null || !adminVerifyPassword(session, password, row.passwordHash)) {
        return Response.found(Uri(path: '/'));
      }
      role = 'junior';
    }

    final token = AdminSession.issueToken(session: session, username: username, role: role);
    final cookieVal = Uri.encodeComponent(token);
    const maxAge = 8 * 3600;
    return Response.found(
      Uri(path: '/admin'),
      headers: Headers.fromMap({
        'set-cookie': [
          '$adminCookieName=$cookieVal; Path=/; HttpOnly; SameSite=Lax; Max-Age=$maxAge',
        ],
      }),
      body: Body.empty(),
    );
  }
}
