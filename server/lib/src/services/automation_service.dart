import 'package:serverpod/serverpod.dart';
import 'package:serverpod_auth_idp_server/providers/email.dart';

import '../generated/protocol.dart';
import 'auth_guard.dart';
import 'brevo_email_service.dart';
import 'voice_note_service.dart';

/// Emails a note through Brevo. No local workflow runner is required.
class AutomationService {
  AutomationService({
    VoiceNoteService? notes,
    AuthGuard? authGuard,
    BrevoEmailService? brevo,
  }) : _notes = notes ?? VoiceNoteService(),
       _authGuard = authGuard ?? const AuthGuard(),
       _brevo = brevo ?? BrevoEmailService();

  final VoiceNoteService _notes;
  final AuthGuard _authGuard;
  final BrevoEmailService _brevo;

  Future<WorkflowResult> triggerEmailWorkflow(
    Session session,
    UuidValue noteId,
  ) async {
    final note = await _notes.requireOwnedNote(session, noteId);
    if (_brevo.readConfig(session) == null) {
      return WorkflowResult(
        success: false,
        message:
            'Brevo is not configured. Set brevoApiKey and brevoSenderEmail in server secrets.',
      );
    }

    final recipient = await _resolveRecipient(session);
    if (recipient == null) {
      return WorkflowResult(
        success: false,
        message: 'No email address is available for the signed-in user.',
      );
    }

    final tags = note.tags.isEmpty ? 'none' : note.tags.join(', ');
    final result = await _brevo.send(
      session,
      toEmail: recipient,
      subject: 'Echo note: ${note.title}',
      textContent:
          '${note.title}\n\n${note.transcript}\n\nTags: $tags\nCreated: ${note.createdAt.toUtc().toIso8601String()}',
    );

    if (!result.success) {
      return WorkflowResult(
        success: false,
        message: result.message,
        statusCode: result.statusCode,
      );
    }

    return WorkflowResult(
      success: true,
      message: 'Note emailed to $recipient through Brevo.',
      statusCode: result.statusCode,
    );
  }

  Future<String?> _resolveRecipient(Session session) async {
    final override = session.passwords['brevoNoteRecipient']?.trim();
    if (override != null && override.isNotEmpty) {
      return override;
    }

    final userId = _authGuard.requireUserId(session);
    final account = await EmailAccount.db.findFirstRow(
      session,
      where: (t) => t.authUserId.equals(userId),
    );
    final email = account?.email.trim();
    if (email == null || email.isEmpty) {
      return null;
    }
    return email;
  }
}
