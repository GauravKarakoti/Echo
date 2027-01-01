import 'dart:typed_data';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'auth_guard.dart';
import 'voice_profile_service.dart';

/// Voice cloning for the hackathon MVP.
///
/// A free Fish Audio cloning route was not verified, so this service stores a
/// clearly labeled demo voice id. It never calls a paid cloning API.
///
/// Optional future integration: a local open-source cloner such as OpenVoice
/// or Coqui XTTS, documented in the README and not required to deploy Echo.
class VoiceCloneService {
  VoiceCloneService({
    AuthGuard? authGuard,
    VoiceProfileService? profiles,
  }) : _authGuard = authGuard ?? const AuthGuard(),
       _profiles = profiles ?? VoiceProfileService();

  final AuthGuard _authGuard;
  final VoiceProfileService _profiles;

  static const maxAudioBytes = 5 * 1024 * 1024;

  Future<VoiceCloneResult> cloneVoice(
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
        message: 'Audio is too large. Keep clone samples under 5 MB.',
      );
    }

    // Future: if a verified free cloning backend is configured, call it here
    // and store the returned Fish Audio voice id. Until then, assign a demo id.
    final profile = await _profiles.upsertProfile(
      session,
      VoiceProfileService.demoVoiceId,
    );
    return VoiceCloneResult(
      profile: profile,
      isDemo: true,
      message:
          'Demo voice assigned. This is not a real cloned voice. Playback still uses the free default Fish Audio voice or the browser fallback.',
    );
  }
}
