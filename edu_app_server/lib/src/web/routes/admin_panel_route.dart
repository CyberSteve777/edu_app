import 'dart:math';

import 'package:serverpod/serverpod.dart';

import '../admin/admin_password.dart';
import '../admin/admin_session.dart';
import '../../generated/admin/junior_admin.dart';
import '../../generated/lms/app_user_profile.dart';
import '../../generated/lms/course_info.dart';
import '../../generated/lms/course_quiz.dart';
import '../../generated/lms/course_student.dart';
import '../../generated/lms/course_teacher.dart';
import '../../generated/lms/learning_material.dart';
import '../../generated/lms/registration_invite.dart';
import '../../generated/lms/student.dart';
import '../../generated/lms/teacher.dart';

/// Панель администратора (стиль боковой колонки как в React-шаблоне). Доступ по cookie после POST /admin/login.
class AdminPanelRoute extends Route {
  AdminPanelRoute() : super(methods: {Method.get, Method.post});

  @override
  Future<Result> handleCall(Session session, Request request) async {
    if (request.method == Method.get && request.url.queryParameters['logout'] == '1') {
      return Response.found(
        Uri(path: '/'),
        headers: Headers.fromMap({
          'set-cookie': [
            '$adminCookieName=; Path=/; HttpOnly; SameSite=Lax; Max-Age=0',
          ],
        }),
        body: Body.empty(),
      );
    }

    final token = AdminSession.readCookieFromRequest(request);
    final auth = AdminSession.verify(session, token);
    if (auth == null) {
      return Response.found(Uri(path: '/'));
    }

    if (request.method == Method.post) {
      final raw = await request.readAsString();
      final form = _parseForm(raw);
      String? message;
      String? err;
      try {
        message = await _handleAction(session, auth.role, form);
      } catch (e) {
        err = '$e';
      }
      return _page(session, role: auth.role, username: auth.username, message: message, error: err);
    }

    return _page(session, role: auth.role, username: auth.username);
  }

  static String _esc(String s) {
    return s
        .replaceAll('&', '&amp;')
        .replaceAll('<', '&lt;')
        .replaceAll('>', '&gt;')
        .replaceAll('"', '&quot;');
  }

  static String _fioAppUser(AppUserProfile? u) {
    if (u == null) return '—';
    final s = '${u.surname ?? ''} ${u.name ?? ''} ${u.patronymic ?? ''}'.trim();
    if (s.isNotEmpty) return s;
    final em = u.accountEmail?.trim();
    if (em != null && em.isNotEmpty) return em;
    return u.userIdentifier;
  }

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

  static String? _trimOrNull(String? v) {
    final t = v?.trim();
    if (t == null || t.isEmpty) return null;
    return t;
  }

  static String _generateInviteCode() {
    const chars = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';
    final r = Random.secure();
    return List.generate(20, (_) => chars[r.nextInt(chars.length)]).join();
  }

  Future<String> _allocateInviteCode(Session session) async {
    for (var attempt = 0; attempt < 12; attempt++) {
      final code = _generateInviteCode();
      final clash = await RegistrationInvite.db.findFirstRow(
        session,
        where: (t) => t.inviteCode.equals(code),
      );
      if (clash == null) return code;
    }
    throw Exception('invite_code_collision');
  }

