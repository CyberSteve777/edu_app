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
import 'package:serverpod/serverpod.dart' as _i1;

abstract class InvitePreview
    implements _i1.SerializableModel, _i1.ProtocolSerialization {
  InvitePreview._({
    required this.valid,
    this.surname,
    this.name,
    this.patronymic,
    this.intendedRole,
    this.statusText,
    this.registeredEmail,
  });

  factory InvitePreview({
    required bool valid,
    String? surname,
    String? name,
    String? patronymic,
    String? intendedRole,
    String? statusText,
    String? registeredEmail,
  }) = _InvitePreviewImpl;

  factory InvitePreview.fromJson(Map<String, dynamic> jsonSerialization) {
    return InvitePreview(
      valid: _i1.BoolJsonExtension.fromJson(jsonSerialization['valid']),
      surname: jsonSerialization['surname'] as String?,
      name: jsonSerialization['name'] as String?,
      patronymic: jsonSerialization['patronymic'] as String?,
      intendedRole: jsonSerialization['intendedRole'] as String?,
      statusText: jsonSerialization['statusText'] as String?,
      registeredEmail: jsonSerialization['registeredEmail'] as String?,
    );
  }

  bool valid;

  String? surname;

  String? name;

  String? patronymic;

  String? intendedRole;

  String? statusText;

  String? registeredEmail;

  /// Returns a shallow copy of this [InvitePreview]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  InvitePreview copyWith({
    bool? valid,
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
      '__className__': 'InvitePreview',
      'valid': valid,
      if (surname != null) 'surname': surname,
      if (name != null) 'name': name,
      if (patronymic != null) 'patronymic': patronymic,
      if (intendedRole != null) 'intendedRole': intendedRole,
      if (statusText != null) 'statusText': statusText,
      if (registeredEmail != null) 'registeredEmail': registeredEmail,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'InvitePreview',
      'valid': valid,
      if (surname != null) 'surname': surname,
      if (name != null) 'name': name,
      if (patronymic != null) 'patronymic': patronymic,
      if (intendedRole != null) 'intendedRole': intendedRole,
      if (statusText != null) 'statusText': statusText,
      if (registeredEmail != null) 'registeredEmail': registeredEmail,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _InvitePreviewImpl extends InvitePreview {
  _InvitePreviewImpl({
    required bool valid,
    String? surname,
    String? name,
    String? patronymic,
    String? intendedRole,
    String? statusText,
    String? registeredEmail,
  }) : super._(
         valid: valid,
         surname: surname,
         name: name,
         patronymic: patronymic,
         intendedRole: intendedRole,
         statusText: statusText,
         registeredEmail: registeredEmail,
       );

  /// Returns a shallow copy of this [InvitePreview]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  InvitePreview copyWith({
    bool? valid,
    Object? surname = _Undefined,
    Object? name = _Undefined,
    Object? patronymic = _Undefined,
    Object? intendedRole = _Undefined,
    Object? statusText = _Undefined,
    Object? registeredEmail = _Undefined,
  }) {
    return InvitePreview(
      valid: valid ?? this.valid,
      surname: surname is String? ? surname : this.surname,
      name: name is String? ? name : this.name,
      patronymic: patronymic is String? ? patronymic : this.patronymic,
      intendedRole: intendedRole is String? ? intendedRole : this.intendedRole,
      statusText: statusText is String? ? statusText : this.statusText,
      registeredEmail: registeredEmail is String?
          ? registeredEmail
          : this.registeredEmail,
    );
  }
}
