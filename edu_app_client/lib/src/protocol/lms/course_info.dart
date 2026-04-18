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

abstract class CourseInfo implements _i1.SerializableModel {
  CourseInfo._({
    this.id,
    required this.code,
    required this.name,
    required this.description,
    required this.semester,
    required this.teacher,
    required this.schedule,
    required this.room,
    required this.credits,
    required this.imageUrl,
    required this.progress,
  });

  factory CourseInfo({
    int? id,
    required String code,
    required String name,
    required String description,
    required String semester,
    required String teacher,
    required String schedule,
    required String room,
    required int credits,
    required String imageUrl,
    required double progress,
  }) = _CourseInfoImpl;

  factory CourseInfo.fromJson(Map<String, dynamic> jsonSerialization) {
    return CourseInfo(
      id: jsonSerialization['id'] as int?,
      code: jsonSerialization['code'] as String,
      name: jsonSerialization['name'] as String,
      description: jsonSerialization['description'] as String,
      semester: jsonSerialization['semester'] as String,
      teacher: jsonSerialization['teacher'] as String,
      schedule: jsonSerialization['schedule'] as String,
      room: jsonSerialization['room'] as String,
      credits: jsonSerialization['credits'] as int,
      imageUrl: jsonSerialization['imageUrl'] as String,
      progress: (jsonSerialization['progress'] as num).toDouble(),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String code;

  String name;

  String description;

  String semester;

  String teacher;

  String schedule;

  String room;

  int credits;

  String imageUrl;

  double progress;

  /// Returns a shallow copy of this [CourseInfo]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  CourseInfo copyWith({
    int? id,
    String? code,
    String? name,
    String? description,
    String? semester,
    String? teacher,
    String? schedule,
    String? room,
    int? credits,
    String? imageUrl,
    double? progress,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CourseInfo',
      if (id != null) 'id': id,
      'code': code,
      'name': name,
      'description': description,
      'semester': semester,
      'teacher': teacher,
      'schedule': schedule,
      'room': room,
      'credits': credits,
      'imageUrl': imageUrl,
      'progress': progress,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CourseInfoImpl extends CourseInfo {
  _CourseInfoImpl({
    int? id,
    required String code,
    required String name,
    required String description,
    required String semester,
    required String teacher,
    required String schedule,
    required String room,
    required int credits,
    required String imageUrl,
    required double progress,
  }) : super._(
         id: id,
         code: code,
         name: name,
         description: description,
         semester: semester,
         teacher: teacher,
         schedule: schedule,
         room: room,
         credits: credits,
         imageUrl: imageUrl,
         progress: progress,
       );

  /// Returns a shallow copy of this [CourseInfo]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  CourseInfo copyWith({
    Object? id = _Undefined,
    String? code,
    String? name,
    String? description,
    String? semester,
    String? teacher,
    String? schedule,
    String? room,
    int? credits,
    String? imageUrl,
    double? progress,
  }) {
    return CourseInfo(
      id: id is int? ? id : this.id,
      code: code ?? this.code,
      name: name ?? this.name,
      description: description ?? this.description,
      semester: semester ?? this.semester,
      teacher: teacher ?? this.teacher,
      schedule: schedule ?? this.schedule,
      room: room ?? this.room,
      credits: credits ?? this.credits,
      imageUrl: imageUrl ?? this.imageUrl,
      progress: progress ?? this.progress,
    );
  }
}
