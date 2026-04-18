import 'dart:convert';

import 'package:serverpod/serverpod.dart';

import '../generated/lms/app_user_profile.dart';
import '../generated/lms/course_info.dart';
import '../generated/lms/course_quiz.dart';
import '../generated/lms/course_student.dart';
import '../generated/lms/course_teacher.dart';
import '../generated/lms/learning_material.dart';
import '../generated/lms/registration_invite.dart';
import '../generated/lms/stored_file.dart';
import '../generated/lms/student.dart';
import '../generated/lms/student_profile.dart';
import '../generated/lms/teacher.dart';
import '../generated/lms/user_about_info.dart';
import '../services/edu_file_storage.dart';

class LmsEndpoint extends Endpoint {
  static const _maxAvatarBase64Length = 700000;

  @override
  bool get requireLogin => true;

  String _userId(Session session) {
    final auth = session.authenticated;
    if (auth == null) {
      throw Exception('Not authenticated');
    }
    return auth.userIdentifier;
  }

  Future<void> _requireTeacher(Session session) async {
    final profile = await getMyAppUserProfile(session);
    final r = profile.role;
    if (r != 'teacher' && r != 'admin') {
      throw Exception('teacher_only');
    }
  }

  Future<String?> _emailForAuthUser(Session session, String userIdentifier) async {
    final result = await session.db.unsafeQuery(
      r'''
SELECT email FROM serverpod_auth_idp_email_account
WHERE "authUserId" = $1
LIMIT 1''',
      parameters: QueryParameters.positional([
        UuidValue.fromString(userIdentifier),
      ]),
    );
    if (result.isEmpty) return null;
    final row = result.first.toColumnMap();
    return row['email'] as String?;
  }

  Future<Student?> _studentForUser(Session session, String uid) => Student.db.findFirstRow(
        session,
        where: (t) => t.userIdentifier.equals(uid),
      );

  Future<Teacher?> _teacherForUser(Session session, String uid) => Teacher.db.findFirstRow(
        session,
        where: (t) => t.userIdentifier.equals(uid),
      );

  Future<AppUserProfile> getMyAppUserProfile(Session session) async {
    final uid = _userId(session);
    final existing = await AppUserProfile.db.findFirstRow(
      session,
      where: (t) => t.userIdentifier.equals(uid),
    );
    if (existing != null) {
      final cur = existing.accountEmail?.trim();
      if (cur == null || cur.isEmpty) {
        final authEmail = await _emailForAuthUser(session, uid);
        if (authEmail != null && authEmail.trim().isNotEmpty) {
          return AppUserProfile.db.updateRow(
            session,
            existing.copyWith(accountEmail: authEmail.trim()),
          );
        }
      }
      return existing;
    }
    final authEmail = await _emailForAuthUser(session, uid);
    return AppUserProfile.db.insertRow(
      session,
      AppUserProfile(
        userIdentifier: uid,
        role: 'student',
        themePreference: 'system',
        accountEmail: authEmail?.trim(),
      ),
    );
  }

  Future<String?> getMyProfileAvatarDataUrl(Session session) async {
    final profile = await getMyAppUserProfile(session);
    final key = profile.avatarStorageKey;
    if (key == null || key.isEmpty) return null;
    final bytes = await EduFileStorage.fromSession(session).readBytes(session, key);
    if (bytes == null) return null;
    final b64 = base64Encode(bytes);
    return 'data:image/jpeg;base64,$b64';
  }

  Future<AppUserProfile> claimInvite(Session session, String inviteCode) async {
    final uid = _userId(session);
    final trimmed = inviteCode.trim().toUpperCase();
    if (trimmed.length != 20) {
      throw Exception('invalid_invite_code');
    }

    final invite = await RegistrationInvite.db.findFirstRow(
      session,
      where: (t) => t.inviteCode.equals(trimmed),
    );
    if (invite == null) {
      throw Exception('invite_not_found');
    }

    final authEmail = await _emailForAuthUser(session, uid);
    if (authEmail == null) {
      throw Exception('email_not_linked');
    }

    final expected = invite.registeredEmail.trim().toLowerCase();
    final actual = authEmail.trim().toLowerCase();
    if (expected != actual) {
      throw Exception('email_mismatch');
    }

    final existing = await AppUserProfile.db.findFirstRow(
      session,
      where: (t) => t.userIdentifier.equals(uid),
    );

    final updated = AppUserProfile(
      id: existing?.id,
      userIdentifier: uid,
      role: invite.intendedRole,
      surname: invite.surname,
      name: invite.name,
      patronymic: invite.patronymic,
      themePreference: existing?.themePreference ?? 'system',
      avatarStorageKey: existing?.avatarStorageKey,
      accountEmail: authEmail,
    );

    final saved = existing == null
        ? await AppUserProfile.db.insertRow(session, updated)
        : await AppUserProfile.db.updateRow(session, updated);

    final st = invite.statusText?.trim();
    if (invite.intendedRole == 'student') {
      final row = await _studentForUser(session, uid);
      if (row == null) {
        await Student.db.insertRow(
          session,
          Student(
            userIdentifier: uid,
            statusText: st == null || st.isEmpty ? null : st,
          ),
        );
      } else {
        await Student.db.updateRow(
          session,
          row.copyWith(statusText: st == null || st.isEmpty ? null : st),
        );
      }
    } else if (invite.intendedRole == 'teacher') {
      final row = await _teacherForUser(session, uid);
      if (row == null) {
        await Teacher.db.insertRow(
          session,
          Teacher(
            userIdentifier: uid,
            statusText: st == null || st.isEmpty ? null : st,
          ),
        );
      } else {
        await Teacher.db.updateRow(
          session,
          row.copyWith(statusText: st == null || st.isEmpty ? null : st),
        );
      }
    }

    await RegistrationInvite.db.deleteRow(session, invite);

    return saved;
  }

