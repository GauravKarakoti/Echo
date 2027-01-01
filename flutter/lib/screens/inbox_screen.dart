import 'package:client/echo_client.dart';
// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../client.dart';
import '../services/playback_service.dart';
import '../state/notes_controller.dart';
import '../theme.dart';

class InboxScreen extends StatefulWidget {
  const InboxScreen({
    super.key,
    required this.notes,
    required this.useCustomVoice,
  });

  final NotesController notes;
  final bool useCustomVoice;

  @override
  State<InboxScreen> createState() => _InboxScreenState();
}

class _InboxScreenState extends State<InboxScreen> {
  final _playback = PlaybackService();

  @override
  void initState() {
    super.initState();
    widget.notes.addListener(_onNotes);
  }

  void _onNotes() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    widget.notes.removeListener(_onNotes);
    super.dispose();
  }

  Future<void> _openNote(VoiceNote note) async {
    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: echoSurface,
      showDragHandle: true,
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                note.title,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                DateFormat.yMMMd().add_jm().format(note.createdAt.toLocal()),
                style: const TextStyle(color: echoMuted),
              ),
              const SizedBox(height: 16),
              Text(note.transcript),
              const SizedBox(height: 20),
              FilledButton.icon(
                onPressed: () async {
                  try {
                    final profile = await client.voiceProfile.getProfile();
                    final message = await _playback.playNote(
                      note: note,
                      useCustomVoice: widget.useCustomVoice,
                      profile: profile,
                    );
                    if (!context.mounted) return;
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(message)),
                    );
                  } catch (error) {
                    if (!context.mounted) return;
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Playback failed: $error')),
                    );
                  }
                },
                icon: const Icon(Icons.play_arrow),
                label: const Text('Play voice'),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    if (widget.notes.loading && widget.notes.notes.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }
    if (widget.notes.error != null && widget.notes.notes.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(widget.notes.error!, textAlign: TextAlign.center),
            const SizedBox(height: 12),
            FilledButton(
              onPressed: widget.notes.refresh,
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }
    if (widget.notes.notes.isEmpty) {
      return const Center(
        child: Text('Your inbox is empty.', style: TextStyle(color: echoMuted)),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      itemCount: widget.notes.notes.length,
      separatorBuilder: (_, _) => const SizedBox(height: 10),
      itemBuilder: (context, index) {
        final note = widget.notes.notes[index];
        return Dismissible(
          key: ValueKey(note.id?.uuid ?? '$index'),
          direction: DismissDirection.endToStart,
          background: Container(
            alignment: Alignment.centerRight,
            padding: const EdgeInsets.only(right: 20),
            decoration: BoxDecoration(
              color: const Color(0xFF3A1515),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(Icons.delete_outline),
          ),
          onDismissed: (_) async {
            final id = note.id;
            if (id == null) return;
            try {
              await widget.notes.deleteNote(id);
            } catch (error) {
              if (!context.mounted) return;
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Delete failed: $error')),
              );
              await widget.notes.refresh();
            }
          },
          child: ListTile(
            onTap: () => _openNote(note),
            tileColor: echoSurface,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            title: Text(note.title),
            subtitle: Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    DateFormat.MMMd().add_jm().format(note.createdAt.toLocal()),
                    style: const TextStyle(color: echoMuted),
                  ),
                  if (note.tags.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 6,
                      children: note.tags
                          .map(
                            (tag) => Chip(
                              label: Text(tag),
                              visualDensity: VisualDensity.compact,
                              backgroundColor: echoBackground,
                            ),
                          )
                          .toList(),
                    ),
                  ],
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
