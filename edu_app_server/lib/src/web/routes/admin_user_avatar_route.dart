import 'dart:typed_data';

import 'package:serverpod/serverpod.dart';

import '../admin/admin_session.dart';
import '../../generated/lms/app_user_profile.dart';
import '../../services/edu_file_storage.dart';

/// GET /admin/user-avatar?profileId=… — миниатюра аватара для таблицы админки (по cookie).
class AdminUserAvatarRoute extends Route {
  AdminUserAvatarRoute() : super(methods: {Method.get});

  @override
  Future<Result> handleCall(Session session, Request request) async {
    final token = AdminSession.readCookieFromRequest(request);
    if (AdminSession.verify(session, token) == null) {
      return Response.forbidden(body: Body.empty());
    }
    final rawId = request.url.queryParameters['profileId'];
    final id = int.tryParse(rawId ?? '');
    if (id == null) {
      return Response.badRequest(body: Body.empty());
    }
    final profile = await AppUserProfile.db.findById(session, id);
    if (profile == null) {
      return Response.notFound(body: Body.empty());
    }
    final key = profile.avatarStorageKey?.trim();
    if (key == null || key.isEmpty) {
      return Response.notFound(body: Body.empty());
    }
    final bytes = await EduFileStorage.fromSession(session).readBytes(session, key);
    if (bytes == null || bytes.isEmpty) {
      return Response.notFound(body: Body.empty());
    }
    return Response.ok(body: Body.fromData(Uint8List.fromList(bytes)));
  }
}
