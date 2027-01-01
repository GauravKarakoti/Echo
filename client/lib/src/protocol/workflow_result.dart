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

/// Result of triggering the n8n email workflow.
abstract class WorkflowResult
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  WorkflowResult._({
    required this.success,
    required this.message,
    this.statusCode,
  });

  factory WorkflowResult({
    required bool success,
    required String message,
    int? statusCode,
  }) = _WorkflowResultImpl;

  factory WorkflowResult.fromJson(Map<String, dynamic> jsonSerialization) {
    return WorkflowResult(
      success: _isc.BoolJsonExtension.fromJson(jsonSerialization['success']),
      message: jsonSerialization['message'] as String,
      statusCode: jsonSerialization['statusCode'] as int?,
    );
  }

  bool success;

  String message;

  int? statusCode;

  /// Returns a shallow copy of this [WorkflowResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  WorkflowResult copyWith({
    bool? success,
    String? message,
    int? statusCode,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'WorkflowResult',
      'success': success,
      'message': message,
      if (statusCode != null) 'statusCode': statusCode,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'WorkflowResult',
      'success': success,
      'message': message,
      if (statusCode != null) 'statusCode': statusCode,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _WorkflowResultImpl extends WorkflowResult {
  _WorkflowResultImpl({
    required bool success,
    required String message,
    int? statusCode,
  }) : super._(
         success: success,
         message: message,
         statusCode: statusCode,
       );

  /// Returns a shallow copy of this [WorkflowResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  WorkflowResult copyWith({
    bool? success,
    String? message,
    Object? statusCode = _Undefined,
  }) {
    return WorkflowResult(
      success: success ?? this.success,
      message: message ?? this.message,
      statusCode: statusCode is int? ? statusCode : this.statusCode,
    );
  }
}
