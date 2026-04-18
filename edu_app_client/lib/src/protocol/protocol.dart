/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _i1;
import 'admin/junior_admin.dart' as _i2;
import 'lms/app_user_profile.dart' as _i3;
import 'lms/course_info.dart' as _i4;
import 'lms/course_quiz.dart' as _i5;
import 'lms/course_student.dart' as _i6;
import 'lms/course_teacher.dart' as _i7;
import 'lms/edu_group.dart' as _i8;
import 'lms/invite_preview.dart' as _i9;
import 'lms/learning_material.dart' as _i10;
import 'lms/registration_invite.dart' as _i11;
import 'lms/stored_file.dart' as _i12;
import 'lms/student.dart' as _i13;
import 'lms/student_profile.dart' as _i14;
import 'lms/teacher.dart' as _i15;
import 'lms/user_about_info.dart' as _i16;
import 'package:edu_app_client/src/protocol/lms/course_info.dart' as _i17;
import 'package:edu_app_client/src/protocol/lms/learning_material.dart' as _i18;
import 'package:edu_app_client/src/protocol/lms/course_quiz.dart' as _i19;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _i20;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _i21;
export 'admin/junior_admin.dart';
export 'lms/app_user_profile.dart';
export 'lms/course_info.dart';
export 'lms/course_quiz.dart';
export 'lms/course_student.dart';
export 'lms/course_teacher.dart';
export 'lms/edu_group.dart';
export 'lms/invite_preview.dart';
export 'lms/learning_material.dart';
export 'lms/registration_invite.dart';
export 'lms/stored_file.dart';
export 'lms/student.dart';
export 'lms/student_profile.dart';
export 'lms/teacher.dart';
export 'lms/user_about_info.dart';
export 'client.dart';

class Protocol extends _i1.SerializationManager {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._();

  static String? getClassNameFromObjectJson(dynamic data) {
    if (data is! Map) return null;
    final className = data['__className__'] as String?;
    return className;
  }

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;