  Future<String?> _handleAction(
    Session session,
    String adminRole,
    Map<String, String> form,
  ) async {
    switch (form['action'] ?? '') {
      case 'save_user':
        final id = int.tryParse(form['id'] ?? '');
        if (id == null) return 'Invalid user id';
        final p = await AppUserProfile.db.findById(session, id);
        if (p == null) return 'User not found';
        final role = form['role']?.trim() ?? p.role;
        if (!const {'student', 'teacher', 'admin'}.contains(role)) {
          return 'Invalid role';
        }
        await AppUserProfile.db.updateRow(
          session,
          p.copyWith(
            role: role,
            surname: _trimOrNull(form['surname']),
            name: _trimOrNull(form['name']),
            patronymic: _trimOrNull(form['patronymic']),
            accountEmail: _trimOrNull(form['accountEmail']),
          ),
        );
        final stText = _trimOrNull(form['academic_status']);
        if (role == 'student') {
          final st = await Student.db.findFirstRow(
            session,
            where: (t) => t.userIdentifier.equals(p.userIdentifier),
          );
          if (st == null) {
            await Student.db.insertRow(
              session,
              Student(userIdentifier: p.userIdentifier, statusText: stText),
            );
          } else {
            await Student.db.updateRow(session, st.copyWith(statusText: stText));
          }
        } else if (role == 'teacher') {
          final te = await Teacher.db.findFirstRow(
            session,
            where: (t) => t.userIdentifier.equals(p.userIdentifier),
          );
          if (te == null) {
            await Teacher.db.insertRow(
              session,
              Teacher(userIdentifier: p.userIdentifier, statusText: stText),
            );
          } else {
            await Teacher.db.updateRow(session, te.copyWith(statusText: stText));
          }
        }
        return 'Пользователь обновлён.';

      case 'create_junior':
        if (!AdminSession.canCreateAdmins(adminRole)) {
          return 'Недостаточно прав';
        }
        final ju = form['jun_username']?.trim() ?? '';
        final jp = form['jun_password'] ?? '';
        if (ju.isEmpty || jp.length < 8) {
          return 'Логин и пароль (≥8 символов) обязательны';
        }
        final exists = await JuniorAdmin.db.findFirstRow(
          session,
          where: (t) => t.username.equals(ju),
        );
        if (exists != null) return 'Такой пользователь уже есть';
        await JuniorAdmin.db.insertRow(
          session,
          JuniorAdmin(
            username: ju,
            passwordHash: adminHashPassword(session, jp),
          ),
        );
        return 'Младший администратор создан.';

      case 'delete_junior':
        if (!AdminSession.canCreateAdmins(adminRole)) {
          return 'Недостаточно прав';
        }
        final jid = int.tryParse(form['juniorId'] ?? '');
        if (jid == null) return 'Invalid id';
        final row = await JuniorAdmin.db.findById(session, jid);
        if (row != null) {
          await JuniorAdmin.db.deleteRow(session, row);
        }
        return 'Удалено.';

      case 'create_invite':
        final surname = form['inv_surname']?.trim() ?? '';
        final name = form['inv_name']?.trim() ?? '';
        final patronymic = form['inv_patronymic']?.trim() ?? '';
        final email = form['inv_email']?.trim() ?? '';
        final role = form['inv_role']?.trim() ?? 'student';
        if (surname.isEmpty || name.isEmpty || patronymic.isEmpty || email.isEmpty) {
          return 'ФИО и email обязательны';
        }
        if (!const {'student', 'teacher', 'admin'}.contains(role)) {
          return 'Недопустимая роль';
        }
        final code = await _allocateInviteCode(session);
        await RegistrationInvite.db.insertRow(
          session,
          RegistrationInvite(
            inviteCode: code,
            surname: surname,
            name: name,
            patronymic: patronymic,
            intendedRole: role,
            statusText: form['inv_status']?.trim().isEmpty ?? true ? null : form['inv_status']?.trim(),
            registeredEmail: email,
          ),
        );
        return 'Создано приглашение. Код: $code';

      case 'delete_invite':
        final id = int.tryParse(form['inviteId'] ?? '');
        if (id == null) return 'Invalid invite id';
        final row = await RegistrationInvite.db.findById(session, id);
        if (row != null) {
          await RegistrationInvite.db.deleteRow(session, row);
        }
        return 'Приглашение удалено.';

      case 'enroll_user':
        final uid = form['userIdentifier']?.trim() ?? '';
        final courseId = int.tryParse(form['enroll_courseId'] ?? '');
        final part = form['enroll_role']?.trim() ?? 'student';
        if (uid.isEmpty || courseId == null) {
          return 'Нужны пользователь и дисциплина';
        }
        if (!const {'student', 'teacher'}.contains(part)) {
          return 'Недопустимая роль участия';
        }
        if (part == 'student') {
          final st = await Student.db.findFirstRow(
            session,
            where: (t) => t.userIdentifier.equals(uid),
          );
          if (st?.id == null) {
            return 'Для пользователя нет записи students (роль студента)';
          }
          await CourseStudent.db.insertRow(
            session,
            CourseStudent(studentId: st!.id!, courseId: courseId),
          );
        } else {
          final te = await Teacher.db.findFirstRow(
            session,
            where: (t) => t.userIdentifier.equals(uid),
          );
          if (te?.id == null) {
            return 'Для пользователя нет записи teachers (роль преподавателя)';
          }
          await CourseTeacher.db.insertRow(
            session,
            CourseTeacher(teacherId: te!.id!, courseId: courseId),
          );
        }
        return 'Зачисление добавлено.';

      case 'delete_enrollment_student':
        final id = int.tryParse(form['id'] ?? '');
        if (id == null) return 'Invalid id';
        final row = await CourseStudent.db.findById(session, id);
        if (row != null) {
          await CourseStudent.db.deleteRow(session, row);
        }
        return 'Удалено.';

      case 'delete_enrollment_teacher':
        final id = int.tryParse(form['id'] ?? '');
        if (id == null) return 'Invalid id';
        final row = await CourseTeacher.db.findById(session, id);
        if (row != null) {
          await CourseTeacher.db.deleteRow(session, row);
        }
        return 'Удалено.';

      case 'delete_course':
        final courseId = int.tryParse(form['courseId'] ?? '');
        if (courseId == null) return 'Invalid course id';
        await _deleteCourse(session, courseId);
        return 'Course deleted.';

      case 'add_course':
        final code = form['code']?.trim() ?? '';
        final name = form['name']?.trim() ?? '';
        if (code.isEmpty || name.isEmpty) {
          return 'Code and name are required';
        }
        await CourseInfo.db.insertRow(
          session,
          CourseInfo(
            code: code,
            name: name,
            description: form['description']?.trim() ?? '',
            semester: form['semester']?.trim() ?? '',
            teacher: form['teacher']?.trim() ?? '',
            schedule: form['schedule']?.trim() ?? '',
            room: form['room']?.trim() ?? '',
            credits: int.tryParse(form['credits'] ?? '0') ?? 0,
            imageUrl: form['imageUrl']?.trim() ?? '',
            progress: double.tryParse(form['progress'] ?? '0') ?? 0.0,
          ),
        );
        return 'Course created.';

      default:
        return null;
    }
  }

