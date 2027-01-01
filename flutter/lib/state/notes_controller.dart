import 'dart:async';

import 'package:client/echo_client.dart';
import 'package:flutter/foundation.dart';

import '../client.dart';

class NotesController extends ChangeNotifier {
  final List<VoiceNote> notes = [];
  bool loading = false;
  String? error;
  StreamSubscription<VoiceNoteEvent>? _subscription;

  List<VoiceNote> get recentNotes => notes.take(8).toList();

  Future<void> start() async {
    await refresh();
    await _subscription?.cancel();
    _subscription = client.voiceNote.streamNotes().listen(
      _onEvent,
      onError: (Object err) {
        error = '$err';
        notifyListeners();
      },
    );
  }

  Future<void> refresh() async {
    loading = true;
    error = null;
    notifyListeners();
    try {
      final loaded = await client.voiceNote.listNotes();
      notes
        ..clear()
        ..addAll(loaded);
    } catch (err) {
      error = '$err';
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  Future<VoiceNote> createNote(String transcript, List<String> tags) async {
    final note = await client.voiceNote.createNote(transcript, tags);
    _upsert(note);
    return note;
  }

  Future<void> deleteNote(UuidValue noteId) async {
    await client.voiceNote.deleteNote(noteId);
    notes.removeWhere((note) => note.id == noteId);
    notifyListeners();
  }

  void _onEvent(VoiceNoteEvent event) {
    switch (event.type) {
      case VoiceNoteEventType.created:
        final note = event.note;
        if (note != null) {
          _upsert(note);
        }
      case VoiceNoteEventType.deleted:
        final id = event.noteId;
        if (id != null) {
          notes.removeWhere((note) => note.id == id);
          notifyListeners();
        }
    }
  }

  void _upsert(VoiceNote note) {
    notes.removeWhere((existing) => existing.id == note.id);
    notes.insert(0, note);
    notifyListeners();
  }

  @override
  void dispose() {
    unawaited(_subscription?.cancel());
    super.dispose();
  }
}
