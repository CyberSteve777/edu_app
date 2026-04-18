import 'package:serverpod/serverpod.dart';

import '../generated/lms/invite_preview.dart';
import '../generated/lms/registration_invite.dart';

/// Validates invite codes before authentication (registration flow).
class InviteEndpoint extends Endpoint {
  @override
  bool get requireLogin => false;

  Future<InvitePreview> validateInviteCode(Session session, String code) async {
    final trimmed = code.trim().toUpperCase();
    if (trimmed.length != 20) {
      return InvitePreview(
        valid: false,
        surname: null,
        name: null,
        patronymic: null,
        intendedRole: null,
        statusText: null,
        registeredEmail: null,
      );
    }

    final invite = await RegistrationInvite.db.findFirstRow(
      session,
      where: (t) => t.inviteCode.equals(trimmed),
    );

    if (invite == null) {
      return InvitePreview(
        valid: false,
        surname: null,
        name: null,
        patronymic: null,
        intendedRole: null,
        statusText: null,
        registeredEmail: null,
      );
    }

    return InvitePreview(
      valid: true,
      surname: invite.surname,
      name: invite.name,
      patronymic: invite.patronymic,
      intendedRole: invite.intendedRole,
      statusText: invite.statusText,
      registeredEmail: invite.registeredEmail,
    );
  }
}