  Future<void> _deleteCourse(Session session, int courseId) async {
    await LearningMaterial.db.deleteWhere(
      session,
      where: (t) => t.courseId.equals(courseId),
    );
    await CourseQuiz.db.deleteWhere(
      session,
      where: (t) => t.courseId.equals(courseId),
    );
    await CourseStudent.db.deleteWhere(
      session,
      where: (t) => t.courseId.equals(courseId),
    );
    await CourseTeacher.db.deleteWhere(
      session,
      where: (t) => t.courseId.equals(courseId),
    );
    final row = await CourseInfo.db.findById(session, courseId);
    if (row != null) {
      await CourseInfo.db.deleteRow(session, row);
    }
  }

  Result _shell(String title, String inner) {
    final body = '''
<!DOCTYPE html>
<html lang="ru"><head><meta charset="utf-8"/><meta name="viewport" content="width=device-width"/>
<title>${_esc(title)}</title>
<style>
:root{--bg:#0f0f12;--sidebar:#18181b;--card:#1f1f24;--fg:#fafafa;--muted:#a1a1aa;--border:#27272a;--accent:#6366f1}
*{box-sizing:border-box}
body{margin:0;display:flex;min-height:100vh;background:var(--bg);color:var(--fg);font-family:system-ui,sans-serif}
aside{width:260px;border-right:1px solid var(--border);background:var(--sidebar);padding:20px}
aside h1{font-size:18px;margin:0 0 4px}
aside p{margin:0 0 20px;color:var(--muted);font-size:13px}
nav a{display:block;padding:10px 12px;border-radius:8px;color:var(--fg);text-decoration:none;margin-bottom:4px}
nav a:hover{background:#27272a}
main{flex:1;padding:24px;overflow:auto}
.card{background:var(--card);border:1px solid var(--border);border-radius:12px;padding:20px}
table{border-collapse:collapse;width:100%;margin:12px 0;font-size:14px}
td,th{border:1px solid var(--border);padding:8px;text-align:left}
thead{background:#27272a}
input,select,textarea{width:min(480px,100%);padding:8px;border-radius:8px;border:1px solid var(--border);background:#0b0b0e;color:var(--fg)}
form.row-inline{display:contents}
img.avatar-thumb{width:40px;height:40px;border-radius:8px;object-fit:cover;vertical-align:middle;display:block}
button{padding:8px 14px;border-radius:8px;border:none;background:var(--accent);color:#fff;cursor:pointer}
.note{color:var(--muted);font-size:13px}
hr{border:none;border-top:1px solid var(--border);margin:20px 0}
</style></head><body>
<aside>
<h1>Админ панель</h1>
<p>Университет</p>
<nav>
<a href="#users">Пользователи</a>
<a href="#students">Обучающиеся</a>
<a href="#teachers">Преподаватели</a>
<a href="#enroll">Зачисления</a>
<a href="#courses">Дисциплины</a>
<a href="#invites">Приглашения</a>
<a href="/edu">ЭОС (приложение)</a>
<a href="/admin?logout=1">Выйти</a>
</nav>
</aside>
<main><div class="card">$inner</div></main>
</body></html>
''';
    return Response.ok(body: Body.fromString(body));
  }

