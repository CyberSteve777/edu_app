import 'dart:convert';
import 'dart:typed_data';

import 'package:edu_app_client/edu_app_client.dart';
import 'package:flutter/material.dart';

import '../../main.dart' show client;

/// Short label: «Фамилия И.О.»
String shortUserLabel(AppUserProfile? p) {
  if (p == null) return '';
  final sn = p.surname?.trim() ?? '';
  final i = (p.name != null && p.name!.trim().isNotEmpty) ? '${p.name!.trim()[0]}.' : '';
  final o = (p.patronymic != null && p.patronymic!.trim().isNotEmpty) ? '${p.patronymic!.trim()[0]}.' : '';
  final parts = [sn, '$i$o'.trim()].where((e) => e.isNotEmpty).join(' ');
  return parts.trim();
}

String fullFio(AppUserProfile? p) {
  if (p == null) return '';
  return [p.surname, p.name, p.patronymic]
      .where((e) => e != null && e.trim().isNotEmpty)
      .map((e) => e!.trim())
      .join(' ');
}

String welcomeFirstName(AppUserProfile? p) {
  final n = p?.name?.trim();
  if (n != null && n.isNotEmpty) return n;
  final sn = p?.surname?.trim();
  if (sn != null && sn.isNotEmpty) return sn;
  return '';
}

/// Две буквы для аватара-заглушки (инициалы).
String profileInitials(AppUserProfile? p) {
  if (p == null) return '?';
  final a = (p.surname != null && p.surname!.trim().isNotEmpty) ? p.surname!.trim()[0] : '';
  final b = (p.name != null && p.name!.trim().isNotEmpty) ? p.name!.trim()[0] : '';
  var s = ('$a$b').toUpperCase();
  if (s.isNotEmpty) return s.length > 2 ? s.substring(0, 2) : s;
  final em = p.accountEmail?.trim();
  if (em != null && em.isNotEmpty) {
    return em[0].toUpperCase();
  }
  return '?';
}

Uint8List? decodeAvatarBytes(String? avatarBase64) {
  final raw = avatarBase64?.trim();
  if (raw == null || raw.isEmpty) return null;
  try {
    final payload = raw.startsWith('data:') ? raw.split(',').last : raw;
    return base64Decode(payload);
  } catch (_) {
    return null;
  }
}

Widget profileAvatar(AppUserProfile? profile, {double radius = 18}) {
  final key = profile?.avatarStorageKey?.trim();
  if (key == null || key.isEmpty) {
    return CircleAvatar(
      radius: radius,
      child: Icon(Icons.person, size: radius * 1.1),
    );
  }
  return FutureBuilder<String?>(
    future: client.lms.getMyProfileAvatarDataUrl(),
    builder: (context, snapshot) {
      final bytes = decodeAvatarBytes(snapshot.data);
      if (bytes != null) {
        return CircleAvatar(
          radius: radius,
          backgroundImage: MemoryImage(bytes),
        );
      }
      return CircleAvatar(
        radius: radius,
        child: snapshot.connectionState == ConnectionState.waiting
            ? SizedBox(width: radius, height: radius, child: const CircularProgressIndicator(strokeWidth: 2))
            : Icon(Icons.person, size: radius * 1.1),
      );
    },
  );
}
