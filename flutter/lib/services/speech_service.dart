import 'dart:async';

import 'package:speech_to_text/speech_to_text.dart';

class SpeechCapture {
  SpeechCapture({
    required this.transcript,
    required this.usedBrowserRecognition,
    this.message,
  });

  final String transcript;
  final bool usedBrowserRecognition;
  final String? message;
}

/// Free speech recognition using the browser / device engine.
class SpeechService {
  final SpeechToText _speech = SpeechToText();
  bool _ready = false;
  String _latest = '';

  bool get isAvailable => _ready;

  Future<bool> initialize() async {
    _ready = await _speech.initialize();
    return _ready;
  }

  Future<void> start() async {
    _latest = '';
    if (!_ready) {
      await initialize();
    }
    if (!_ready) return;

    await _speech.listen(
      onResult: (result) {
        _latest = result.recognizedWords.trim();
      },
      listenOptions: SpeechListenOptions(
        partialResults: true,
        cancelOnError: true,
        listenMode: ListenMode.confirmation,
      ),
    );
  }

  Future<SpeechCapture> stop() async {
    if (_speech.isListening) {
      await _speech.stop();
    }
    await Future<void>.delayed(const Duration(milliseconds: 250));
    final transcript = _latest.trim();
    if (transcript.isEmpty) {
      return SpeechCapture(
        transcript: '',
        usedBrowserRecognition: _ready,
        message: _ready
            ? 'No speech was recognized. Try again or type the note.'
            : 'This browser does not support speech recognition. Type the note instead.',
      );
    }
    return SpeechCapture(
      transcript: transcript,
      usedBrowserRecognition: true,
    );
  }
}
