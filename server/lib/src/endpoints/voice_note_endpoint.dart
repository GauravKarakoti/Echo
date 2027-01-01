import 'dart:typed_data';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/transcription_service.dart';
import '../services/voice_note_service.dart';

/// Thin endpoint for voice notes. Business logic lives in services.
class VoiceNoteEndpoint extends Endpoint {
  VoiceNoteEndpoint({
    VoiceNoteService? notes,
    TranscriptionService? transcription,
  }) : _notes = notes ?? VoiceNoteService(),
       _transcription = transcription ?? TranscriptionService();

  final VoiceNoteService _notes;
  final TranscriptionService _transcription;

  @override
  bool get requireLogin => true;

  Future<VoiceNote> createNote(
    Session session,
    String transcript,
    List<String> tags,
  ) {
    return _notes.createNote(session, transcript: transcript, tags: tags);
  }

  Future<List<VoiceNote>> listNotes(Session session) {
    return _notes.listNotes(session);
  }

  Stream<VoiceNoteEvent> streamNotes(Session session) {
    return _notes.streamNotes(session);
  }

  Future<void> deleteNote(Session session, UuidValue noteId) {
    return _notes.deleteNote(session, noteId);
  }

  Future<TranscriptionResult> transcribeAudio(
    Session session,
    ByteData audioBytes,
  ) {
    return _transcription.transcribeAudio(session, audioBytes);
  }
}