  Future<Result> _page(
    Session session, {
    required String role,
    required String username,
    String? message,
    String? error,
  }) async {
    final users = await AppUserProfile.db.find(session);
    final courses = await CourseInfo.db.find(session, orderBy: (t) => t.id);
    final invites = await RegistrationInvite.db.find(session, orderBy: (t) => t.id);
    final students = await Student.db.find(session, orderBy: (t) => t.id);
    final teachers = await Teacher.db.find(session, orderBy: (t) => t.id);
    final csRows = await CourseStudent.db.find(session, orderBy: (t) => t.id);
    final ctRows = await CourseTeacher.db.find(session, orderBy: (t) => t.id);
    final juniors = await JuniorAdmin.db.find(session, orderBy: (t) => t.id);
    final studentById = {for (final s in students) if (s.id != null) s.id!: s};
    final teacherById = {for (final t in teachers) if (t.id != null) t.id!: t};
    final profileByUid = {for (final u in users) u.userIdentifier: u};

    final buf = StringBuffer()
      ..write('<p class="note">Вы вошли как <strong>${_esc(username)}</strong> (${_esc(role)}).</p>');

    if (message != null && message.isNotEmpty) {
      buf.write('<p style="color:#86efac">${_esc(message)}</p>');
    }
    if (error != null && error.isNotEmpty) {
      buf.write('<p style="color:#f87171">${_esc(error)}</p>');
    }

    buf.write('<h2 id="students">Обучающиеся (students)</h2><table><thead><tr><th>ID</th><th>User id</th><th>Статус</th><th>Группа</th></tr></thead><tbody>');
    for (final s in students) {
      buf.write(
        '<tr><td>${_esc(s.id?.toString() ?? '')}</td><td style="word-break:break-all">${_esc(s.userIdentifier)}</td><td>${_esc(s.statusText ?? '')}</td><td>${_esc(s.groupId?.toString() ?? '')}</td></tr>',
      );
    }
    buf.write('</tbody></table>');

    buf.write('<h2 id="teachers">Преподаватели (teachers)</h2><table><thead><tr><th>ID</th><th>User id</th><th>Статус</th></tr></thead><tbody>');
    for (final t in teachers) {
      buf.write(
        '<tr><td>${_esc(t.id?.toString() ?? '')}</td><td style="word-break:break-all">${_esc(t.userIdentifier)}</td><td>${_esc(t.statusText ?? '')}</td></tr>',
      );
    }
    buf.write('</tbody></table>');

    buf.write(
      '<h2 id="users">Пользователи</h2><table><thead><tr><th>ID</th><th>Auth id</th><th>Фото</th><th>Фамилия</th><th>Имя</th><th>Отчество</th><th>Статус</th><th>Email</th><th>Роль</th><th></th></tr></thead><tbody>',
    );
    for (final u in users) {
      final st = await Student.db.findFirstRow(
        session,
        where: (t) => t.userIdentifier.equals(u.userIdentifier),
      );
      final te = await Teacher.db.findFirstRow(
        session,
        where: (t) => t.userIdentifier.equals(u.userIdentifier),
      );
      final statusVal = st?.statusText ?? te?.statusText ?? '';
      final idStr = u.id?.toString() ?? '';
      final avKey = u.avatarStorageKey?.trim();
      buf.write('<tr>');
      buf.write('<form method="post" class="row-inline" style="display:contents">');
      buf.write('<input type="hidden" name="action" value="save_user"/>');
      buf.write('<input type="hidden" name="id" value="${_esc(idStr)}"/>');
      buf.write('<td>${_esc(idStr)}</td>');
      buf.write('<td style="word-break:break-all">${_esc(u.userIdentifier)}</td>');
      if (avKey != null && avKey.isNotEmpty) {
        buf.write(
          '<td><img class="avatar-thumb" src="/admin/user-avatar?profileId=${_esc(idStr)}" alt="" width="40" height="40" loading="lazy"/></td>',
        );
      } else {
        buf.write('<td class="note">—</td>');
      }
      buf.write(
        '<td><input name="surname" value="${_esc(u.surname ?? '')}" style="width:min(140px,22vw)"/></td>',
      );
      buf.write('<td><input name="name" value="${_esc(u.name ?? '')}" style="width:min(120px,20vw)"/></td>');
      buf.write(
        '<td><input name="patronymic" value="${_esc(u.patronymic ?? '')}" style="width:min(140px,22vw)"/></td>',
      );
      buf.write(
        '<td><input name="academic_status" value="${_esc(statusVal)}" placeholder="3 курс бакалавриата" style="width:min(180px,28vw)"/></td>',
      );
      buf.write(
        '<td><input type="email" name="accountEmail" value="${_esc(u.accountEmail ?? '')}" style="width:min(220px,32vw)"/></td>',
      );
      buf.write('<td><select name="role">');
      buf.write(_roleOption(u.role, 'student'));
      buf.write(_roleOption(u.role, 'teacher'));
      buf.write(_roleOption(u.role, 'admin'));
      buf.write('</select></td>');
      buf.write('<td><button type="submit">Сохранить</button></td>');
      buf.write('</form></tr>');
    }
    buf.write('</tbody></table>');

    if (AdminSession.canCreateAdmins(role)) {
      buf.write('<h2>Младшие администраторы</h2><table><thead><tr><th>ID</th><th>Логин</th><th></th></tr></thead><tbody>');
      for (final j in juniors) {
        final jid = j.id?.toString() ?? '';
        buf.write('<tr><td>${_esc(jid)}</td><td>${_esc(j.username)}</td><td>');
        buf.write('<form method="post" style="margin:0" onsubmit="return confirm(\'Удалить?\');">');
        buf.write('<input type="hidden" name="action" value="delete_junior"/>');
        buf.write('<input type="hidden" name="juniorId" value="${_esc(jid)}"/>');
        buf.write('<button type="submit">Удалить</button></form></td></tr>');
      }
      buf.write('</tbody></table>');
      buf.write('''
<h3>Создать младшего администратора</h3>
<form method="post">
<input type="hidden" name="action" value="create_junior"/>
<table>
<tr><td>Логин</td><td><input name="jun_username" required/></td></tr>
<tr><td>Пароль</td><td><input type="password" name="jun_password" required minlength="8"/></td></tr>
</table>
<button type="submit">Создать</button>
</form>
''');
    }

    buf.write('<h2 id="invites">Приглашения</h2>');
    buf.write('''
<form method="post">
<input type="hidden" name="action" value="create_invite"/>
<table>
<tr><td>Фамилия</td><td><input name="inv_surname" required/></td></tr>
<tr><td>Имя</td><td><input name="inv_name" required/></td></tr>
<tr><td>Отчество</td><td><input name="inv_patronymic" required/></td></tr>
<tr><td>Email</td><td><input type="email" name="inv_email" required/></td></tr>
<tr><td>Роль</td><td><select name="inv_role"><option value="student">student</option><option value="teacher">teacher</option><option value="admin">admin</option></select></td></tr>
<tr><td>Статус</td><td><input name="inv_status"/></td></tr>
</table>
<button type="submit">Создать приглашение</button>
</form>
''');
    buf.write('<table><thead><tr><th>ID</th><th>Код</th><th>ФИО</th><th>Email</th><th></th></tr></thead><tbody>');
    for (final inv in invites) {
      final iid = inv.id?.toString() ?? '';
      buf.write('<tr><td>${_esc(iid)}</td><td style="font-family:monospace">${_esc(inv.inviteCode)}</td>');
      buf.write('<td>${_esc('${inv.surname} ${inv.name} ${inv.patronymic}')}</td><td>${_esc(inv.registeredEmail)}</td><td>');
      buf.write('<form method="post" style="margin:0" onsubmit="return confirm(\'Удалить?\');">');
      buf.write('<input type="hidden" name="action" value="delete_invite"/>');
      buf.write('<input type="hidden" name="inviteId" value="${_esc(iid)}"/>');
      buf.write('<button type="submit">Удалить</button></form></td></tr>');
    }
    buf.write('</tbody></table>');

    buf.write(
      '<h2 id="enroll">Зачисления</h2><h3>Студенты на курс</h3><table><thead><tr><th>ID</th><th>Студент</th><th>Курс</th><th>Удалить</th></tr></thead><tbody>',
    );
    for (final e in csRows) {
      final course = await CourseInfo.db.findById(session, e.courseId);
      final label = course == null ? '${e.courseId}' : '${course.code} — ${course.name}';
      final eid = e.id?.toString() ?? '';
      final stRow = studentById[e.studentId];
      final fio = _fioAppUser(stRow == null ? null : profileByUid[stRow.userIdentifier]);
      buf.write('<tr><td>${_esc(eid)}</td><td>${_esc(fio)}</td><td>${_esc(label)}</td><td>');
      buf.write('<form method="post" style="margin:0" onsubmit="return confirm(\'Удалить?\');">');
      buf.write('<input type="hidden" name="action" value="delete_enrollment_student"/>');
      buf.write('<input type="hidden" name="id" value="${_esc(eid)}"/>');
      buf.write('<button type="submit">Удалить</button></form></td></tr>');
    }
    buf.write('</tbody></table>');

    buf.write(
      '<h3>Преподаватели на курс</h3><table><thead><tr><th>ID</th><th>Преподаватель</th><th>Курс</th><th>Удалить</th></tr></thead><tbody>',
    );
    for (final e in ctRows) {
      final course = await CourseInfo.db.findById(session, e.courseId);
      final label = course == null ? '${e.courseId}' : '${course.code} — ${course.name}';
      final eid = e.id?.toString() ?? '';
      final teRow = teacherById[e.teacherId];
      final fio = _fioAppUser(teRow == null ? null : profileByUid[teRow.userIdentifier]);
      buf.write('<tr><td>${_esc(eid)}</td><td>${_esc(fio)}</td><td>${_esc(label)}</td><td>');
      buf.write('<form method="post" style="margin:0" onsubmit="return confirm(\'Удалить?\');">');
      buf.write('<input type="hidden" name="action" value="delete_enrollment_teacher"/>');
      buf.write('<input type="hidden" name="id" value="${_esc(eid)}"/>');
      buf.write('<button type="submit">Удалить</button></form></td></tr>');
    }
    buf.write('</tbody></table>');

    buf.write('<h3>Добавить зачисление</h3><form method="post">');
    buf.write('<input type="hidden" name="action" value="enroll_user"/>');
    buf.write('<label>Пользователь <select name="userIdentifier">');
    for (final u in users) {
      final fio = _fioAppUser(u);
      final em = u.accountEmail?.trim();
      final hint = (em != null && em.isNotEmpty) ? em : u.userIdentifier;
      final label = '$fio — $hint';
      buf.write('<option value="${_esc(u.userIdentifier)}">${_esc(label)}</option>');
    }
    buf.write('</select></label><br/>');
    buf.write('<label>Дисциплина <select name="enroll_courseId">');
    for (final c in courses) {
      final cid = c.id?.toString() ?? '';
      buf.write('<option value="${_esc(cid)}">${_esc('${c.code} — ${c.name}')}</option>');
    }
    buf.write('</select></label><br/>');
    buf.write(
      '<label>Роль <select name="enroll_role"><option value="student">student</option><option value="teacher">teacher</option></select></label><br/>',
    );
    buf.write('<button type="submit">Добавить</button></form>');

    buf.write('<h2 id="courses">Дисциплины</h2><table><thead><tr><th>ID</th><th>Код</th><th>Название</th><th></th></tr></thead><tbody>');
    for (final c in courses) {
      final cid = c.id?.toString() ?? '';
      buf.write('<tr><td>${_esc(cid)}</td><td>${_esc(c.code)}</td><td>${_esc(c.name)}</td><td>');
      buf.write('<form method="post" style="margin:0" onsubmit="return confirm(\'Удалить?\');">');
      buf.write('<input type="hidden" name="action" value="delete_course"/>');
      buf.write('<input type="hidden" name="courseId" value="${_esc(cid)}"/>');
      buf.write('<button type="submit">Удалить</button></form></td></tr>');
    }
    buf.write('</tbody></table>');

    buf.write('''
<h3>Новая дисциплина</h3>
<form method="post">
<input type="hidden" name="action" value="add_course"/>
<table>
<tr><td>Код</td><td><input name="code" required/></td></tr>
<tr><td>Название</td><td><input name="name" required/></td></tr>
<tr><td>Описание</td><td><input name="description" style="width:min(520px,90vw)"/></td></tr>
<tr><td>Семестр</td><td><input name="semester"/></td></tr>
<tr><td>Преподаватель</td><td><input name="teacher"/></td></tr>
<tr><td>Расписание</td><td><input name="schedule"/></td></tr>
<tr><td>Аудитория</td><td><input name="room"/></td></tr>
<tr><td>Зачётные ед.</td><td><input name="credits" type="number" value="3"/></td></tr>
<tr><td>Картинка URL</td><td><input name="imageUrl" style="width:min(520px,90vw)"/></td></tr>
<tr><td>Прогресс</td><td><input name="progress" type="number" step="0.01" value="0"/></td></tr>
</table>
<button type="submit">Создать</button>
</form>
''');

    buf.write('<p><a href="/admin">Обновить</a></p>');

    return _shell('Панель администратора', buf.toString());
  }

  static String _roleOption(String current, String value) {
    final sel = current == value ? ' selected' : '';
    return '<option value="$value"$sel>$value</option>';
  }
}
