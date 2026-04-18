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
import 'package:serverpod/serverpod.dart' as _i1;
import '../lms/course_info.dart' as _i2;
import 'package:edu_app_server/src/generated/protocol.dart' as _i3;

abstract class UserAboutInfo
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  UserAboutInfo._({
    this.surname,
    this.name,
    this.patronymic,
    this.statusText,
    this.accountEmail,
    required this.coursesAsStudent,
    required this.coursesAsTeacher,
  });

  factory UserAboutInfo({
    String? surname,
    String? name,
    String? patronymic,
    String? statusText,
    String? accountEmail,
    required List<_i2.CourseInfo> coursesAsStudent,
    required List<_i2.CourseInfo> coursesAsTeacher,
  }) = _UserAboutInfoImpl;

  factory UserAboutInfo.fromJson(Map<String, dynamic> jsonSerialization) {
    return UserAboutInfo(
      surname: jsonSerialization['surname'] as String?,
      name: jsonSerialization['name'] as String?,
      patronymic: jsonSerialization['patronymic'] as String?,
      statusText: jsonSerialization['statusText'] as String?,
      accountEmail: jsonSerialization['accountEmail'] as String?,
      coursesAsStudent: _i3.Protocol().deserialize<List<_i2.CourseInfo>>(
        jsonSerialization['coursesAsStudent'],
      ),
      coursesAsTeacher: _i3.Protocol().deserialize<List<_i2.CourseInfo>>(
        jsonSerialization['coursesAsTeacher'],
      ),
    );
  }

  String? surname;

  String? name;

  String? patronymic;

  String? statusText;

  String? accountEmail;

  List<_i2.CourseInfo> coursesAsStudent;

  List<_i2.CourseInfo> coursesAsTeacher;

  /// Returns a shallow copy of this [UserAboutInfo]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  UserAboutInfo copyWith({
    String? surname,
    String? name,
    String? patronymic,
    String? statusText,
    String? accountEmail,
    List<_i2.CourseInfo>? coursesAsStudent,
    List<_i2.CourseInfo>? coursesAsTeacher,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'UserAboutInfo',
      if (surname != null) 'surname': surname,
      if (name != null) 'name': name,
      if (patronymic != null) 'patronymic': patronymic,
      if (statusText != null) 'statusText': statusText,
      if (accountEmail != null) 'accountEmail': accountEmail,
      'coursesAsStudent': coursesAsStudent.toJson(
        valueToJson: (v) => v.toJson(),
      ),
      'coursesAsTeacher': coursesAsTeacher.toJson(
        valueToJson: (v) => v.toJson(),
      ),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'UserAboutInfo',
      if (surname != null) 'surname': surname,
      if (name != null) 'name': name,
      if (patronymic != null) 'patronymic': patronymic,
      if (statusText != null) 'statusText': statusText,
      if (accountEmail != null) 'accountEmail': accountEmail,
      'coursesAsStudent': coursesAsStudent.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'coursesAsTeacher': coursesAsTeacher.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UserAboutInfoImpl extends UserAboutInfo {
  _UserAboutInfoImpl({
    String? surname,
    String? name,
    String? patronymic,
    String? statusText,
    String? accountEmail,
    required List<_i2.CourseInfo> coursesAsStudent,
    required List<_i2.CourseInfo> coursesAsTeacher,
  }) : super._(
         surname: surname,
         name: name,
         patronymic: patronymic,
         statusText: statusText,
         accountEmail: accountEmail,
         coursesAsStudent: coursesAsStudent,
         coursesAsTeacher: coursesAsTeacher,
       );

  /// Returns a shallow copy of this [UserAboutInfo]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  UserAboutInfo copyWith({
    Object? surname = _Undefined,
    Object? name = _Undefined,
    Object? patronymic = _Undefined,
    Object? statusText = _Undefined,
    Object? accountEmail = _Undefined,
    List<_i2.CourseInfo>? coursesAsStudent,
    List<_i2.CourseInfo>? coursesAsTeacher,
  }) {
    return UserAboutInfo(
      surname: surname is String? ? surname : this.surname,
      name: name is String? ? name : this.name,
      patronymic: patronymic is String? ? patronymic : this.patronymic,
      statusText: statusText is String? ? statusText : this.statusText,
      accountEmail: accountEmail is String? ? accountEmail : this.accountEmail,
      coursesAsStudent:
          coursesAsStudent ??
          this.coursesAsStudent.map((e0) => e0.copyWith()).toList(),
      coursesAsTeacher:
          coursesAsTeacher ??
          this.coursesAsTeacher.map((e0) => e0.copyWith()).toList(),
    );
  }
}
