import 'dart:typed_data';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'auth_guard.dart';

/// Transcription for Echo.
///
/// The free MVP transcribes in the browser with the Web Speech API
/// (`speech_to_text` on Flutter web). This service validates uploaded audio
/// and tells the client to use that free path. No paid transcription API is
/// called.
class TranscriptionService {
  TranscriptionService({AuthGuard? authGuard})
    : _authGuard = authGuard ?? const AuthGuard();

  final AuthGuard _authGuard;

  static const maxAudioBytes = 5 * 1024 * 1024;

  Future<TranscriptionResult> transcribeAudio(
    Session session,
    ByteData audioBytes,
  ) async {
    _authGuard.requireUserId(session);
    final length = audioBytes.lengthInBytes;
    if (length == 0) {
      throw EchoException(message: 'Audio cannot be empty.');
    }
    if (length > maxAudioBytes) {
      throw EchoException(
        message: 'Audio is too large. Keep recordings under 5 MB.',
      );
    }

    // TODO: Replace or augment the default transcription with an Adaption fine-tuned model when available.
    return TranscriptionResult(
      transcript: null,
      useBrowserFallback: true,
      message:
          'Server-side transcription is not configured. Use the free browser speech recognition flow.',
    );
  }
}
