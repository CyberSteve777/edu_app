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

abstract class AppUserProfile implements _i1.SerializableModel {
  AppUserProfile._({
    this.id,
    required this.userIdentifier,
    required this.role,
    this.surname,
    this.name,
    this.patronymic,
    this.themePreference,
    this.avatarStorageKey,
    this.accountEmail,
  });

  factory AppUserProfile({
    int? id,
    required String userIdentifier,
    required String role,
    String? surname,
    String? name,
    String? patronymic,
    String? themePreference,
    String? avatarStorageKey,
    String? accountEmail,
  }) = _AppUserProfileImpl;

  factory AppUserProfile.fromJson(Map<String, dynamic> jsonSerialization) {
    return AppUserProfile(
      id: jsonSerialization['id'] as int?,
      userIdentifier: jsonSerialization['userIdentifier'] as String,
      role: jsonSerialization['role'] as String,
      surname: jsonSerialization['surname'] as String?,
      name: jsonSerialization['name'] as String?,
      patronymic: jsonSerialization['patronymic'] as String?,
      themePreference: jsonSerialization['themePreference'] as String?,
      avatarStorageKey: jsonSerialization['avatarStorageKey'] as String?,
      accountEmail: jsonSerialization['accountEmail'] as String?,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String userIdentifier;

  String role;

  String? surname;

  String? name;

  String? patronymic;

  String? themePreference;

  String? avatarStorageKey;

  String? accountEmail;

  /// Returns a shallow copy of this [AppUserProfile]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  AppUserProfile copyWith({
    int? id,
    String? userIdentifier,
    String? role,
    String? surname,
    String? name,
    String? patronymic,
    String? themePreference,
    String? avatarStorageKey,
    String? accountEmail,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AppUserProfile',
      if (id != null) 'id': id,
      'userIdentifier': userIdentifier,
      'role': role,
      if (surname != null) 'surname': surname,
      if (name != null) 'name': name,
      if (patronymic != null) 'patronymic': patronymic,
      if (themePreference != null) 'themePreference': themePreference,
      if (avatarStorageKey != null) 'avatarStorageKey': avatarStorageKey,
      if (accountEmail != null) 'accountEmail': accountEmail,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AppUserProfileImpl extends AppUserProfile {
  _AppUserProfileImpl({
    int? id,
    required String userIdentifier,
    required String role,
    String? surname,
    String? name,
    String? patronymic,
    String? themePreference,
    String? avatarStorageKey,
    String? accountEmail,
  }) : super._(
         id: id,
         userIdentifier: userIdentifier,
         role: role,
         surname: surname,
         name: name,
         patronymic: patronymic,
         themePreference: themePreference,
         avatarStorageKey: avatarStorageKey,
         accountEmail: accountEmail,
       );

  /// Returns a shallow copy of this [AppUserProfile]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  AppUserProfile copyWith({
    Object? id = _Undefined,
    String? userIdentifier,
    String? role,
    Object? surname = _Undefined,
    Object? name = _Undefined,
    Object? patronymic = _Undefined,
    Object? themePreference = _Undefined,
    Object? avatarStorageKey = _Undefined,
    Object? accountEmail = _Undefined,
  }) {
    return AppUserProfile(
      id: id is int? ? id : this.id,
      userIdentifier: userIdentifier ?? this.userIdentifier,
      role: role ?? this.role,
      surname: surname is String? ? surname : this.surname,
      name: name is String? ? name : this.name,
      patronymic: patronymic is String? ? patronymic : this.patronymic,
      themePreference: themePreference is String?
          ? themePreference
          : this.themePreference,
      avatarStorageKey: avatarStorageKey is String?
          ? avatarStorageKey
          : this.avatarStorageKey,
      accountEmail: accountEmail is String? ? accountEmail : this.accountEmail,
    );
  }
}
