import 'dart:typed_data';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/voice_clone_service.dart';

/// Thin endpoint for the voice-cloning demo.
class VoiceCloneEndpoint extends Endpoint {
  VoiceCloneEndpoint({VoiceCloneService? clones})
    : _clones = clones ?? VoiceCloneService();

  final VoiceCloneService _clones;

  @override
  bool get requireLogin => true;

  Future<VoiceCloneResult> cloneVoice(Session session, ByteData audioBytes) {
    return _clones.cloneVoice(session, audioBytes);
  }
}
