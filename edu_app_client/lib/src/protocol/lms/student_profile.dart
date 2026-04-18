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

abstract class StudentProfile implements _i1.SerializableModel {
  StudentProfile._({
    this.id,
    required this.userIdentifier,
    required this.fio,
    required this.groupName,
    required this.studentId,
    required this.program,
    required this.courseYear,
    required this.avgGrade5,
  });

  factory StudentProfile({
    int? id,
    required String userIdentifier,
    required String fio,
    required String groupName,
    required String studentId,
    required String program,
    required int courseYear,
    required double avgGrade5,
  }) = _StudentProfileImpl;

  factory StudentProfile.fromJson(Map<String, dynamic> jsonSerialization) {
    return StudentProfile(
      id: jsonSerialization['id'] as int?,
      userIdentifier: jsonSerialization['userIdentifier'] as String,
      fio: jsonSerialization['fio'] as String,
      groupName: jsonSerialization['groupName'] as String,
      studentId: jsonSerialization['studentId'] as String,
      program: jsonSerialization['program'] as String,
      courseYear: jsonSerialization['courseYear'] as int,
      avgGrade5: (jsonSerialization['avgGrade5'] as num).toDouble(),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String userIdentifier;

  String fio;

  String groupName;

  String studentId;

  String program;

  int courseYear;

  double avgGrade5;

  /// Returns a shallow copy of this [StudentProfile]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  StudentProfile copyWith({
    int? id,
    String? userIdentifier,
    String? fio,
    String? groupName,
    String? studentId,
    String? program,
    int? courseYear,
    double? avgGrade5,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'StudentProfile',
      if (id != null) 'id': id,
      'userIdentifier': userIdentifier,
      'fio': fio,
      'groupName': groupName,
      'studentId': studentId,
      'program': program,
      'courseYear': courseYear,
      'avgGrade5': avgGrade5,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _StudentProfileImpl extends StudentProfile {
  _StudentProfileImpl({
    int? id,
    required String userIdentifier,
    required String fio,
    required String groupName,
    required String studentId,
    required String program,
    required int courseYear,
    required double avgGrade5,
  }) : super._(
         id: id,
         userIdentifier: userIdentifier,
         fio: fio,
         groupName: groupName,
         studentId: studentId,
         program: program,
         courseYear: courseYear,
         avgGrade5: avgGrade5,
       );

  /// Returns a shallow copy of this [StudentProfile]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  StudentProfile copyWith({
    Object? id = _Undefined,
    String? userIdentifier,
    String? fio,
    String? groupName,
    String? studentId,
    String? program,
    int? courseYear,
    double? avgGrade5,
  }) {
    return StudentProfile(
      id: id is int? ? id : this.id,
      userIdentifier: userIdentifier ?? this.userIdentifier,
      fio: fio ?? this.fio,
      groupName: groupName ?? this.groupName,
      studentId: studentId ?? this.studentId,
      program: program ?? this.program,
      courseYear: courseYear ?? this.courseYear,
      avgGrade5: avgGrade5 ?? this.avgGrade5,
    );
  }
}
