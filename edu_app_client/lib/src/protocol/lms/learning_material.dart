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

abstract class LearningMaterial implements _i1.SerializableModel {
  LearningMaterial._({
    this.id,
    required this.courseId,
    required this.title,
    required this.body,
    required this.sortIndex,
  });

  factory LearningMaterial({
    int? id,
    required int courseId,
    required String title,
    required String body,
    required int sortIndex,
  }) = _LearningMaterialImpl;

  factory LearningMaterial.fromJson(Map<String, dynamic> jsonSerialization) {
    return LearningMaterial(
      id: jsonSerialization['id'] as int?,
      courseId: jsonSerialization['courseId'] as int,
      title: jsonSerialization['title'] as String,
      body: jsonSerialization['body'] as String,
      sortIndex: jsonSerialization['sortIndex'] as int,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int courseId;

  String title;

  String body;

  int sortIndex;

  /// Returns a shallow copy of this [LearningMaterial]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  LearningMaterial copyWith({
    int? id,
    int? courseId,
    String? title,
    String? body,
    int? sortIndex,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'LearningMaterial',
      if (id != null) 'id': id,
      'courseId': courseId,
      'title': title,
      'body': body,
      'sortIndex': sortIndex,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _LearningMaterialImpl extends LearningMaterial {
  _LearningMaterialImpl({
    int? id,
    required int courseId,
    required String title,
    required String body,
    required int sortIndex,
  }) : super._(
         id: id,
         courseId: courseId,
         title: title,
         body: body,
         sortIndex: sortIndex,
       );

  /// Returns a shallow copy of this [LearningMaterial]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  LearningMaterial copyWith({
    Object? id = _Undefined,
    int? courseId,
    String? title,
    String? body,
    int? sortIndex,
  }) {
    return LearningMaterial(
      id: id is int? ? id : this.id,
      courseId: courseId ?? this.courseId,
      title: title ?? this.title,
      body: body ?? this.body,
      sortIndex: sortIndex ?? this.sortIndex,
    );
  }
}
