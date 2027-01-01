import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'auth_guard.dart';
import 'title_summarizer.dart';

/// Business logic for creating, listing, streaming, and deleting voice notes.
class VoiceNoteService {
  VoiceNoteService({
    AuthGuard? authGuard,
    TitleSummarizer? summarizer,
  }) : _authGuard = authGuard ?? const AuthGuard(),
       _summarizer = summarizer ?? const TitleSummarizer();

  final AuthGuard _authGuard;
  final TitleSummarizer _summarizer;

  static const _maxTranscriptLength = 20000;
  static const _maxTags = 12;
  static const _listCacheLifetime = Duration(seconds: 30);

  Future<VoiceNote> createNote(
    Session session, {
    required String transcript,
    required List<String> tags,
  }) async {
    final userId = _authGuard.requireUserId(session);
    final cleaned = transcript.trim();
    if (cleaned.isEmpty) {
      throw EchoException(message: 'Transcript cannot be empty.');
    }
    if (cleaned.length > _maxTranscriptLength) {
      throw EchoException(
        message:
            'Transcript is too long. Keep it under $_maxTranscriptLength characters.',
      );
    }

    final note = VoiceNote(
      userId: userId,
      title: _summarizer.summarize(cleaned),
      transcript: cleaned,
      audioUrl: null,
      tags: _normalizeTags(tags),
      createdAt: DateTime.now().toUtc(),
      isProcessed: true,
    );

    final inserted = await VoiceNote.db.insertRow(session, note);
    await _invalidateListCache(session, userId);
    await session.messages.postMessage(
      _authGuard.notesChannel(userId),
      VoiceNoteEvent(
        type: VoiceNoteEventType.created,
        note: inserted,
        noteId: inserted.id,
      ),
    );
    return inserted;
  }

  Future<List<VoiceNote>> listNotes(Session session) async {
    final userId = _authGuard.requireUserId(session);
    final cacheKey = _listCacheKey(userId);
    final cached = await session.caches.local.get<List<VoiceNote>>(cacheKey);
    if (cached != null) {
      return cached;
    }

    final notes = await VoiceNote.db.find(
      session,
      where: (t) => t.userId.equals(userId),
      orderBy: (t) => t.createdAt.desc(),
    );
    await session.caches.local.put(
      cacheKey,
      notes,
      lifetime: _listCacheLifetime,
    );
    return notes;
  }

  Stream<VoiceNoteEvent> streamNotes(Session session) async* {
    final userId = _authGuard.requireUserId(session);
    yield* session.messages.createStream<VoiceNoteEvent>(
      _authGuard.notesChannel(userId),
    );
  }

  Future<void> deleteNote(Session session, UuidValue noteId) async {
    final userId = _authGuard.requireUserId(session);
    final note = await VoiceNote.db.findById(session, noteId);
    if (note == null || note.userId != userId) {
      throw EchoException(message: 'Note not found.');
    }

    await VoiceNote.db.deleteRow(session, note);
    await _invalidateListCache(session, userId);
    await session.messages.postMessage(
      _authGuard.notesChannel(userId),
      VoiceNoteEvent(
        type: VoiceNoteEventType.deleted,
        noteId: noteId,
      ),
    );
  }

  Future<VoiceNote> requireOwnedNote(Session session, UuidValue noteId) async {
    final userId = _authGuard.requireUserId(session);
    final note = await VoiceNote.db.findById(session, noteId);
    if (note == null || note.userId != userId) {
      throw EchoException(message: 'Note not found.');
    }
    return note;
  }

  List<String> _normalizeTags(List<String> tags) {
    final unique = <String>{};
    for (final tag in tags) {
      final cleaned = tag.trim().toLowerCase();
      if (cleaned.isEmpty) continue;
      unique.add(cleaned.length > 32 ? cleaned.substring(0, 32) : cleaned);
      if (unique.length >= _maxTags) break;
    }
    return unique.toList();
  }

  String _listCacheKey(UuidValue userId) => 'voice-notes-$userId';

  Future<void> _invalidateListCache(Session session, UuidValue userId) {
    return session.caches.local.invalidateKey(_listCacheKey(userId));
  }
}
