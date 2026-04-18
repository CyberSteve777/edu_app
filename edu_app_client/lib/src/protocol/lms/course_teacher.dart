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

abstract class CourseTeacher implements _i1.SerializableModel {
  CourseTeacher._({
    this.id,
    required this.teacherId,
    required this.courseId,
  });

  factory CourseTeacher({
    int? id,
    required int teacherId,
    required int courseId,
  }) = _CourseTeacherImpl;

  factory CourseTeacher.fromJson(Map<String, dynamic> jsonSerialization) {
    return CourseTeacher(
      id: jsonSerialization['id'] as int?,
      teacherId: jsonSerialization['teacherId'] as int,
      courseId: jsonSerialization['courseId'] as int,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int teacherId;

  int courseId;

  /// Returns a shallow copy of this [CourseTeacher]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  CourseTeacher copyWith({
    int? id,
    int? teacherId,
    int? courseId,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CourseTeacher',
      if (id != null) 'id': id,
      'teacherId': teacherId,
      'courseId': courseId,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CourseTeacherImpl extends CourseTeacher {
  _CourseTeacherImpl({
    int? id,
    required int teacherId,
    required int courseId,
  }) : super._(
         id: id,
         teacherId: teacherId,
         courseId: courseId,
       );

  /// Returns a shallow copy of this [CourseTeacher]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  CourseTeacher copyWith({
    Object? id = _Undefined,
    int? teacherId,
    int? courseId,
  }) {
    return CourseTeacher(
      id: id is int? ? id : this.id,
      teacherId: teacherId ?? this.teacherId,
      courseId: courseId ?? this.courseId,
    );
  }
}
