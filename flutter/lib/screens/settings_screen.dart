import 'dart:typed_data';

import 'package:client/echo_client.dart';
// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';

import '../client.dart';
import '../state/notes_controller.dart';
import '../theme.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({
    super.key,
    required this.notes,
    required this.useCustomVoice,
    required this.onUseCustomVoiceChanged,
  });

  final NotesController notes;
  final bool useCustomVoice;
  final ValueChanged<bool> onUseCustomVoiceChanged;

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  VoiceProfile? _profile;
  bool _loading = true;
  bool _busy = false;
  String? _error;

  bool get _hasCustomVoice =>
      _profile?.fishAudioVoiceId != null &&
      _profile!.fishAudioVoiceId!.isNotEmpty;

  bool get _isDemo => _profile?.fishAudioVoiceId == 'demo-echo-voice';

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final profile = await client.voiceProfile.getProfile();
      if (!mounted) return;
      setState(() {
        _profile = profile;
        _loading = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _error = '$error';
        _loading = false;
      });
    }
  }

  Future<void> _cloneDemo() async {
    setState(() => _busy = true);
    try {
      // Tiny non-empty sample so the endpoint can validate size without a paid API.
      final bytes = ByteData.sublistView(
        Uint8List.fromList(List.filled(256, 7)),
      );
      final result = await client.voiceClone.cloneVoice(bytes);
      if (!mounted) return;
      setState(() => _profile = result.profile);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(result.message)),
      );
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Clone demo failed: $error')),
      );
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _triggerWorkflow() async {
    if (widget.notes.notes.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Create a note first.')),
      );
      return;
    }

    final selected = await showModalBottomSheet<VoiceNote>(
      context: context,
      backgroundColor: echoSurface,
      showDragHandle: true,
      builder: (context) {
        return ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          children: [
            const Padding(
              padding: EdgeInsets.only(bottom: 12),
              child: Text(
                'Choose a note',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
              ),
            ),
            ...widget.notes.notes.map(
              (note) => ListTile(
                title: Text(note.title),
                onTap: () => Navigator.pop(context, note),
              ),
            ),
          ],
        );
      },
    );
    if (selected?.id == null) return;

    setState(() => _busy = true);
    try {
      final result = await client.automation.triggerEmailWorkflow(
        selected!.id!,
      );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(result.message)),
      );
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Email failed: $error')),
      );
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_error != null) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(_error!),
            const SizedBox(height: 12),
            FilledButton(onPressed: _load, child: const Text('Retry')),
          ],
        ),
      );
    }

    return ListView(
      padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
      children: [
        const Text(
          'Settings',
          style: TextStyle(fontSize: 28, fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 20),
        SwitchListTile(
          value: widget.useCustomVoice && _hasCustomVoice,
          onChanged: _hasCustomVoice ? widget.onUseCustomVoiceChanged : null,
          title: const Text('Use my cloned voice for playback'),
          subtitle: Text(
            !_hasCustomVoice
                ? 'Clone a voice first to enable this.'
                : _isDemo
                ? 'Current voice is a demo stub, not a real clone.'
                : 'Current voice is a custom Fish Audio id.',
          ),
          tileColor: echoSurface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        const SizedBox(height: 16),
        FilledButton(
          onPressed: _busy ? null : _cloneDemo,
          child: const Text('Run voice-cloning demo'),
        ),
        const SizedBox(height: 12),
        OutlinedButton(
          onPressed: _busy ? null : _triggerWorkflow,
          child: const Text('Email a note with Brevo'),
        ),
        const SizedBox(height: 24),
        const Text(
          'Fish Audio free model s3-pro-free has no guaranteed latency or uptime. If it fails, Echo uses browser speech synthesis. Note emails are sent by the server through Brevo.',
          style: TextStyle(color: echoMuted),
        ),
        const SizedBox(height: 24),
        TextButton(
          onPressed: () => client.auth.signOutDevice(),
          child: const Text('Sign out'),
        ),
      ],
    );
  }
}
