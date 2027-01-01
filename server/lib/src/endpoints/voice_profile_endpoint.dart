import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/voice_profile_service.dart';

/// Thin endpoint for the authenticated user's voice profile.
class VoiceProfileEndpoint extends Endpoint {
  VoiceProfileEndpoint({VoiceProfileService? profiles})
    : _profiles = profiles ?? VoiceProfileService();

  final VoiceProfileService _profiles;

  @override
  bool get requireLogin => true;

  Future<VoiceProfile?> getProfile(Session session) {
    return _profiles.getProfile(session);
  }

  Future<VoiceProfile> upsertProfile(Session session, String? fishVoiceId) {
    return _profiles.upsertProfile(session, fishVoiceId);
  }
}
