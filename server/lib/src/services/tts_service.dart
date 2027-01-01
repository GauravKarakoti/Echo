import 'dart:convert';
import 'dart:typed_data';

import 'package:http/http.dart' as http;
import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'auth_guard.dart';
import 'voice_profile_service.dart';

/// Text-to-speech using Fish Audio's free `s3-pro-free` model only.
///
/// The free model has no guaranteed latency or uptime. Failures return a
/// browser speech-synthesis fallback instead of switching to a paid model.
class TtsService {
  TtsService({
    AuthGuard? authGuard,
    VoiceProfileService? profiles,
    http.Client? httpClient,
  }) : _authGuard = authGuard ?? const AuthGuard(),
       _profiles = profiles ?? VoiceProfileService(),
       _httpClient = httpClient ?? http.Client();

  final AuthGuard _authGuard;
  final VoiceProfileService _profiles;
  final http.Client _httpClient;

  static const fishModel = 's3-pro-free';
  static const fishEndpoint = 'https://api.fish.audio/v1/tts';
  static const maxTextBytes = 65536;

  Future<TtsResult> synthesize(
    Session session, {
    required String text,
    String? voiceId,
  }) async {
    _authGuard.requireUserId(session);
    final cleaned = text.trim();
    if (cleaned.isEmpty) {
      throw EchoException(message: 'Text cannot be empty.');
    }
    if (utf8.encode(cleaned).length > maxTextBytes) {
      throw EchoException(
        message: 'Text is too long for the free Fish Audio model.',
      );
    }

    final resolvedVoice = await _resolveVoiceId(session, voiceId);
    final usedDemo = _profiles.isDemoVoice(resolvedVoice.requestedCustomId);
    final token = session.passwords['fishAudioApiToken']?.trim();
    if (token == null || token.isEmpty) {
      return _fallback(
        'Fish Audio API token is not configured. Using browser speech synthesis.',
        voiceId: resolvedVoice.playbackId,
        usedDemoVoice: usedDemo,
      );
    }

    try {
      final response = await _httpClient
          .post(
            Uri.parse(fishEndpoint),
            headers: {
              'Authorization': 'Bearer $token',
              'Content-Type': 'application/json',
              'model': fishModel,
            },
            body: jsonEncode({
              'text': cleaned,
              'reference_id': resolvedVoice.playbackId,
              'format': 'mp3',
            }),
          )
          .timeout(const Duration(seconds: 25));

      if (response.statusCode == 429) {
        return _fallback(
          'Fish Audio rate limit reached. Using browser speech synthesis.',
          voiceId: resolvedVoice.playbackId,
          usedDemoVoice: usedDemo,
        );
      }
      if (response.statusCode < 200 || response.statusCode >= 300) {
        session.log(
          'Fish Audio TTS failed with HTTP ${response.statusCode}.',
          level: LogLevel.warning,
        );
        return _fallback(
          'Fish Audio request failed. Using browser speech synthesis.',
          voiceId: resolvedVoice.playbackId,
          usedDemoVoice: usedDemo,
        );
      }
      if (response.bodyBytes.isEmpty) {
        return _fallback(
          'Fish Audio returned empty audio. Using browser speech synthesis.',
          voiceId: resolvedVoice.playbackId,
          usedDemoVoice: usedDemo,
        );
      }

      return TtsResult(
        audioBase64: base64Encode(Uint8List.fromList(response.bodyBytes)),
        mimeType: 'audio/mpeg',
        useBrowserFallback: false,
        voiceId: resolvedVoice.playbackId,
        usedDemoVoice: usedDemo,
      );
    } catch (error, stackTrace) {
      session.log(
        'Fish Audio TTS error: $error',
        level: LogLevel.warning,
        exception: error,
        stackTrace: stackTrace,
      );
      return _fallback(
        'Fish Audio is unavailable. Using browser speech synthesis.',
        voiceId: resolvedVoice.playbackId,
        usedDemoVoice: usedDemo,
      );
    }
  }

  Future<({String playbackId, String? requestedCustomId})> _resolveVoiceId(
    Session session,
    String? voiceId,
  ) async {
    final explicit = voiceId?.trim();
    if (explicit != null && explicit.isNotEmpty) {
      if (_profiles.isDemoVoice(explicit)) {
        return (
          playbackId: VoiceProfileService.defaultFishVoiceId,
          requestedCustomId: explicit,
        );
      }
      return (playbackId: explicit, requestedCustomId: explicit);
    }

    final profile = await _profiles.getProfile(session);
    final stored = profile?.fishAudioVoiceId;
    if (stored != null && stored.isNotEmpty && !_profiles.isDemoVoice(stored)) {
      return (playbackId: stored, requestedCustomId: stored);
    }
    return (
      playbackId: VoiceProfileService.defaultFishVoiceId,
      requestedCustomId: stored,
    );
  }

  TtsResult _fallback(
    String reason, {
    required String voiceId,
    required bool usedDemoVoice,
  }) {
    return TtsResult(
      audioBase64: null,
      mimeType: null,
      useBrowserFallback: true,
      fallbackReason: reason,
      voiceId: voiceId,
      usedDemoVoice: usedDemoVoice,
    );
  }
}
