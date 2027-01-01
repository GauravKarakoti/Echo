// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../state/notes_controller.dart';
import 'inbox_screen.dart';
import 'record_screen.dart';
import 'settings_screen.dart';

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  final _notes = NotesController();
  int _index = 0;
  bool _useCustomVoice = false;

  @override
  void initState() {
    super.initState();
    _notes.start();
  }

  @override
  void dispose() {
    _notes.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      RecordScreen(notes: _notes),
      InboxScreen(notes: _notes, useCustomVoice: _useCustomVoice),
      SettingsScreen(
        notes: _notes,
        useCustomVoice: _useCustomVoice,
        onUseCustomVoiceChanged: (value) {
          setState(() => _useCustomVoice = value);
        },
      ),
    ];

    return Scaffold(
      body: SafeArea(child: pages[_index]),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (value) => setState(() => _index = value),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.mic_none), label: 'Record'),
          NavigationDestination(
            icon: Icon(Icons.inbox_outlined),
            label: 'Inbox',
          ),
          NavigationDestination(
            icon: Icon(Icons.settings_outlined),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}
