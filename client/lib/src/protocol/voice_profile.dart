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

/// Per-user voice playback profile.
abstract class VoiceProfile
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  VoiceProfile._({
    this.id,
    required this.userId,
    this.fishAudioVoiceId,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory VoiceProfile({
    _isc.UuidValue? id,
    required _isc.UuidValue userId,
    String? fishAudioVoiceId,
    DateTime? createdAt,
  }) = _VoiceProfileImpl;

  factory VoiceProfile.fromJson(Map<String, dynamic> jsonSerialization) {
    return VoiceProfile(
      id: jsonSerialization['id'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      userId: _isc.UuidValueJsonExtension.fromJson(jsonSerialization['userId']),
      fishAudioVoiceId: jsonSerialization['fishAudioVoiceId'] as String?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  _isc.UuidValue? id;

  /// Authenticated owner. One profile per user.
  _isc.UuidValue userId;

  /// Fish Audio voice id, a demo stub id, or null when unset.
  String? fishAudioVoiceId;

  DateTime createdAt;

  /// Returns a shallow copy of this [VoiceProfile]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  VoiceProfile copyWith({
    _isc.UuidValue? id = const _isc.$UndefinedUuidValue(),
    _isc.UuidValue? userId,
    String? fishAudioVoiceId,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'VoiceProfile',
      if (id != null) 'id': id?.toJson(),
      'userId': userId.toJson(),
      if (fishAudioVoiceId != null) 'fishAudioVoiceId': fishAudioVoiceId,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'VoiceProfile',
      if (id != null) 'id': id?.toJson(),
      'userId': userId.toJson(),
      if (fishAudioVoiceId != null) 'fishAudioVoiceId': fishAudioVoiceId,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _VoiceProfileImpl extends VoiceProfile {
  _VoiceProfileImpl({
    _isc.UuidValue? id,
    required _isc.UuidValue userId,
    String? fishAudioVoiceId,
    DateTime? createdAt,
  }) : super._(
         id: id,
         userId: userId,
         fishAudioVoiceId: fishAudioVoiceId,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [VoiceProfile]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  VoiceProfile copyWith({
    _isc.UuidValue? id = const _isc.$UndefinedUuidValue(),
    _isc.UuidValue? userId,
    Object? fishAudioVoiceId = _Undefined,
    DateTime? createdAt,
  }) {
    return VoiceProfile(
      id: id is _isc.UndefinedSentinel ? this.id : id,
      userId: userId ?? this.userId,
      fishAudioVoiceId: fishAudioVoiceId is String?
          ? fishAudioVoiceId
          : this.fishAudioVoiceId,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
