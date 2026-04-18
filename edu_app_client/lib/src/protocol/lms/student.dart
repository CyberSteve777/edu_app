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

abstract class Student implements _i1.SerializableModel {
  Student._({
    this.id,
    required this.userIdentifier,
    this.groupId,
    this.statusText,
  });

  factory Student({
    int? id,
    required String userIdentifier,
    int? groupId,
    String? statusText,
  }) = _StudentImpl;

  factory Student.fromJson(Map<String, dynamic> jsonSerialization) {
    return Student(
      id: jsonSerialization['id'] as int?,
      userIdentifier: jsonSerialization['userIdentifier'] as String,
      groupId: jsonSerialization['groupId'] as int?,
      statusText: jsonSerialization['statusText'] as String?,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String userIdentifier;

  int? groupId;

  String? statusText;

  /// Returns a shallow copy of this [Student]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Student copyWith({
    int? id,
    String? userIdentifier,
    int? groupId,
    String? statusText,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Student',
      if (id != null) 'id': id,
      'userIdentifier': userIdentifier,
      if (groupId != null) 'groupId': groupId,
      if (statusText != null) 'statusText': statusText,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _StudentImpl extends Student {
  _StudentImpl({
    int? id,
    required String userIdentifier,
    int? groupId,
    String? statusText,
  }) : super._(
         id: id,
         userIdentifier: userIdentifier,
         groupId: groupId,
         statusText: statusText,
       );

  /// Returns a shallow copy of this [Student]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Student copyWith({
    Object? id = _Undefined,
    String? userIdentifier,
    Object? groupId = _Undefined,
    Object? statusText = _Undefined,
  }) {
    return Student(
      id: id is int? ? id : this.id,
      userIdentifier: userIdentifier ?? this.userIdentifier,
      groupId: groupId is int? ? groupId : this.groupId,
      statusText: statusText is String? ? statusText : this.statusText,
    );
  }
}