    final dataClassName = getClassNameFromObjectJson(data);
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on FormatException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _i2.JuniorAdmin) {
      return _i2.JuniorAdmin.fromJson(data) as T;
    }
    if (t == _i3.AppUserProfile) {
      return _i3.AppUserProfile.fromJson(data) as T;
    }
    if (t == _i4.CourseInfo) {
      return _i4.CourseInfo.fromJson(data) as T;
    }
    if (t == _i5.CourseQuiz) {
      return _i5.CourseQuiz.fromJson(data) as T;
    }
    if (t == _i6.CourseStudent) {
      return _i6.CourseStudent.fromJson(data) as T;
    }
    if (t == _i7.CourseTeacher) {
      return _i7.CourseTeacher.fromJson(data) as T;
    }
    if (t == _i8.EduGroup) {
      return _i8.EduGroup.fromJson(data) as T;
    }
    if (t == _i9.InvitePreview) {
      return _i9.InvitePreview.fromJson(data) as T;
    }
    if (t == _i10.LearningMaterial) {
      return _i10.LearningMaterial.fromJson(data) as T;
    }
    if (t == _i11.RegistrationInvite) {
      return _i11.RegistrationInvite.fromJson(data) as T;
    }
    if (t == _i12.StoredFile) {
      return _i12.StoredFile.fromJson(data) as T;
    }
    if (t == _i13.Student) {
      return _i13.Student.fromJson(data) as T;
    }
    if (t == _i14.StudentProfile) {
      return _i14.StudentProfile.fromJson(data) as T;
    }
    if (t == _i15.Teacher) {
      return _i15.Teacher.fromJson(data) as T;
    }
    if (t == _i16.UserAboutInfo) {
      return _i16.UserAboutInfo.fromJson(data) as T;
    }
    if (t == _i1.getType<_i2.JuniorAdmin?>()) {
      return (data != null ? _i2.JuniorAdmin.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i3.AppUserProfile?>()) {
      return (data != null ? _i3.AppUserProfile.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i4.CourseInfo?>()) {
      return (data != null ? _i4.CourseInfo.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i5.CourseQuiz?>()) {
      return (data != null ? _i5.CourseQuiz.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i6.CourseStudent?>()) {
      return (data != null ? _i6.CourseStudent.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i7.CourseTeacher?>()) {
      return (data != null ? _i7.CourseTeacher.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i8.EduGroup?>()) {
      return (data != null ? _i8.EduGroup.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i9.InvitePreview?>()) {
      return (data != null ? _i9.InvitePreview.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i10.LearningMaterial?>()) {
      return (data != null ? _i10.LearningMaterial.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i11.RegistrationInvite?>()) {
      return (data != null ? _i11.RegistrationInvite.fromJson(data) : null)
          as T;
    }
    if (t == _i1.getType<_i12.StoredFile?>()) {
      return (data != null ? _i12.StoredFile.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i13.Student?>()) {
      return (data != null ? _i13.Student.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i14.StudentProfile?>()) {
      return (data != null ? _i14.StudentProfile.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i15.Teacher?>()) {
      return (data != null ? _i15.Teacher.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i16.UserAboutInfo?>()) {
      return (data != null ? _i16.UserAboutInfo.fromJson(data) : null) as T;
    }
    if (t == List<_i4.CourseInfo>) {
      return (data as List).map((e) => deserialize<_i4.CourseInfo>(e)).toList()
          as T;
    }
    if (t == List<_i17.CourseInfo>) {
      return (data as List).map((e) => deserialize<_i17.CourseInfo>(e)).toList()
          as T;
    }
    if (t == List<_i18.LearningMaterial>) {
      return (data as List)
              .map((e) => deserialize<_i18.LearningMaterial>(e))
              .toList()
          as T;
    }
    if (t == List<_i19.CourseQuiz>) {
      return (data as List).map((e) => deserialize<_i19.CourseQuiz>(e)).toList()
          as T;
    }
    try {
      return _i20.Protocol().deserialize<T>(data, t);
    } on _i1.DeserializationTypeNotFoundException catch (_) {}
    try {
      return _i21.Protocol().deserialize<T>(data, t);
    } on _i1.DeserializationTypeNotFoundException catch (_) {}
    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _i2.JuniorAdmin => 'JuniorAdmin',
      _i3.AppUserProfile => 'AppUserProfile',
      _i4.CourseInfo => 'CourseInfo',
      _i5.CourseQuiz => 'CourseQuiz',
      _i6.CourseStudent => 'CourseStudent',
      _i7.CourseTeacher => 'CourseTeacher',
      _i8.EduGroup => 'EduGroup',
      _i9.InvitePreview => 'InvitePreview',
      _i10.LearningMaterial => 'LearningMaterial',
      _i11.RegistrationInvite => 'RegistrationInvite',
      _i12.StoredFile => 'StoredFile',
      _i13.Student => 'Student',
      _i14.StudentProfile => 'StudentProfile',
      _i15.Teacher => 'Teacher',
      _i16.UserAboutInfo => 'UserAboutInfo',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('edu_app.', '');
    }

    switch (data) {
      case _i2.JuniorAdmin():
        return 'JuniorAdmin';
      case _i3.AppUserProfile():
        return 'AppUserProfile';
      case _i4.CourseInfo():
        return 'CourseInfo';
      case _i5.CourseQuiz():
        return 'CourseQuiz';
      case _i6.CourseStudent():
        return 'CourseStudent';
      case _i7.CourseTeacher():
        return 'CourseTeacher';
      case _i8.EduGroup():
        return 'EduGroup';
      case _i9.InvitePreview():
        return 'InvitePreview';
      case _i10.LearningMaterial():
        return 'LearningMaterial';
      case _i11.RegistrationInvite():
        return 'RegistrationInvite';
      case _i12.StoredFile():
        return 'StoredFile';
      case _i13.Student():
        return 'Student';
      case _i14.StudentProfile():
        return 'StudentProfile';
      case _i15.Teacher():
        return 'Teacher';
      case _i16.UserAboutInfo():
        return 'UserAboutInfo';
    }
    className = _i20.Protocol().getClassNameForObject(data);
    if (className != null) {
      return 'serverpod_auth_idp.$className';
    }
    className = _i21.Protocol().getClassNameForObject(data);
    if (className != null) {
      return 'serverpod_auth_core.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'JuniorAdmin') {
      return deserialize<_i2.JuniorAdmin>(data['data']);
    }
    if (dataClassName == 'AppUserProfile') {
      return deserialize<_i3.AppUserProfile>(data['data']);
    }
    if (dataClassName == 'CourseInfo') {
      return deserialize<_i4.CourseInfo>(data['data']);
    }
    if (dataClassName == 'CourseQuiz') {
      return deserialize<_i5.CourseQuiz>(data['data']);
    }
    if (dataClassName == 'CourseStudent') {
      return deserialize<_i6.CourseStudent>(data['data']);
    }
    if (dataClassName == 'CourseTeacher') {
      return deserialize<_i7.CourseTeacher>(data['data']);
    }
    if (dataClassName == 'EduGroup') {
      return deserialize<_i8.EduGroup>(data['data']);
    }
    if (dataClassName == 'InvitePreview') {
      return deserialize<_i9.InvitePreview>(data['data']);
    }
    if (dataClassName == 'LearningMaterial') {
      return deserialize<_i10.LearningMaterial>(data['data']);
    }
    if (dataClassName == 'RegistrationInvite') {
      return deserialize<_i11.RegistrationInvite>(data['data']);
    }
    if (dataClassName == 'StoredFile') {
      return deserialize<_i12.StoredFile>(data['data']);
    }
    if (dataClassName == 'Student') {
      return deserialize<_i13.Student>(data['data']);
    }
    if (dataClassName == 'StudentProfile') {
      return deserialize<_i14.StudentProfile>(data['data']);
    }
    if (dataClassName == 'Teacher') {
      return deserialize<_i15.Teacher>(data['data']);
    }
    if (dataClassName == 'UserAboutInfo') {
      return deserialize<_i16.UserAboutInfo>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      data['className'] = dataClassName.substring(19);
      return _i20.Protocol().deserializeByClassName(data);
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      data['className'] = dataClassName.substring(20);
      return _i21.Protocol().deserializeByClassName(data);
    }
    return super.deserializeByClassName(data);
  }

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _i20.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _i21.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
