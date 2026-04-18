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

abstract class JuniorAdmin implements _i1.SerializableModel {
  JuniorAdmin._({
    this.id,
    required this.username,
    required this.passwordHash,
  });

  factory JuniorAdmin({
    int? id,
    required String username,
    required String passwordHash,
  }) = _JuniorAdminImpl;

  factory JuniorAdmin.fromJson(Map<String, dynamic> jsonSerialization) {
    return JuniorAdmin(
      id: jsonSerialization['id'] as int?,
      username: jsonSerialization['username'] as String,
      passwordHash: jsonSerialization['passwordHash'] as String,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String username;

  String passwordHash;

  /// Returns a shallow copy of this [JuniorAdmin]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  JuniorAdmin copyWith({
    int? id,
    String? username,
    String? passwordHash,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'JuniorAdmin',
      if (id != null) 'id': id,
      'username': username,
      'passwordHash': passwordHash,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _JuniorAdminImpl extends JuniorAdmin {
  _JuniorAdminImpl({
    int? id,
    required String username,
    required String passwordHash,
  }) : super._(
         id: id,
         username: username,
         passwordHash: passwordHash,
       );

  /// Returns a shallow copy of this [JuniorAdmin]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  JuniorAdmin copyWith({
    Object? id = _Undefined,
    String? username,
    String? passwordHash,
  }) {
    return JuniorAdmin(
      id: id is int? ? id : this.id,
      username: username ?? this.username,
      passwordHash: passwordHash ?? this.passwordHash,
    );
  }
}
