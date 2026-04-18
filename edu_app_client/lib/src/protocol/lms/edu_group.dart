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

abstract class EduGroup implements _i1.SerializableModel {
  EduGroup._({
    this.id,
    required this.name,
    this.starostaStudentId,
  });

  factory EduGroup({
    int? id,
    required String name,
    int? starostaStudentId,
  }) = _EduGroupImpl;

  factory EduGroup.fromJson(Map<String, dynamic> jsonSerialization) {
    return EduGroup(
      id: jsonSerialization['id'] as int?,
      name: jsonSerialization['name'] as String,
      starostaStudentId: jsonSerialization['starostaStudentId'] as int?,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String name;

  int? starostaStudentId;

  /// Returns a shallow copy of this [EduGroup]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  EduGroup copyWith({
    int? id,
    String? name,
    int? starostaStudentId,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'EduGroup',
      if (id != null) 'id': id,
      'name': name,
      if (starostaStudentId != null) 'starostaStudentId': starostaStudentId,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _EduGroupImpl extends EduGroup {
  _EduGroupImpl({
    int? id,
    required String name,
    int? starostaStudentId,
  }) : super._(
         id: id,
         name: name,
         starostaStudentId: starostaStudentId,
       );

  /// Returns a shallow copy of this [EduGroup]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  EduGroup copyWith({
    Object? id = _Undefined,
    String? name,
    Object? starostaStudentId = _Undefined,
  }) {
    return EduGroup(
      id: id is int? ? id : this.id,
      name: name ?? this.name,
      starostaStudentId: starostaStudentId is int?
          ? starostaStudentId
          : this.starostaStudentId,
    );
  }
}
