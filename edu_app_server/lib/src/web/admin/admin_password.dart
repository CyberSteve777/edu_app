import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:serverpod/serverpod.dart';

String adminHashPassword(Session session, String plain) {
  final pepper = session.passwords['AdminPasswordPepper'] ?? '';
  return sha256.convert(utf8.encode('$pepper::$plain')).toString();
}

bool adminVerifyPassword(Session session, String plain, String storedHash) {
  return adminHashPassword(session, plain) == storedHash;
}
