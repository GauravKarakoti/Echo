import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'auth_guard.dart';

/// Loads and updates the authenticated user's [VoiceProfile].
class VoiceProfileService {
  VoiceProfileService({AuthGuard? authGuard})
    : _authGuard = authGuard ?? const AuthGuard();

  final AuthGuard _authGuard;

  /// Clearly identified demo id. This is not a cloned voice.
  static const demoVoiceId = 'demo-echo-voice';

  /// Public Fish Audio library voice used when no custom voice is supplied.
  static const defaultFishVoiceId = '933563129e564b19a115bedd57b7406a';

  Future<VoiceProfile?> getProfile(Session session) async {
    final userId = _authGuard.requireUserId(session);
    return VoiceProfile.db.findFirstRow(
      session,
      where: (t) => t.userId.equals(userId),
    );
  }

  Future<VoiceProfile> upsertProfile(
    Session session,
    String? fishVoiceId,
  ) async {
    final userId = _authGuard.requireUserId(session);
    final cleaned = fishVoiceId?.trim();
    final storedId = (cleaned == null || cleaned.isEmpty) ? null : cleaned;

    final existing = await VoiceProfile.db.findFirstRow(
      session,
      where: (t) => t.userId.equals(userId),
    );
    if (existing == null) {
      return VoiceProfile.db.insertRow(
        session,
        VoiceProfile(
          userId: userId,
          fishAudioVoiceId: storedId,
          createdAt: DateTime.now().toUtc(),
        ),
      );
    }

    existing.fishAudioVoiceId = storedId;
    return VoiceProfile.db.updateRow(session, existing);
  }

  bool isDemoVoice(String? voiceId) => voiceId == demoVoiceId;

  bool hasCustomVoice(String? voiceId) => voiceId != null && voiceId.isNotEmpty;
}
