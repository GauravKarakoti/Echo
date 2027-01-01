/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _isc;

/// Result of a text-to-speech request.
abstract class TtsResult
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  TtsResult._({
    this.audioBase64,
    this.mimeType,
    required this.useBrowserFallback,
    this.fallbackReason,
    this.voiceId,
    required this.usedDemoVoice,
  });

  factory TtsResult({
    String? audioBase64,
    String? mimeType,
    required bool useBrowserFallback,
    String? fallbackReason,
    String? voiceId,
    required bool usedDemoVoice,
  }) = _TtsResultImpl;

  factory TtsResult.fromJson(Map<String, dynamic> jsonSerialization) {
    return TtsResult(
      audioBase64: jsonSerialization['audioBase64'] as String?,
      mimeType: jsonSerialization['mimeType'] as String?,
      useBrowserFallback: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['useBrowserFallback'],
      ),
      fallbackReason: jsonSerialization['fallbackReason'] as String?,
      voiceId: jsonSerialization['voiceId'] as String?,
      usedDemoVoice: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['usedDemoVoice'],
      ),
    );
  }

  /// Base64-encoded audio when the free Fish Audio model succeeds.
  String? audioBase64;

  String? mimeType;

  /// True when the client should use browser speech synthesis.
  bool useBrowserFallback;

  String? fallbackReason;

  String? voiceId;

  bool usedDemoVoice;

  /// Returns a shallow copy of this [TtsResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TtsResult copyWith({
    String? audioBase64,
    String? mimeType,
    bool? useBrowserFallback,
    String? fallbackReason,
    String? voiceId,
    bool? usedDemoVoice,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TtsResult',
      if (audioBase64 != null) 'audioBase64': audioBase64,
      if (mimeType != null) 'mimeType': mimeType,
      'useBrowserFallback': useBrowserFallback,
      if (fallbackReason != null) 'fallbackReason': fallbackReason,
      if (voiceId != null) 'voiceId': voiceId,
      'usedDemoVoice': usedDemoVoice,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TtsResult',
      if (audioBase64 != null) 'audioBase64': audioBase64,
      if (mimeType != null) 'mimeType': mimeType,
      'useBrowserFallback': useBrowserFallback,
      if (fallbackReason != null) 'fallbackReason': fallbackReason,
      if (voiceId != null) 'voiceId': voiceId,
      'usedDemoVoice': usedDemoVoice,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _TtsResultImpl extends TtsResult {
  _TtsResultImpl({
    String? audioBase64,
    String? mimeType,
    required bool useBrowserFallback,
    String? fallbackReason,
    String? voiceId,
    required bool usedDemoVoice,
  }) : super._(
         audioBase64: audioBase64,
         mimeType: mimeType,
         useBrowserFallback: useBrowserFallback,
         fallbackReason: fallbackReason,
         voiceId: voiceId,
         usedDemoVoice: usedDemoVoice,
       );

  /// Returns a shallow copy of this [TtsResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  TtsResult copyWith({
    Object? audioBase64 = _Undefined,
    Object? mimeType = _Undefined,
    bool? useBrowserFallback,
    Object? fallbackReason = _Undefined,
    Object? voiceId = _Undefined,
    bool? usedDemoVoice,
  }) {
    return TtsResult(
      audioBase64: audioBase64 is String? ? audioBase64 : this.audioBase64,
      mimeType: mimeType is String? ? mimeType : this.mimeType,
      useBrowserFallback: useBrowserFallback ?? this.useBrowserFallback,
      fallbackReason: fallbackReason is String?
          ? fallbackReason
          : this.fallbackReason,
      voiceId: voiceId is String? ? voiceId : this.voiceId,
      usedDemoVoice: usedDemoVoice ?? this.usedDemoVoice,
    );
  }
}
