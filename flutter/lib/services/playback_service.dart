import 'dart:convert';

import 'package:audioplayers/audioplayers.dart';
import 'package:client/echo_client.dart';
import 'package:flutter_tts/flutter_tts.dart';

import '../client.dart';

class PlaybackService {
  final AudioPlayer _player = AudioPlayer();
  final FlutterTts _tts = FlutterTts();

  Future<String> playNote({
    required VoiceNote note,
    required bool useCustomVoice,
    VoiceProfile? profile,
  }) async {
    String? voiceId;
    if (useCustomVoice &&
        profile?.fishAudioVoiceId != null &&
        profile!.fishAudioVoiceId!.isNotEmpty &&
        profile.fishAudioVoiceId != 'demo-echo-voice') {
      voiceId = profile.fishAudioVoiceId;
    }

    final result = await client.tts.tts(note.transcript, voiceId);
    if (!result.useBrowserFallback &&
        result.audioBase64 != null &&
        result.audioBase64!.isNotEmpty) {
      final bytes = base64Decode(result.audioBase64!);
      await _player.stop();
      await _player.play(
        BytesSource(bytes, mimeType: result.mimeType ?? 'audio/mpeg'),
      );
      return result.usedDemoVoice
          ? 'Playing the free default voice. The saved profile is a demo, not a clone.'
          : 'Playing voice audio.';
    }

    await _tts.stop();
    await _tts.speak(note.transcript);
    return result.fallbackReason ?? 'Playing with browser speech synthesis.';
  }

  Future<void> stop() async {
    await _player.stop();
    await _tts.stop();
  }
}
