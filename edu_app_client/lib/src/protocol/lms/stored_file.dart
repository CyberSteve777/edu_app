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

abstract class StoredFile implements _i1.SerializableModel {
  StoredFile._({
    this.id,
    required this.storageKey,
    required this.originalName,
    required this.mimeType,
    required this.sizeBytes,
    this.ownerUserIdentifier,
    this.relatedCourseId,
    required this.fileKind,
  });

  factory StoredFile({
    int? id,
    required String storageKey,
    required String originalName,
    required String mimeType,
    required int sizeBytes,
    String? ownerUserIdentifier,
    int? relatedCourseId,
    required String fileKind,
  }) = _StoredFileImpl;

  factory StoredFile.fromJson(Map<String, dynamic> jsonSerialization) {
    return StoredFile(
      id: jsonSerialization['id'] as int?,
      storageKey: jsonSerialization['storageKey'] as String,
      originalName: jsonSerialization['originalName'] as String,
      mimeType: jsonSerialization['mimeType'] as String,
      sizeBytes: jsonSerialization['sizeBytes'] as int,
      ownerUserIdentifier: jsonSerialization['ownerUserIdentifier'] as String?,
      relatedCourseId: jsonSerialization['relatedCourseId'] as int?,
      fileKind: jsonSerialization['fileKind'] as String,
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  String storageKey;

  String originalName;

  String mimeType;

  int sizeBytes;

  String? ownerUserIdentifier;

  int? relatedCourseId;

  String fileKind;

  /// Returns a shallow copy of this [StoredFile]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  StoredFile copyWith({
    int? id,
    String? storageKey,
    String? originalName,
    String? mimeType,
    int? sizeBytes,
    String? ownerUserIdentifier,
    int? relatedCourseId,
    String? fileKind,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'StoredFile',
      if (id != null) 'id': id,
      'storageKey': storageKey,
      'originalName': originalName,
      'mimeType': mimeType,
      'sizeBytes': sizeBytes,
      if (ownerUserIdentifier != null)
        'ownerUserIdentifier': ownerUserIdentifier,
      if (relatedCourseId != null) 'relatedCourseId': relatedCourseId,
      'fileKind': fileKind,
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _StoredFileImpl extends StoredFile {
  _StoredFileImpl({
    int? id,
    required String storageKey,
    required String originalName,
    required String mimeType,
    required int sizeBytes,
    String? ownerUserIdentifier,
    int? relatedCourseId,
    required String fileKind,
  }) : super._(
         id: id,
         storageKey: storageKey,
         originalName: originalName,
         mimeType: mimeType,
         sizeBytes: sizeBytes,
         ownerUserIdentifier: ownerUserIdentifier,
         relatedCourseId: relatedCourseId,
         fileKind: fileKind,
       );

  /// Returns a shallow copy of this [StoredFile]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  StoredFile copyWith({
    Object? id = _Undefined,
    String? storageKey,
    String? originalName,
    String? mimeType,
    int? sizeBytes,
    Object? ownerUserIdentifier = _Undefined,
    Object? relatedCourseId = _Undefined,
    String? fileKind,
  }) {
    return StoredFile(
      id: id is int? ? id : this.id,
      storageKey: storageKey ?? this.storageKey,
      originalName: originalName ?? this.originalName,
      mimeType: mimeType ?? this.mimeType,
      sizeBytes: sizeBytes ?? this.sizeBytes,
      ownerUserIdentifier: ownerUserIdentifier is String?
          ? ownerUserIdentifier
          : this.ownerUserIdentifier,
      relatedCourseId: relatedCourseId is int?
          ? relatedCourseId
          : this.relatedCourseId,
      fileKind: fileKind ?? this.fileKind,
    );
  }
}