  Future<AppUserProfile> updateMyTheme(Session session, String themePreference) async {
    const allowed = {'light', 'dark', 'system'};
    if (!allowed.contains(themePreference)) {
      throw Exception('invalid_theme');
    }
    final current = await getMyAppUserProfile(session);
    return AppUserProfile.db.updateRow(
      session,
      current.copyWith(themePreference: themePreference),
    );
  }

  Future<void> _removeOldAvatar(Session session, AppUserProfile current) async {
    final key = current.avatarStorageKey;
    if (key == null || key.isEmpty) return;
    final row = await StoredFile.db.findFirstRow(
      session,
      where: (t) => t.storageKey.equals(key),
    );
    if (row != null) {
      await EduFileStorage.fromSession(session).deleteIfExists(session, row);
    }
  }

  Future<AppUserProfile> updateMyAvatarBase64(Session session, String? avatarBase64) async {
    final current = await getMyAppUserProfile(session);
    final v = avatarBase64?.trim();
    if (v == null || v.isEmpty) {
      await _removeOldAvatar(session, current);
      return AppUserProfile.db.updateRow(
        session,
        current.copyWith(avatarStorageKey: null),
      );
    }
    if (v.length > _maxAvatarBase64Length) {
      throw Exception('avatar_too_large');
    }
    final payload = v.startsWith('data:') ? v.split(',').last : v;
    final bytes = base64Decode(payload);

    await _removeOldAvatar(session, current);

    final file = await EduFileStorage.fromSession(session).saveBytes(
      session: session,
      bytes: bytes,
      originalName: 'profile.jpg',
      mimeType: 'image/jpeg',
      fileKind: 'profile_avatar',
      ownerUserIdentifier: _userId(session),
      relatedCourseId: null,
    );

    return AppUserProfile.db.updateRow(
      session,
      current.copyWith(avatarStorageKey: file.storageKey),
    );
  }

  Future<UserAboutInfo> getUserAbout(Session session) async {
    final uid = _userId(session);
    final profile = await getMyAppUserProfile(session);
    final student = await _studentForUser(session, uid);
    final teacher = await _teacherForUser(session, uid);
    final status = student?.statusText ?? teacher?.statusText;

    final studentCourses = await _coursesAsStudent(session, uid);
    final teacherCourses = await _coursesAsTeacher(session, uid);

    final ae = profile.accountEmail?.trim();
    final email = (ae != null && ae.isNotEmpty)
        ? ae
        : (await _emailForAuthUser(session, uid))?.trim();

    return UserAboutInfo(
      surname: profile.surname,
      name: profile.name,
      patronymic: profile.patronymic,
      statusText: status,
      accountEmail: email,
      coursesAsStudent: studentCourses,
      coursesAsTeacher: teacherCourses,
    );
  }

  Future<List<CourseInfo>> _coursesAsStudent(Session session, String uid) async {
    final st = await _studentForUser(session, uid);
    if (st?.id == null) return [];
    final sid = st!.id!;
    final links = await CourseStudent.db.find(
      session,
      where: (t) => t.studentId.equals(sid),
    );
    return _coursesByIds(session, links.map((e) => e.courseId).toSet());
  }

  Future<List<CourseInfo>> _coursesAsTeacher(Session session, String uid) async {
    final te = await _teacherForUser(session, uid);
    if (te?.id == null) return [];
    final tid = te!.id!;
    final links = await CourseTeacher.db.find(
      session,
      where: (t) => t.teacherId.equals(tid),
    );
    return _coursesByIds(session, links.map((e) => e.courseId).toSet());
  }

