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

abstract class Teacher implements _i1.SerializableModel {
  Teacher._({
    this.id,
    required this.userIdentifier,
    this.statusText,
  });

  factory Teacher({
    int? id,
    required String userIdentifier,
    String? statusText,
  }) = _TeacherImpl;

  factory Teacher.fromJson(Map<String, dynamic> jsonSerialization) {
    return Teacher(
      id: jsonSerialization['id'] as int?,
      userIdentifier: jsonSerialization['userIdentifier'] as String,
      statusText: jsonSerialization['statusText'] as String?,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String userIdentifier;

  String? statusText;

  /// Returns a shallow copy of this [Teacher]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Teacher copyWith({
    int? id,
    String? userIdentifier,
    String? statusText,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Teacher',
      if (id != null) 'id': id,
      'userIdentifier': userIdentifier,
      if (statusText != null) 'statusText': statusText,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _TeacherImpl extends Teacher {
  _TeacherImpl({
    int? id,
    required String userIdentifier,
    String? statusText,
  }) : super._(
         id: id,
         userIdentifier: userIdentifier,
         statusText: statusText,
       );

  /// Returns a shallow copy of this [Teacher]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Teacher copyWith({
    Object? id = _Undefined,
    String? userIdentifier,
    Object? statusText = _Undefined,
  }) {
    return Teacher(
      id: id is int? ? id : this.id,
      userIdentifier: userIdentifier ?? this.userIdentifier,
      statusText: statusText is String? ? statusText : this.statusText,
    );
  }
}
