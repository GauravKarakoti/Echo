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

/// A transcribed voice note owned by an authenticated user.
abstract class VoiceNote
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  VoiceNote._({
    this.id,
    required this.userId,
    required this.title,
    required this.transcript,
    this.audioUrl,
    required this.tags,
    DateTime? createdAt,
    bool? isProcessed,
  }) : createdAt = createdAt ?? DateTime.now(),
       isProcessed = isProcessed ?? false;

  factory VoiceNote({
    _isc.UuidValue? id,
    required _isc.UuidValue userId,
    required String title,
    required String transcript,
    String? audioUrl,
    required List<String> tags,
    DateTime? createdAt,
    bool? isProcessed,
  }) = _VoiceNoteImpl;

  factory VoiceNote.fromJson(Map<String, dynamic> jsonSerialization) {
    return VoiceNote(
      id: jsonSerialization['id'] == null
          ? null
          : _isc.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      userId: _isc.UuidValueJsonExtension.fromJson(jsonSerialization['userId']),
      title: jsonSerialization['title'] as String,
      transcript: jsonSerialization['transcript'] as String,
      audioUrl: jsonSerialization['audioUrl'] as String?,
      tags: _i9fdxzwy.Protocol().deserialize<List<String>>(
        jsonSerialization['tags'],
      ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      isProcessed: jsonSerialization['isProcessed'] == null
          ? null
          : _isc.BoolJsonExtension.fromJson(jsonSerialization['isProcessed']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  _isc.UuidValue? id;

  /// Authenticated owner. Always taken from the session, never from the client.
  _isc.UuidValue userId;

  /// Short auto-generated summary of the transcript.
  String title;

  /// Full transcript text.
  String transcript;

  /// Optional URL of stored audio. Unused in the free-tier MVP.
  String? audioUrl;

  /// User- or system-assigned tags.
  List<String> tags;

  DateTime createdAt;

  bool isProcessed;

  /// Returns a shallow copy of this [VoiceNote]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  VoiceNote copyWith({
    _isc.UuidValue? id = const _isc.$UndefinedUuidValue(),
    _isc.UuidValue? userId,
    String? title,
    String? transcript,
    String? audioUrl,
    List<String>? tags,
    DateTime? createdAt,
    bool? isProcessed,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'VoiceNote',
      if (id != null) 'id': id?.toJson(),
      'userId': userId.toJson(),
      'title': title,
      'transcript': transcript,
      if (audioUrl != null) 'audioUrl': audioUrl,
      'tags': tags.toJson(),
      'createdAt': createdAt.toJson(),
      'isProcessed': isProcessed,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'VoiceNote',
      if (id != null) 'id': id?.toJson(),
      'userId': userId.toJson(),
      'title': title,
      'transcript': transcript,
      if (audioUrl != null) 'audioUrl': audioUrl,
      'tags': tags.toJson(),
      'createdAt': createdAt.toJson(),
      'isProcessed': isProcessed,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _VoiceNoteImpl extends VoiceNote {
  _VoiceNoteImpl({
    _isc.UuidValue? id,
    required _isc.UuidValue userId,
    required String title,
    required String transcript,
    String? audioUrl,
    required List<String> tags,
    DateTime? createdAt,
    bool? isProcessed,
  }) : super._(
         id: id,
         userId: userId,
         title: title,
         transcript: transcript,
         audioUrl: audioUrl,
         tags: tags,
         createdAt: createdAt,
         isProcessed: isProcessed,
       );

  /// Returns a shallow copy of this [VoiceNote]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  VoiceNote copyWith({
    _isc.UuidValue? id = const _isc.$UndefinedUuidValue(),
    _isc.UuidValue? userId,
    String? title,
    String? transcript,
    Object? audioUrl = _Undefined,
    List<String>? tags,
    DateTime? createdAt,
    bool? isProcessed,
  }) {
    return VoiceNote(
      id: id is _isc.UndefinedSentinel ? this.id : id,
      userId: userId ?? this.userId,
      title: title ?? this.title,
      transcript: transcript ?? this.transcript,
      audioUrl: audioUrl is String? ? audioUrl : this.audioUrl,
      tags: tags ?? this.tags.map((e0) => e0).toList(),
      createdAt: createdAt ?? this.createdAt,
      isProcessed: isProcessed ?? this.isProcessed,
    );
  }
}
