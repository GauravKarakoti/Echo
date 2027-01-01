// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../services/speech_service.dart';
import '../state/notes_controller.dart';
import '../theme.dart';
import '../widgets/waveform.dart';

class RecordScreen extends StatefulWidget {
  const RecordScreen({super.key, required this.notes});

  final NotesController notes;

  @override
  State<RecordScreen> createState() => _RecordScreenState();
}

class _RecordScreenState extends State<RecordScreen> {
  final _speech = SpeechService();
  final _fallbackController = TextEditingController();
  bool _recording = false;
  bool _busy = false;
  bool _speechAvailable = false;

  @override
  void initState() {
    super.initState();
    _speech.initialize().then((available) {
      if (mounted) setState(() => _speechAvailable = available);
    });
    widget.notes.addListener(_onNotes);
  }

  void _onNotes() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    widget.notes.removeListener(_onNotes);
    _fallbackController.dispose();
    super.dispose();
  }

  Future<void> _start() async {
    if (_busy) return;
    setState(() => _recording = true);
    await _speech.start();
  }

  Future<void> _stop() async {
    if (!_recording) return;
    setState(() {
      _recording = false;
      _busy = true;
    });
    try {
      final capture = await _speech.stop();
      var transcript = capture.transcript;
      if (transcript.isEmpty) {
        transcript = _fallbackController.text.trim();
      }
      if (transcript.isEmpty) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(capture.message ?? 'Nothing to save.')),
        );
        return;
      }
      await widget.notes.createNote(transcript, const ['voice']);
      _fallbackController.clear();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Note saved.')),
      );
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not save note: $error')),
      );
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _saveTyped() async {
    final transcript = _fallbackController.text.trim();
    if (transcript.isEmpty) return;
    setState(() => _busy = true);
    try {
      await widget.notes.createNote(transcript, const ['typed']);
      _fallbackController.clear();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Note saved.')),
      );
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not save note: $error')),
      );
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final recent = widget.notes.recentNotes;
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
      child: Column(
        children: [
          const Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'Hold to record',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.w700),
            ),
          ),
          const SizedBox(height: 8),
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              _speechAvailable
                  ? 'Release to transcribe with free browser speech recognition.'
                  : 'Speech recognition is unavailable here. Type a note instead.',
              style: const TextStyle(color: echoMuted),
            ),
          ),
          const Spacer(),
          PulsingWaveform(active: _recording),
          const SizedBox(height: 24),
          Listener(
            onPointerDown: (_) => _start(),
            onPointerUp: (_) => _stop(),
            onPointerCancel: (_) => _stop(),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              width: _recording ? 168 : 148,
              height: _recording ? 168 : 148,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: _recording ? echoAccent : echoSurface,
                boxShadow: [
                  BoxShadow(
                    color: echoAccent.withValues(
                      alpha: _recording ? 0.35 : 0.08,
                    ),
                    blurRadius: 28,
                  ),
                ],
              ),
              child: Icon(
                Icons.mic,
                size: 56,
                color: _recording ? const Color(0xFF041016) : echoAccent,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            _busy
                ? 'Saving…'
                : _recording
                ? 'Listening…'
                : 'Press and hold',
            style: const TextStyle(color: echoMuted),
          ),
          const Spacer(),
          if (!_speechAvailable || !_recording) ...[
            TextField(
              controller: _fallbackController,
              minLines: 1,
              maxLines: 3,
              decoration: const InputDecoration(
                hintText: 'Or type a note',
              ),
            ),
            const SizedBox(height: 8),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: _busy ? null : _saveTyped,
                child: const Text('Save typed note'),
              ),
            ),
          ],
          const SizedBox(height: 12),
          const Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'Recent',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
          const SizedBox(height: 8),
          SizedBox(
            height: 92,
            child: recent.isEmpty
                ? const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'No notes yet.',
                      style: TextStyle(color: echoMuted),
                    ),
                  )
                : ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: recent.length,
                    separatorBuilder: (_, _) => const SizedBox(width: 12),
                    itemBuilder: (context, index) {
                      final note = recent[index];
                      return Container(
                        width: 220,
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: echoSurface,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              note.title,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const Spacer(),
                            Text(
                              note.tags.join(' · '),
                              style: const TextStyle(
                                color: echoMuted,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
