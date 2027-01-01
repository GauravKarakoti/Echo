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
import 'voice_note.dart' as _ivip7a64;
import 'voice_note_event_type.dart' as _i0a53v2h;

/// Real-time event published on a channel scoped to one user.
abstract class VoiceNoteEvent
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  VoiceNoteEvent._({
    required this.type,
    this.note,
    this.noteId,
  });

  factory VoiceNoteEvent({
    required _i0a53v2h.VoiceNoteEventType type,
    _ivip7a64.VoiceNote? note,
    _isc.UuidValue? noteId,
  }) = _VoiceNoteEventImpl;

  factory VoiceNoteEvent.fromJson(Map<String, dynamic> jsonSerialization) {
    return VoiceNoteEvent(
      type: _i0a53v2h.VoiceNoteEventType.fromJson(
        (jsonSerialization['type'] as String),
      ),
      note: jsonSerialization['note'] == null
          ? null
          : _i9fdxzwy.Protocol().deserialize<_ivip7a64.VoiceNote>(
              jsonSerialization['note'],
            ),
      noteId: jsonSerialization['noteId'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(jsonSerialization['noteId']),
    );
  }

  _i0a53v2h.VoiceNoteEventType type;

  _ivip7a64.VoiceNote? note;

  _isc.UuidValue? noteId;

  /// Returns a shallow copy of this [VoiceNoteEvent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  VoiceNoteEvent copyWith({
    _i0a53v2h.VoiceNoteEventType? type,
    _ivip7a64.VoiceNote? note = const _UndefinedVoiceNoteEvent$note(),
    _isc.UuidValue? noteId = const _isc.$UndefinedUuidValue(),
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'VoiceNoteEvent',
      'type': type.toJson(),
      if (note != null) 'note': note?.toJson(),
      if (noteId != null) 'noteId': noteId?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'VoiceNoteEvent',
      'type': type.toJson(),
      if (note != null) 'note': note?.toJsonForProtocol(),
      if (noteId != null) 'noteId': noteId?.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _UndefinedVoiceNoteEvent$note extends _isc.UndefinedSentinel
    implements _ivip7a64.VoiceNote {
  const _UndefinedVoiceNoteEvent$note();
}

class _VoiceNoteEventImpl extends VoiceNoteEvent {
  _VoiceNoteEventImpl({
    required _i0a53v2h.VoiceNoteEventType type,
    _ivip7a64.VoiceNote? note,
    _isc.UuidValue? noteId,
  }) : super._(
         type: type,
         note: note,
         noteId: noteId,
       );

  /// Returns a shallow copy of this [VoiceNoteEvent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  VoiceNoteEvent copyWith({
    _i0a53v2h.VoiceNoteEventType? type,
    _ivip7a64.VoiceNote? note = const _UndefinedVoiceNoteEvent$note(),
    _isc.UuidValue? noteId = const _isc.$UndefinedUuidValue(),
  }) {
    return VoiceNoteEvent(
      type: type ?? this.type,
      note: note is _isc.UndefinedSentinel ? this.note?.copyWith() : note,
      noteId: noteId is _isc.UndefinedSentinel ? this.noteId : noteId,
    );
  }
}
