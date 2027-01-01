import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'voice_note_service.dart';

/// Triggers a self-hosted n8n webhook. The webhook URL never leaves the server.
class AutomationService {
  AutomationService({
    VoiceNoteService? notes,
    http.Client? httpClient,
  }) : _notes = notes ?? VoiceNoteService(),
       _httpClient = httpClient ?? http.Client();

  final VoiceNoteService _notes;
  final http.Client _httpClient;

  Future<WorkflowResult> triggerEmailWorkflow(
    Session session,
    UuidValue noteId,
  ) async {
    final note = await _notes.requireOwnedNote(session, noteId);
    final webhookUrl = session.passwords['n8nWebhookUrl']?.trim();
    if (webhookUrl == null || webhookUrl.isEmpty) {
      return WorkflowResult(
        success: false,
        message:
            'n8n webhook URL is not configured. Set n8nWebhookUrl in server secrets.',
      );
    }

    final uri = Uri.tryParse(webhookUrl);
    if (uri == null || !(uri.isScheme('https') || uri.isScheme('http'))) {
      return WorkflowResult(
        success: false,
        message: 'Configured n8n webhook URL is invalid.',
      );
    }

    try {
      final response = await _httpClient
          .post(
            uri,
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({
              'noteId': note.id?.uuid,
              'title': note.title,
              'transcript': note.transcript,
              'tags': note.tags,
              'createdAt': note.createdAt.toUtc().toIso8601String(),
            }),
          )
          .timeout(const Duration(seconds: 20));

      if (response.statusCode < 200 || response.statusCode >= 300) {
        return WorkflowResult(
          success: false,
          message:
              'n8n webhook returned HTTP ${response.statusCode}. Check the workflow and try again.',
          statusCode: response.statusCode,
        );
      }

      return WorkflowResult(
        success: true,
        message: 'Email workflow triggered for "${note.title}".',
        statusCode: response.statusCode,
      );
    } catch (error, stackTrace) {
      session.log(
        'n8n webhook error: $error',
        level: LogLevel.warning,
        exception: error,
        stackTrace: stackTrace,
      );
      return WorkflowResult(
        success: false,
        message: 'Could not reach the n8n webhook. Confirm n8n is running.',
      );
    }
  }
}
