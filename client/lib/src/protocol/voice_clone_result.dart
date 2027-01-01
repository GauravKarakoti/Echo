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
import 'package:client/src/protocol/protocol.dart' as _i9fdxzwy;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'voice_profile.dart' as _i85h2bor;

/// Result of a voice-clone request.
abstract class VoiceCloneResult
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  VoiceCloneResult._({
    required this.profile,
    required this.isDemo,
    required this.message,
  });

  factory VoiceCloneResult({
    required _i85h2bor.VoiceProfile profile,
    required bool isDemo,
    required String message,
  }) = _VoiceCloneResultImpl;

  factory VoiceCloneResult.fromJson(Map<String, dynamic> jsonSerialization) {
    return VoiceCloneResult(
      profile: _i9fdxzwy.Protocol().deserialize<_i85h2bor.VoiceProfile>(
        jsonSerialization['profile'],
      ),
      isDemo: _isc.BoolJsonExtension.fromJson(jsonSerialization['isDemo']),
      message: jsonSerialization['message'] as String,
    );
  }

  _i85h2bor.VoiceProfile profile;

  /// True when the assigned id is a demo stub, not a real clone.
  bool isDemo;

  String message;

  /// Returns a shallow copy of this [VoiceCloneResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  VoiceCloneResult copyWith({
    _i85h2bor.VoiceProfile? profile,
    bool? isDemo,
    String? message,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'VoiceCloneResult',
      'profile': profile.toJson(),
      'isDemo': isDemo,
      'message': message,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'VoiceCloneResult',
      'profile': profile.toJsonForProtocol(),
      'isDemo': isDemo,
      'message': message,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _VoiceCloneResultImpl extends VoiceCloneResult {
  _VoiceCloneResultImpl({
    required _i85h2bor.VoiceProfile profile,
    required bool isDemo,
    required String message,
  }) : super._(
         profile: profile,
         isDemo: isDemo,
         message: message,
       );

  /// Returns a shallow copy of this [VoiceCloneResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  VoiceCloneResult copyWith({
    _i85h2bor.VoiceProfile? profile,
    bool? isDemo,
    String? message,
  }) {
    return VoiceCloneResult(
      profile: profile ?? this.profile.copyWith(),
      isDemo: isDemo ?? this.isDemo,
      message: message ?? this.message,
    );
  }
}
