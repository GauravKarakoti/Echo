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
import 'package:serverpod/serverpod.dart' as _is;

/// Result of a transcription request.
abstract class TranscriptionResult
    implements _is.SerializableModel, _is.ProtocolSerialization {
  TranscriptionResult._({
    this.transcript,
    required this.useBrowserFallback,
    required this.message,
  });

  factory TranscriptionResult({
    String? transcript,
    required bool useBrowserFallback,
    required String message,
  }) = _TranscriptionResultImpl;

  factory TranscriptionResult.fromJson(Map<String, dynamic> jsonSerialization) {
    return TranscriptionResult(
      transcript: jsonSerialization['transcript'] as String?,
      useBrowserFallback: _is.BoolJsonExtension.fromJson(
        jsonSerialization['useBrowserFallback'],
      ),
      message: jsonSerialization['message'] as String,
    );
  }

  String? transcript;

  /// True when the client should transcribe with browser speech recognition.
  bool useBrowserFallback;

  String message;

  /// Returns a shallow copy of this [TranscriptionResult]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  TranscriptionResult copyWith({
    String? transcript,
    bool? useBrowserFallback,
    String? message,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TranscriptionResult',
      if (transcript != null) 'transcript': transcript,
      'useBrowserFallback': useBrowserFallback,
      'message': message,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TranscriptionResult',
      if (transcript != null) 'transcript': transcript,
      'useBrowserFallback': useBrowserFallback,
      'message': message,
    };
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _TranscriptionResultImpl extends TranscriptionResult {
  _TranscriptionResultImpl({
    String? transcript,
    required bool useBrowserFallback,
    required String message,
  }) : super._(
         transcript: transcript,
         useBrowserFallback: useBrowserFallback,
         message: message,
       );

  /// Returns a shallow copy of this [TranscriptionResult]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  TranscriptionResult copyWith({
    Object? transcript = _Undefined,
    bool? useBrowserFallback,
    String? message,
  }) {
    return TranscriptionResult(
      transcript: transcript is String? ? transcript : this.transcript,
      useBrowserFallback: useBrowserFallback ?? this.useBrowserFallback,
      message: message ?? this.message,
    );
  }
}
