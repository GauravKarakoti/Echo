/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: dead_code, unnecessary_type_check

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:client/src/protocol/voice_note.dart' as _i87cf9r8;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _iacc;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _iaic;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import 'echo_exception.dart' as _ikopjiks;
import 'transcription_result.dart' as _iybeff21;
import 'tts_result.dart' as _ipp7f6s4;
import 'voice_clone_result.dart' as _i6xygwco;
import 'voice_note.dart' as _ivip7a64;
import 'voice_note_event.dart' as _ijqa4i9l;
import 'voice_note_event_type.dart' as _i0a53v2h;
import 'voice_profile.dart' as _i85h2bor;
import 'workflow_result.dart' as _i7ujbwqb;
export 'echo_exception.dart';
export 'transcription_result.dart';
export 'tts_result.dart';
export 'voice_clone_result.dart';
export 'voice_note.dart';
export 'voice_note_event.dart';
export 'voice_note_event_type.dart';
export 'voice_profile.dart';
export 'workflow_result.dart';
export 'client.dart';

class Protocol extends _isc.SerializationManager
    implements _isc.ProtocolDeserializationProvider {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._().._registerHostProtocols();

  @override
  _isc.ProtocolDeserialization get deserializationMetadata =>
      _isc.ProtocolDeserialization.cached(
        this,
        types: const [
          _isc.getType<_ikopjiks.EchoException>,
          _isc.getType<_iybeff21.TranscriptionResult>,
          _isc.getType<_ipp7f6s4.TtsResult>,
          _isc.getType<_i6xygwco.VoiceCloneResult>,
          _isc.getType<_ivip7a64.VoiceNote>,
          _isc.getType<_ijqa4i9l.VoiceNoteEvent>,
          _isc.getType<_i0a53v2h.VoiceNoteEventType>,
          _isc.getType<_i85h2bor.VoiceProfile>,
          _isc.getType<_i7ujbwqb.WorkflowResult>,
          _isc.getType<_ikopjiks.EchoException?>,
          _isc.getType<_iybeff21.TranscriptionResult?>,
          _isc.getType<_ipp7f6s4.TtsResult?>,
          _isc.getType<_i6xygwco.VoiceCloneResult?>,
          _isc.getType<_ivip7a64.VoiceNote?>,
          _isc.getType<_ijqa4i9l.VoiceNoteEvent?>,
          _isc.getType<_i0a53v2h.VoiceNoteEventType?>,
          _isc.getType<_i85h2bor.VoiceProfile?>,
          _isc.getType<_i7ujbwqb.WorkflowResult?>,
          _isc.getType<List<String>>,
          _isc.getType<List<String>>,
          _isc.getType<List<_i87cf9r8.VoiceNote>>,
        ],
        modules: const [
          _iacc.Protocol.new,
          _iaic.Protocol.new,
        ],
        classNames: const [
          'EchoException',
          'TranscriptionResult',
          'TtsResult',
          'VoiceCloneResult',
          'VoiceNote',
          'VoiceNoteEvent',
          'VoiceNoteEventType',
          'VoiceProfile',
          'WorkflowResult',
        ],
      );

  static String? getClassNameFromObjectJson(dynamic data) =>
      _isc.ProtocolDeserialization.readClassName(data);

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    final rawDataClassName = _isc.ProtocolDeserialization.readClassName(data);
    final dataClassName = rawDataClassName;
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on _isc.DeserializationClassNameNotFoundException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _ikopjiks.EchoException) {
      return _ikopjiks.EchoException.fromJson(data) as T;
    }
    if (t == _iybeff21.TranscriptionResult) {
      return _iybeff21.TranscriptionResult.fromJson(data) as T;
    }
    if (t == _ipp7f6s4.TtsResult) {
      return _ipp7f6s4.TtsResult.fromJson(data) as T;
    }
    if (t == _i6xygwco.VoiceCloneResult) {
      return _i6xygwco.VoiceCloneResult.fromJson(data) as T;
    }
    if (t == _ivip7a64.VoiceNote) {
      return _ivip7a64.VoiceNote.fromJson(data) as T;
    }
    if (t == _ijqa4i9l.VoiceNoteEvent) {
      return _ijqa4i9l.VoiceNoteEvent.fromJson(data) as T;
    }
    if (t == _i0a53v2h.VoiceNoteEventType) {
      return _i0a53v2h.VoiceNoteEventType.fromJson(data) as T;
    }
    if (t == _i85h2bor.VoiceProfile) {
      return _i85h2bor.VoiceProfile.fromJson(data) as T;
    }
    if (t == _i7ujbwqb.WorkflowResult) {
      return _i7ujbwqb.WorkflowResult.fromJson(data) as T;
    }
    if (t == _isc.getType<_ikopjiks.EchoException?>()) {
      return (data != null ? _ikopjiks.EchoException.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_iybeff21.TranscriptionResult?>()) {
      return (data != null
              ? _iybeff21.TranscriptionResult.fromJson(data)
              : null)
          as T;
    }
    if (t == _isc.getType<_ipp7f6s4.TtsResult?>()) {
      return (data != null ? _ipp7f6s4.TtsResult.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i6xygwco.VoiceCloneResult?>()) {
      return (data != null ? _i6xygwco.VoiceCloneResult.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_ivip7a64.VoiceNote?>()) {
      return (data != null ? _ivip7a64.VoiceNote.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_ijqa4i9l.VoiceNoteEvent?>()) {
      return (data != null ? _ijqa4i9l.VoiceNoteEvent.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i0a53v2h.VoiceNoteEventType?>()) {
      return (data != null ? _i0a53v2h.VoiceNoteEventType.fromJson(data) : null)
          as T;
    }
    if (t == _isc.getType<_i85h2bor.VoiceProfile?>()) {
      return (data != null ? _i85h2bor.VoiceProfile.fromJson(data) : null) as T;
    }
    if (t == _isc.getType<_i7ujbwqb.WorkflowResult?>()) {
      return (data != null ? _i7ujbwqb.WorkflowResult.fromJson(data) : null)
          as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == List<_i87cf9r8.VoiceNote>) {
      return (data as List)
              .map((e) => deserialize<_i87cf9r8.VoiceNote>(e))
              .toList()
          as T;
    }
    final modules = deserializationMetadata.modulesForDeserialization(
      t,
      className: rawDataClassName,
    );
    for (final module in modules) {
      try {
        return module.deserialize<T>(data, t);
      } on _isc.DeserializationTypeNotFoundException catch (_) {}
    }

    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _ikopjiks.EchoException => 'EchoException',
      _iybeff21.TranscriptionResult => 'TranscriptionResult',
      _ipp7f6s4.TtsResult => 'TtsResult',
      _i6xygwco.VoiceCloneResult => 'VoiceCloneResult',
      _ivip7a64.VoiceNote => 'VoiceNote',
      _ijqa4i9l.VoiceNoteEvent => 'VoiceNoteEvent',
      _i0a53v2h.VoiceNoteEventType => 'VoiceNoteEventType',
      _i85h2bor.VoiceProfile => 'VoiceProfile',
      _i7ujbwqb.WorkflowResult => 'WorkflowResult',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('server.', '');
    }

    switch (data) {
      case _ikopjiks.EchoException():
        return 'EchoException';
      case _iybeff21.TranscriptionResult():
        return 'TranscriptionResult';
      case _ipp7f6s4.TtsResult():
        return 'TtsResult';
      case _i6xygwco.VoiceCloneResult():
        return 'VoiceCloneResult';
      case _ivip7a64.VoiceNote():
        return 'VoiceNote';
      case _ijqa4i9l.VoiceNoteEvent():
        return 'VoiceNoteEvent';
      case _i0a53v2h.VoiceNoteEventType():
        return 'VoiceNoteEventType';
      case _i85h2bor.VoiceProfile():
        return 'VoiceProfile';
      case _i7ujbwqb.WorkflowResult():
        return 'WorkflowResult';
    }
    className = _iacc.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_core.$className';
    }
    className = _iaic.Protocol().getClassNameForObject(data);
    if (className != null) {
      return className.contains('.')
          ? className
          : 'serverpod_auth_idp.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'EchoException') {
      return deserialize<_ikopjiks.EchoException>(data['data']);
    }
    if (dataClassName == 'TranscriptionResult') {
      return deserialize<_iybeff21.TranscriptionResult>(data['data']);
    }
    if (dataClassName == 'TtsResult') {
      return deserialize<_ipp7f6s4.TtsResult>(data['data']);
    }
    if (dataClassName == 'VoiceCloneResult') {
      return deserialize<_i6xygwco.VoiceCloneResult>(data['data']);
    }
    if (dataClassName == 'VoiceNote') {
      return deserialize<_ivip7a64.VoiceNote>(data['data']);
    }
    if (dataClassName == 'VoiceNoteEvent') {
      return deserialize<_ijqa4i9l.VoiceNoteEvent>(data['data']);
    }
    if (dataClassName == 'VoiceNoteEventType') {
      return deserialize<_i0a53v2h.VoiceNoteEventType>(data['data']);
    }
    if (dataClassName == 'VoiceProfile') {
      return deserialize<_i85h2bor.VoiceProfile>(data['data']);
    }
    if (dataClassName == 'WorkflowResult') {
      return deserialize<_i7ujbwqb.WorkflowResult>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      return _iacc.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(20),
      });
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      return _iaic.Protocol().deserializeByClassName({
        ...data,
        'className': dataClassName.substring(19),
      });
    }
    return super.deserializeByClassName(data);
  }

  void _registerHostProtocols() {
    _iacc.Protocol().registerHostProtocol('server', this);
    _iaic.Protocol().registerHostProtocol('server', this);
  }

  @override
  String getModuleName() => 'server';

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _iacc.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _iaic.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
