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
import 'dart:async' as _ida;
import 'package:server/src/generated/protocol.dart' as _isg1sx3b;
import 'package:serverpod/serverpod.dart' as _is;

/// A transcribed voice note owned by an authenticated user.
abstract class VoiceNote
    implements _is.TableRow<_is.UuidValue?>, _is.ProtocolSerialization {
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
    _is.UuidValue? id,
    required _is.UuidValue userId,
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
          : _is.UuidValueJsonExtension.fromJson(jsonSerialization['id']),
      userId: _is.UuidValueJsonExtension.fromJson(jsonSerialization['userId']),
      title: jsonSerialization['title'] as String,
      transcript: jsonSerialization['transcript'] as String,
      audioUrl: jsonSerialization['audioUrl'] as String?,
      tags: _isg1sx3b.Protocol().deserialize<List<String>>(
        jsonSerialization['tags'],
      ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _is.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      isProcessed: jsonSerialization['isProcessed'] == null
          ? null
          : _is.BoolJsonExtension.fromJson(jsonSerialization['isProcessed']),
    );
  }

  static final t = VoiceNoteTable();

  static const db = VoiceNoteRepository._();

  @override
  _is.UuidValue? id;

  /// Authenticated owner. Always taken from the session, never from the client.
  _is.UuidValue userId;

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

  @override
  _is.Table<_is.UuidValue?> get table => t;

  /// Returns a shallow copy of this [VoiceNote]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  VoiceNote copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    _is.UuidValue? userId,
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

  static VoiceNoteInclude include() {
    return VoiceNoteInclude._();
  }

  static VoiceNoteIncludeList includeList({
    _is.WhereExpressionBuilder<VoiceNoteTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<VoiceNoteTable>? orderBy,
    _is.OrderByListBuilder<VoiceNoteTable>? orderByList,
    VoiceNoteInclude? include,
  }) {
    return VoiceNoteIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(VoiceNote.t),
      orderByList: orderByList?.call(VoiceNote.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _VoiceNoteImpl extends VoiceNote {
  _VoiceNoteImpl({
    _is.UuidValue? id,
    required _is.UuidValue userId,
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
  @_is.useResult
  @override
  VoiceNote copyWith({
    _is.UuidValue? id = const _is.$UndefinedUuidValue(),
    _is.UuidValue? userId,
    String? title,
    String? transcript,
    Object? audioUrl = _Undefined,
    List<String>? tags,
    DateTime? createdAt,
    bool? isProcessed,
  }) {
    return VoiceNote(
      id: id is _is.UndefinedSentinel ? this.id : id,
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

class VoiceNoteUpdateTable extends _is.UpdateTable<VoiceNoteTable> {
  VoiceNoteUpdateTable(super.table);

  _is.ColumnValue<_is.UuidValue, _is.UuidValue> userId(_is.UuidValue value) =>
      _is.ColumnValue(
        table.userId,
        value,
      );

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<String, String> transcript(String value) => _is.ColumnValue(
    table.transcript,
    value,
  );

  _is.ColumnValue<String, String> audioUrl(String? value) => _is.ColumnValue(
    table.audioUrl,
    value,
  );

  _is.ColumnValue<List<String>, List<String>> tags(List<String> value) =>
      _is.ColumnValue(
        table.tags,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );

  _is.ColumnValue<bool, bool> isProcessed(bool value) => _is.ColumnValue(
    table.isProcessed,
    value,
  );
}

class VoiceNoteTable extends _is.Table<_is.UuidValue?> {
  VoiceNoteTable({super.tableRelation}) : super(tableName: 'voice_note') {
    updateTable = VoiceNoteUpdateTable(this);
    userId = _is.ColumnUuid(
      'userId',
      this,
    );
    title = _is.ColumnString(
      'title',
      this,
    );
    transcript = _is.ColumnString(
      'transcript',
      this,
    );
    audioUrl = _is.ColumnString(
      'audioUrl',
      this,
    );
    tags = _is.ColumnSerializable<List<String>>(
      'tags',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
    isProcessed = _is.ColumnBool(
      'isProcessed',
      this,
      hasDefault: true,
    );
  }

  late final VoiceNoteUpdateTable updateTable;

  /// Authenticated owner. Always taken from the session, never from the client.
  late final _is.ColumnUuid userId;

  /// Short auto-generated summary of the transcript.
  late final _is.ColumnString title;

  /// Full transcript text.
  late final _is.ColumnString transcript;

  /// Optional URL of stored audio. Unused in the free-tier MVP.
  late final _is.ColumnString audioUrl;

  /// User- or system-assigned tags.
  late final _is.ColumnSerializable<List<String>> tags;

  late final _is.ColumnDateTime createdAt;

  late final _is.ColumnBool isProcessed;

  @override
  List<_is.Column> get columns => [
    id,
    userId,
    title,
    transcript,
    audioUrl,
    tags,
    createdAt,
    isProcessed,
  ];
}

class VoiceNoteInclude extends _is.IncludeObject {
  VoiceNoteInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<_is.UuidValue?> get table => VoiceNote.t;
}

class VoiceNoteIncludeList extends _is.IncludeList {
  VoiceNoteIncludeList._({
    _is.WhereExpressionBuilder<VoiceNoteTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(VoiceNote.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<_is.UuidValue?> get table => VoiceNote.t;
}

class VoiceNoteRepository {
  const VoiceNoteRepository._();

  /// Returns a list of [VoiceNote]s matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// ```dart
  /// var persons = await Persons.db.find(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// );
  /// ```
  Future<List<VoiceNote>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<VoiceNoteTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<VoiceNoteTable>? orderBy,
    _is.OrderByListBuilder<VoiceNoteTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<VoiceNote>(
      where: where?.call(VoiceNote.t),
      orderBy: orderBy?.call(VoiceNote.t),
      orderByList: orderByList?.call(VoiceNote.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [VoiceNote]s matching the given query parameters every time the
  /// source tables are modified.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order of the items use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// The maximum number of items can be set by [limit]. If no limit is set,
  /// all items matching the query will be returned.
  ///
  /// [offset] defines how many items to skip, after which [limit] (or all)
  /// items are read from the database.
  ///
  /// Use [throttle] to specify the minimum interval between queries. It can
  /// also be set to `null`, in which case the stream will only be throttled
  /// when its subscription is paused.
  ///
  /// Source tables are collected from the queried table, [where], [orderBy],
  /// [orderByList], and the [include] graph. [alsoTriggerOnTables] is added
  /// to that set. Pass [Table] instances such as `VoiceNote.t`.
  ///
  /// Raw [Expression] SQL is not inspected. Tables referenced only in raw
  /// SQL must be passed via [alsoTriggerOnTables].
  ///
  /// The stream always reads committed state and never joins an ambient
  /// [Transaction]. Emissions for a write fire after that write commits.
  ///
  /// Currently only supported on SQLite. Calling this method on PostgreSQL
  /// throws an [UnsupportedError].
  ///
  /// ```dart
  /// var subscription = Persons.db.watch(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.firstName,
  ///   limit: 100,
  /// ).listen((persons) {
  ///   // Handle the latest matching rows.
  /// });
  /// ```
  _ida.Stream<List<VoiceNote>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<VoiceNoteTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<VoiceNoteTable>? orderBy,
    _is.OrderByListBuilder<VoiceNoteTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<VoiceNote>(
      where: where?.call(VoiceNote.t),
      orderBy: orderBy?.call(VoiceNote.t),
      orderByList: orderByList?.call(VoiceNote.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [VoiceNote] matching the given query parameters.
  ///
  /// Use [where] to specify which items to include in the return value.
  /// If none is specified, all items will be returned.
  ///
  /// To specify the order use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// [offset] defines how many items to skip, after which the next one will be picked.
  ///
  /// ```dart
  /// var youngestPerson = await Persons.db.findFirstRow(
  ///   session,
  ///   where: (t) => t.lastName.equals('Jones'),
  ///   orderBy: (t) => t.age,
  /// );
  /// ```
  Future<VoiceNote?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<VoiceNoteTable>? where,
    int? offset,
    _is.OrderByBuilder<VoiceNoteTable>? orderBy,
    _is.OrderByListBuilder<VoiceNoteTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<VoiceNote>(
      where: where?.call(VoiceNote.t),
      orderBy: orderBy?.call(VoiceNote.t),
      orderByList: orderByList?.call(VoiceNote.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [VoiceNote] by its [id] or null if no such row exists.
  Future<VoiceNote?> findById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<VoiceNote>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [VoiceNote]s in the list and returns the inserted rows.
  ///
  /// The returned [VoiceNote]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  ///
  /// If [noReturn] is set to `true`, the inserted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<VoiceNote>> insert(
    _is.DatabaseSession session,
    List<VoiceNote> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<VoiceNote>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [VoiceNote] and returns the inserted row.
  ///
  /// The returned [VoiceNote] will have its `id` field set.
  Future<VoiceNote> insertRow(
    _is.DatabaseSession session,
    VoiceNote row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<VoiceNote>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [VoiceNote]s in the list and returns the resulting rows.
  ///
  /// If a row conflicts on the given [conflictColumns], the existing row is
  /// updated with the new values. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies to rows matching the
  /// given expression. Conflicting rows that don't match are skipped and not
  /// returned, so the resulting list may be shorter than [rows].
  ///
  /// The returned [VoiceNote]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<VoiceNote>> upsert(
    _is.DatabaseSession session,
    List<VoiceNote> rows, {
    required _is.ColumnSelections<VoiceNoteTable> conflictColumns,
    _is.ColumnSelections<VoiceNoteTable>? updateColumns,
    _is.WhereExpressionBuilder<VoiceNoteTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<VoiceNote>(
      rows,
      conflictColumns: conflictColumns(VoiceNote.t),
      updateColumns: updateColumns?.call(VoiceNote.t),
      updateWhere: updateWhere?.call(VoiceNote.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [VoiceNote] and returns the resulting row.
  ///
  /// If the row conflicts on the given [conflictColumns], the existing row is
  /// updated. Otherwise, a new row is inserted.
  ///
  /// If [updateColumns] is provided, only those columns will be updated on
  /// conflict. If null, all non-conflict, non-id columns are updated.
  ///
  /// If [updateWhere] is provided, the update only applies when the existing
  /// row matches the expression. Returns `null` if no row was affected — for
  /// example when [updateWhere] does not match the conflicting row.
  ///
  /// The returned [VoiceNote] will have its `id` field set.
  Future<VoiceNote?> upsertRow(
    _is.DatabaseSession session,
    VoiceNote row, {
    required _is.ColumnSelections<VoiceNoteTable> conflictColumns,
    _is.ColumnSelections<VoiceNoteTable>? updateColumns,
    _is.WhereExpressionBuilder<VoiceNoteTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<VoiceNote>(
      row,
      conflictColumns: conflictColumns(VoiceNote.t),
      updateColumns: updateColumns?.call(VoiceNote.t),
      updateWhere: updateWhere?.call(VoiceNote.t),
      transaction: transaction,
    );
  }

  /// Updates all [VoiceNote]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<VoiceNote>> update(
    _is.DatabaseSession session,
    List<VoiceNote> rows, {
    _is.ColumnSelections<VoiceNoteTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<VoiceNote>(
      rows,
      columns: columns?.call(VoiceNote.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [VoiceNote]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<VoiceNote> updateRow(
    _is.DatabaseSession session,
    VoiceNote row, {
    _is.ColumnSelections<VoiceNoteTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<VoiceNote>(
      row,
      columns: columns?.call(VoiceNote.t),
      transaction: transaction,
    );
  }

  /// Updates a single [VoiceNote] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<VoiceNote?> updateById(
    _is.DatabaseSession session,
    _is.UuidValue id, {
    required _is.ColumnValueListBuilder<VoiceNoteUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<VoiceNote>(
      id,
      columnValues: columnValues(VoiceNote.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [VoiceNote]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<VoiceNote>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<VoiceNoteUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<VoiceNoteTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<VoiceNoteTable>? orderBy,
    _is.OrderByListBuilder<VoiceNoteTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<VoiceNote>(
      columnValues: columnValues(VoiceNote.t.updateTable),
      where: where(VoiceNote.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(VoiceNote.t),
      orderByList: orderByList?.call(VoiceNote.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [VoiceNote]s in the list and returns the deleted rows.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<VoiceNote>> delete(
    _is.DatabaseSession session,
    List<VoiceNote> rows, {
    _is.OrderByBuilder<VoiceNoteTable>? orderBy,
    _is.OrderByListBuilder<VoiceNoteTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<VoiceNote>(
      rows,
      orderBy: orderBy?.call(VoiceNote.t),
      orderByList: orderByList?.call(VoiceNote.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [VoiceNote].
  Future<VoiceNote> deleteRow(
    _is.DatabaseSession session,
    VoiceNote row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<VoiceNote>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  ///
  /// To specify the order of the returned rows use [orderBy] or [orderByList]
  /// when sorting by multiple columns.
  ///
  /// If [noReturn] is set to `true`, the deleted rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<VoiceNote>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<VoiceNoteTable> where,
    _is.OrderByBuilder<VoiceNoteTable>? orderBy,
    _is.OrderByListBuilder<VoiceNoteTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<VoiceNote>(
      where: where(VoiceNote.t),
      orderBy: orderBy?.call(VoiceNote.t),
      orderByList: orderByList?.call(VoiceNote.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<VoiceNoteTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<VoiceNote>(
      where: where?.call(VoiceNote.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [VoiceNote] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<VoiceNoteTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<VoiceNote>(
      where: where(VoiceNote.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
