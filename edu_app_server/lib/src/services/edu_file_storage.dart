import 'dart:io';
import 'dart:typed_data';

import 'package:serverpod/serverpod.dart';

import '../generated/lms/stored_file.dart';

/// Binary files on disk (shared volume / host path). Metadata in [StoredFile].
class EduFileStorage {
  EduFileStorage(this.rootDir);

  final Directory rootDir;

  static EduFileStorage fromSession(Session session) {
    final raw = session.passwords['EduFilesStoragePath'] ?? 'data/edu_files';
    final dir = Directory(raw);
    if (!dir.existsSync()) {
      dir.createSync(recursive: true);
    }
    return EduFileStorage(dir);
  }

  File _fileForKey(String storageKey) {
    return File('${rootDir.path}${Platform.pathSeparator}$storageKey');
  }

  Future<StoredFile> saveBytes({
    required Session session,
    required Uint8List bytes,
    required String originalName,
    required String mimeType,
    required String fileKind,
    String? ownerUserIdentifier,
    int? relatedCourseId,
  }) async {
    final key = Uuid().v4();
    final f = _fileForKey(key);
    await f.writeAsBytes(bytes, flush: true);
    return StoredFile.db.insertRow(
      session,
      StoredFile(
        storageKey: key,
        originalName: originalName,
        mimeType: mimeType,
        sizeBytes: bytes.length,
        ownerUserIdentifier: ownerUserIdentifier,
        relatedCourseId: relatedCourseId,
        fileKind: fileKind,
      ),
    );
  }

  Future<Uint8List?> readBytes(Session session, String storageKey) async {
    final f = _fileForKey(storageKey);
    if (!f.existsSync()) return null;
    return f.readAsBytes();
  }

  Future<void> deleteIfExists(Session session, StoredFile row) async {
    final f = _fileForKey(row.storageKey);
    if (f.existsSync()) {
      await f.delete();
    }
    await StoredFile.db.deleteRow(session, row);
  }
}
