import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../services/tts_service.dart';

/// Thin endpoint for free-tier text-to-speech.
class TtsEndpoint extends Endpoint {
  TtsEndpoint({TtsService? tts}) : _tts = tts ?? TtsService();

  final TtsService _tts;

  @override
  bool get requireLogin => true;

  Future<TtsResult> tts(Session session, String text, String? voiceId) {
    return _tts.synthesize(session, text: text, voiceId: voiceId);
  }
}