  Future<List<CourseInfo>> _coursesByIds(Session session, Set<int> ids) async {
    if (ids.isEmpty) return [];
    final all = await CourseInfo.db.find(session, orderBy: (t) => t.id);
    return all.where((c) => c.id != null && ids.contains(c.id)).toList();
  }

  Future<StudentProfile?> getStudentProfile(Session session) async {
    final uid = _userId(session);
    await _ensureSeedCatalog(session);

    return StudentProfile.db.findFirstRow(
      session,
      where: (t) => t.userIdentifier.equals(uid),
    );
  }

  Future<List<CourseInfo>> getCourses(Session session) async {
    await _ensureSeedCatalog(session);
    final uid = _userId(session);
    final profile = await getMyAppUserProfile(session);

    if (profile.role == 'admin') {
      return CourseInfo.db.find(session, orderBy: (t) => t.id);
    }

    final ids = <int>{};
    ids.addAll((await _coursesAsStudent(session, uid)).map((e) => e.id).whereType<int>());
    ids.addAll((await _coursesAsTeacher(session, uid)).map((e) => e.id).whereType<int>());
    if (ids.isEmpty) return [];

    final all = await CourseInfo.db.find(session, orderBy: (t) => t.id);
    return all.where((c) => c.id != null && ids.contains(c.id)).toList();
  }

  Future<CourseInfo?> getCourseById(Session session, int courseId) async {
    await _ensureSeedCatalog(session);
    final uid = _userId(session);
    final profile = await getMyAppUserProfile(session);

    if (!await _canAccessCourse(session, uid, profile, courseId)) {
      throw Exception('course_access_denied');
    }

    return CourseInfo.db.findById(session, courseId);
  }

  Future<List<LearningMaterial>> getLearningMaterials(
    Session session,
    int courseId,
  ) async {
    await _ensureSeedCatalog(session);
    final uid = _userId(session);
    final profile = await getMyAppUserProfile(session);

    if (!await _canAccessCourse(session, uid, profile, courseId)) {
      throw Exception('course_access_denied');
    }

    return LearningMaterial.db.find(
      session,
      where: (t) => t.courseId.equals(courseId),
      orderBy: (t) => t.sortIndex,
    );
  }

  Future<List<CourseQuiz>> getCourseQuizzes(Session session, int courseId) async {
    await _ensureSeedCatalog(session);
    final uid = _userId(session);
    final profile = await getMyAppUserProfile(session);

    if (!await _canAccessCourse(session, uid, profile, courseId)) {
      throw Exception('course_access_denied');
    }

    return CourseQuiz.db.find(
      session,
      where: (t) => t.courseId.equals(courseId),
      orderBy: (t) => t.sortIndex,
    );
  }

  Future<bool> _canAccessCourse(
    Session session,
    String uid,
    AppUserProfile profile,
    int courseId,
  ) async {
    if (profile.role == 'admin') return true;

    final st = await _studentForUser(session, uid);
    if (st?.id != null) {
      final link = await CourseStudent.db.findFirstRow(
        session,
        where: (t) => t.studentId.equals(st!.id!) & t.courseId.equals(courseId),
      );
      if (link != null) return true;
    }

    final te = await _teacherForUser(session, uid);
    if (te?.id != null) {
      final link = await CourseTeacher.db.findFirstRow(
        session,
        where: (t) => t.teacherId.equals(te!.id!) & t.courseId.equals(courseId),
      );
      if (link != null) return true;
    }

    return false;
  }

  Future<LearningMaterial> saveLearningMaterial(
    Session session,
    LearningMaterial row,
  ) async {
    await _requireTeacher(session);
    final cid = row.courseId;
    final uid = _userId(session);
    final profile = await getMyAppUserProfile(session);
    if (!await _canTeachCourse(session, uid, profile, cid)) {
      throw Exception('course_teacher_only');
    }
    if (row.id == null) {
      return LearningMaterial.db.insertRow(session, row);
    }
    return LearningMaterial.db.updateRow(session, row);
  }

  Future<void> deleteLearningMaterial(Session session, int materialId) async {
    await _requireTeacher(session);
    final existing = await LearningMaterial.db.findById(session, materialId);
    if (existing == null) return;
    final uid = _userId(session);
    final profile = await getMyAppUserProfile(session);
    if (!await _canTeachCourse(session, uid, profile, existing.courseId)) {
      throw Exception('course_teacher_only');
    }
    await LearningMaterial.db.deleteRow(session, existing);
  }

  Future<CourseQuiz> saveCourseQuiz(Session session, CourseQuiz row) async {
    await _requireTeacher(session);
    final cid = row.courseId;
    final uid = _userId(session);
    final profile = await getMyAppUserProfile(session);
    if (!await _canTeachCourse(session, uid, profile, cid)) {
      throw Exception('course_teacher_only');
    }
    if (row.id == null) {
      return CourseQuiz.db.insertRow(session, row);
    }
    return CourseQuiz.db.updateRow(session, row);
  }

