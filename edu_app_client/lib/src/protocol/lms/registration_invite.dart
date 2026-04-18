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

abstract class RegistrationInvite implements _i1.SerializableModel {
  RegistrationInvite._({
    this.id,
    required this.inviteCode,
    required this.surname,
    required this.name,
    required this.patronymic,
    required this.intendedRole,
    this.statusText,
    required this.registeredEmail,
  });

  factory RegistrationInvite({
    int? id,
    required String inviteCode,
    required String surname,
    required String name,
    required String patronymic,
    required String intendedRole,
    String? statusText,
    required String registeredEmail,
  }) = _RegistrationInviteImpl;

  factory RegistrationInvite.fromJson(Map<String, dynamic> jsonSerialization) {
    return RegistrationInvite(
      id: jsonSerialization['id'] as int?,
      inviteCode: jsonSerialization['inviteCode'] as String,
      surname: jsonSerialization['surname'] as String,
      name: jsonSerialization['name'] as String,
      patronymic: jsonSerialization['patronymic'] as String,
      intendedRole: jsonSerialization['intendedRole'] as String,
      statusText: jsonSerialization['statusText'] as String?,
      registeredEmail: jsonSerialization['registeredEmail'] as String,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String inviteCode;

  String surname;

  String name;

  String patronymic;

  String intendedRole;

  String? statusText;

  String registeredEmail;

  /// Returns a shallow copy of this [RegistrationInvite]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  RegistrationInvite copyWith({
    int? id,
    String? inviteCode,
    String? surname,
    String? name,
    String? patronymic,
    String? intendedRole,
    String? statusText,
    String? registeredEmail,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RegistrationInvite',
      if (id != null) 'id': id,
      'inviteCode': inviteCode,
      'surname': surname,
      'name': name,
      'patronymic': patronymic,
      'intendedRole': intendedRole,
      if (statusText != null) 'statusText': statusText,
      'registeredEmail': registeredEmail,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RegistrationInviteImpl extends RegistrationInvite {
  _RegistrationInviteImpl({
    int? id,
    required String inviteCode,
    required String surname,
    required String name,
    required String patronymic,
    required String intendedRole,
    String? statusText,
    required String registeredEmail,
  }) : super._(
         id: id,
         inviteCode: inviteCode,
         surname: surname,
         name: name,
         patronymic: patronymic,
         intendedRole: intendedRole,
         statusText: statusText,
         registeredEmail: registeredEmail,
       );

  /// Returns a shallow copy of this [RegistrationInvite]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  RegistrationInvite copyWith({
    Object? id = _Undefined,
    String? inviteCode,
    String? surname,
    String? name,
    String? patronymic,
    String? intendedRole,
    Object? statusText = _Undefined,
    String? registeredEmail,
  }) {
    return RegistrationInvite(
      id: id is int? ? id : this.id,
      inviteCode: inviteCode ?? this.inviteCode,
      surname: surname ?? this.surname,
      name: name ?? this.name,
      patronymic: patronymic ?? this.patronymic,
      intendedRole: intendedRole ?? this.intendedRole,
      statusText: statusText is String? ? statusText : this.statusText,
      registeredEmail: registeredEmail ?? this.registeredEmail,
    );
  }
}