  Future<void> deleteCourseQuiz(Session session, int quizId) async {
    await _requireTeacher(session);
    final existing = await CourseQuiz.db.findById(session, quizId);
    if (existing == null) return;
    final uid = _userId(session);
    final profile = await getMyAppUserProfile(session);
    if (!await _canTeachCourse(session, uid, profile, existing.courseId)) {
      throw Exception('course_teacher_only');
    }
    await CourseQuiz.db.deleteRow(session, existing);
  }

  Future<bool> _canTeachCourse(
    Session session,
    String uid,
    AppUserProfile profile,
    int courseId,
  ) async {
    if (profile.role == 'admin') return true;
    if (profile.role != 'teacher') return false;

    final te = await _teacherForUser(session, uid);
    if (te?.id == null) return false;
    final link = await CourseTeacher.db.findFirstRow(
      session,
      where: (t) => t.teacherId.equals(te!.id!) & t.courseId.equals(courseId),
    );
    return link != null;
  }

  Future<void> _ensureSeedCatalog(Session session) async {
    final hasCourses = await CourseInfo.db.count(session) > 0;
    if (!hasCourses) {
      await CourseInfo.db.insert(
        session,
        [
          CourseInfo(
            code: 'Б1.О.10',
            name: 'Алгоритмы и структуры данных',
            description:
                'Деревья, графы, хеш-таблицы и методы проектирования алгоритмов.',
            semester: 'Осенний семестр 2026/2027',
            teacher: 'к.т.н. Елена Смирнова',
            schedule: 'Пн/Ср 10:10-11:40',
            room: 'Ауд. 405',
            credits: 5,
            imageUrl:
                'https://images.unsplash.com/photo-1516116216624-53e697fedbea?w=800&h=600&fit=crop',
            progress: 0.68,
          ),
          CourseInfo(
            code: 'Б1.О.16',
            name: 'Базы данных',
            description:
                'Реляционные модели, SQL, транзакции и основы проектирования БД.',
            semester: 'Осенний семестр 2026/2027',
            teacher: 'доц. Мария Иванова',
            schedule: 'Вт/Чт 13:40-15:10',
            room: 'Ауд. 302',
            credits: 4,
            imageUrl:
                'https://images.unsplash.com/photo-1544383835-bda2bc66a55d?w=800&h=600&fit=crop',
            progress: 0.54,
          ),
          CourseInfo(
            code: 'Б1.В.03',
            name: 'Искусственный интеллект',
            description:
                'Основы ML, поиск в пространстве состояний, NLP и компьютерное зрение.',
            semester: 'Осенний семестр 2026/2027',
            teacher: 'проф. Алексей Волков',
            schedule: 'Пт 11:50-15:10',
            room: 'Лаб. 114',
            credits: 6,
            imageUrl:
                'https://images.unsplash.com/photo-1677442136019-21780ecad995?w=800&h=600&fit=crop',
            progress: 0.30,
          ),
        ],
      );
    }

    await _ensureMaterialsAndQuizzes(session);
  }

  Future<void> _ensureMaterialsAndQuizzes(Session session) async {
    final courses = await CourseInfo.db.find(session);
    for (final course in courses) {
      final cid = course.id;
      if (cid == null) continue;

      final matCount = await LearningMaterial.db.count(
        session,
        where: (t) => t.courseId.equals(cid),
      );
      if (matCount == 0) {
        await LearningMaterial.db.insert(
          session,
          [
            LearningMaterial(
              courseId: cid,
              title: 'Учебные материалы: вводная лекция',
              body:
                  'Содержание курса, литература и ссылки на дополнительные материалы.\n\n'
                  'Преподаватель может изменить этот текст.',
              sortIndex: 0,
            ),
            LearningMaterial(
              courseId: cid,
              title: 'Практическое задание №1',
              body: 'Описание задания и критерии оценивания.',
              sortIndex: 1,
            ),
          ],
        );
      }

      final quizCount = await CourseQuiz.db.count(
        session,
        where: (t) => t.courseId.equals(cid),
      );
      if (quizCount == 0) {
        await CourseQuiz.db.insert(
          session,
          [
            CourseQuiz(
              courseId: cid,
              title: 'Контрольная работа №1',
              description: 'Проверка базовых понятий курса.',
              body:
                  'Инструкция: ответьте письменно на вопросы из лекции 1–2.\n'
                  'Преподаватель может заменить этот текст на свой вариант теста.',
              sortIndex: 0,
            ),
            CourseQuiz(
              courseId: cid,
              title: 'Онлайн-тест (демо)',
              description: 'Короткий тест для самопроверки.',
              body: 'Вопрос 1: объясните основную идею курса одним абзацем.',
              sortIndex: 1,
            ),
          ],
        );
      }
    }
  }
}
