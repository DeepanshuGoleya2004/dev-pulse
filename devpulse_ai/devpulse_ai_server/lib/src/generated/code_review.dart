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
import 'package:serverpod/serverpod.dart' as _is;

abstract class CodeReview
    implements _is.TableRow<int?>, _is.ProtocolSerialization {
  CodeReview._({
    this.id,
    required this.title,
    required this.language,
    required this.originalCode,
    required this.summary,
    required this.bugsAndRisks,
    required this.timeComplexity,
    required this.refactoredCode,
    required this.createdAt,
  });

  factory CodeReview({
    int? id,
    required String title,
    required String language,
    required String originalCode,
    required String summary,
    required String bugsAndRisks,
    required String timeComplexity,
    required String refactoredCode,
    required DateTime createdAt,
  }) = _CodeReviewImpl;

  factory CodeReview.fromJson(Map<String, dynamic> jsonSerialization) {
    return CodeReview(
      id: jsonSerialization['id'] as int?,
      title: jsonSerialization['title'] as String,
      language: jsonSerialization['language'] as String,
      originalCode: jsonSerialization['originalCode'] as String,
      summary: jsonSerialization['summary'] as String,
      bugsAndRisks: jsonSerialization['bugsAndRisks'] as String,
      timeComplexity: jsonSerialization['timeComplexity'] as String,
      refactoredCode: jsonSerialization['refactoredCode'] as String,
      createdAt: _is.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  static final t = CodeReviewTable();

  static const db = CodeReviewRepository._();

  @override
  int? id;

  String title;

  String language;

  String originalCode;

  String summary;

  String bugsAndRisks;

  String timeComplexity;

  String refactoredCode;

  DateTime createdAt;

  @override
  _is.Table<int?> get table => t;

  /// Returns a shallow copy of this [CodeReview]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  CodeReview copyWith({
    int? id,
    String? title,
    String? language,
    String? originalCode,
    String? summary,
    String? bugsAndRisks,
    String? timeComplexity,
    String? refactoredCode,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CodeReview',
      if (id != null) 'id': id,
      'title': title,
      'language': language,
      'originalCode': originalCode,
      'summary': summary,
      'bugsAndRisks': bugsAndRisks,
      'timeComplexity': timeComplexity,
      'refactoredCode': refactoredCode,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CodeReview',
      if (id != null) 'id': id,
      'title': title,
      'language': language,
      'originalCode': originalCode,
      'summary': summary,
      'bugsAndRisks': bugsAndRisks,
      'timeComplexity': timeComplexity,
      'refactoredCode': refactoredCode,
      'createdAt': createdAt.toJson(),
    };
  }

  static CodeReviewInclude include() {
    return CodeReviewInclude._();
  }

  static CodeReviewIncludeList includeList({
    _is.WhereExpressionBuilder<CodeReviewTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CodeReviewTable>? orderBy,
    _is.OrderByListBuilder<CodeReviewTable>? orderByList,
    CodeReviewInclude? include,
  }) {
    return CodeReviewIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CodeReview.t),
      orderByList: orderByList?.call(CodeReview.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _is.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CodeReviewImpl extends CodeReview {
  _CodeReviewImpl({
    int? id,
    required String title,
    required String language,
    required String originalCode,
    required String summary,
    required String bugsAndRisks,
    required String timeComplexity,
    required String refactoredCode,
    required DateTime createdAt,
  }) : super._(
         id: id,
         title: title,
         language: language,
         originalCode: originalCode,
         summary: summary,
         bugsAndRisks: bugsAndRisks,
         timeComplexity: timeComplexity,
         refactoredCode: refactoredCode,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [CodeReview]
  /// with some or all fields replaced by the given arguments.
  @_is.useResult
  @override
  CodeReview copyWith({
    Object? id = _Undefined,
    String? title,
    String? language,
    String? originalCode,
    String? summary,
    String? bugsAndRisks,
    String? timeComplexity,
    String? refactoredCode,
    DateTime? createdAt,
  }) {
    return CodeReview(
      id: id is int? ? id : this.id,
      title: title ?? this.title,
      language: language ?? this.language,
      originalCode: originalCode ?? this.originalCode,
      summary: summary ?? this.summary,
      bugsAndRisks: bugsAndRisks ?? this.bugsAndRisks,
      timeComplexity: timeComplexity ?? this.timeComplexity,
      refactoredCode: refactoredCode ?? this.refactoredCode,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

class CodeReviewUpdateTable extends _is.UpdateTable<CodeReviewTable> {
  CodeReviewUpdateTable(super.table);

  _is.ColumnValue<String, String> title(String value) => _is.ColumnValue(
    table.title,
    value,
  );

  _is.ColumnValue<String, String> language(String value) => _is.ColumnValue(
    table.language,
    value,
  );

  _is.ColumnValue<String, String> originalCode(String value) => _is.ColumnValue(
    table.originalCode,
    value,
  );

  _is.ColumnValue<String, String> summary(String value) => _is.ColumnValue(
    table.summary,
    value,
  );

  _is.ColumnValue<String, String> bugsAndRisks(String value) => _is.ColumnValue(
    table.bugsAndRisks,
    value,
  );

  _is.ColumnValue<String, String> timeComplexity(String value) =>
      _is.ColumnValue(
        table.timeComplexity,
        value,
      );

  _is.ColumnValue<String, String> refactoredCode(String value) =>
      _is.ColumnValue(
        table.refactoredCode,
        value,
      );

  _is.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _is.ColumnValue(
        table.createdAt,
        value,
      );
}

class CodeReviewTable extends _is.Table<int?> {
  CodeReviewTable({super.tableRelation}) : super(tableName: 'code_reviews') {
    updateTable = CodeReviewUpdateTable(this);
    title = _is.ColumnString(
      'title',
      this,
    );
    language = _is.ColumnString(
      'language',
      this,
    );
    originalCode = _is.ColumnString(
      'originalCode',
      this,
    );
    summary = _is.ColumnString(
      'summary',
      this,
    );
    bugsAndRisks = _is.ColumnString(
      'bugsAndRisks',
      this,
    );
    timeComplexity = _is.ColumnString(
      'timeComplexity',
      this,
    );
    refactoredCode = _is.ColumnString(
      'refactoredCode',
      this,
    );
    createdAt = _is.ColumnDateTime(
      'createdAt',
      this,
    );
  }

  late final CodeReviewUpdateTable updateTable;

  late final _is.ColumnString title;

  late final _is.ColumnString language;

  late final _is.ColumnString originalCode;

  late final _is.ColumnString summary;

  late final _is.ColumnString bugsAndRisks;

  late final _is.ColumnString timeComplexity;

  late final _is.ColumnString refactoredCode;

  late final _is.ColumnDateTime createdAt;

  @override
  List<_is.Column> get columns => [
    id,
    title,
    language,
    originalCode,
    summary,
    bugsAndRisks,
    timeComplexity,
    refactoredCode,
    createdAt,
  ];
}

class CodeReviewInclude extends _is.IncludeObject {
  CodeReviewInclude._();

  @override
  Map<String, _is.Include?> get includes => {};

  @override
  _is.Table<int?> get table => CodeReview.t;
}

class CodeReviewIncludeList extends _is.IncludeList {
  CodeReviewIncludeList._({
    _is.WhereExpressionBuilder<CodeReviewTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(CodeReview.t);
  }

  @override
  Map<String, _is.Include?> get includes => include?.includes ?? {};

  @override
  _is.Table<int?> get table => CodeReview.t;
}

class CodeReviewRepository {
  const CodeReviewRepository._();

  /// Returns a list of [CodeReview]s matching the given query parameters.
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
  Future<List<CodeReview>> find(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CodeReviewTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CodeReviewTable>? orderBy,
    _is.OrderByListBuilder<CodeReviewTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<CodeReview>(
      where: where?.call(CodeReview.t),
      orderBy: orderBy?.call(CodeReview.t),
      orderByList: orderByList?.call(CodeReview.t),
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Emits [CodeReview]s matching the given query parameters every time the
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
  /// to that set. Pass [Table] instances such as `CodeReview.t`.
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
  _ida.Stream<List<CodeReview>> watch(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CodeReviewTable>? where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CodeReviewTable>? orderBy,
    _is.OrderByListBuilder<CodeReviewTable>? orderByList,
    Duration? throttle = const Duration(milliseconds: 30),
    Iterable<_is.Table>? alsoTriggerOnTables,
  }) {
    return session.db.watch<CodeReview>(
      where: where?.call(CodeReview.t),
      orderBy: orderBy?.call(CodeReview.t),
      orderByList: orderByList?.call(CodeReview.t),
      limit: limit,
      offset: offset,
      throttle: throttle,
      alsoTriggerOnTables: alsoTriggerOnTables,
    );
  }

  /// Returns the first matching [CodeReview] matching the given query parameters.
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
  Future<CodeReview?> findFirstRow(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CodeReviewTable>? where,
    int? offset,
    _is.OrderByBuilder<CodeReviewTable>? orderBy,
    _is.OrderByListBuilder<CodeReviewTable>? orderByList,
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<CodeReview>(
      where: where?.call(CodeReview.t),
      orderBy: orderBy?.call(CodeReview.t),
      orderByList: orderByList?.call(CodeReview.t),
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [CodeReview] by its [id] or null if no such row exists.
  Future<CodeReview?> findById(
    _is.DatabaseSession session,
    int id, {
    _is.Transaction? transaction,
    _is.LockMode? lockMode,
    _is.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<CodeReview>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [CodeReview]s in the list and returns the inserted rows.
  ///
  /// The returned [CodeReview]s will have their `id` fields set.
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
  Future<List<CodeReview>> insert(
    _is.DatabaseSession session,
    List<CodeReview> rows, {
    _is.Transaction? transaction,
    bool ignoreConflicts = false,
    bool noReturn = false,
  }) async {
    return session.db.insert<CodeReview>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
      noReturn: noReturn,
    );
  }

  /// Inserts a single [CodeReview] and returns the inserted row.
  ///
  /// The returned [CodeReview] will have its `id` field set.
  Future<CodeReview> insertRow(
    _is.DatabaseSession session,
    CodeReview row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.insertRow<CodeReview>(
      row,
      transaction: transaction,
    );
  }

  /// Upserts all [CodeReview]s in the list and returns the resulting rows.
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
  /// The returned [CodeReview]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails,
  /// none of the rows will be affected.
  ///
  /// If [noReturn] is set to `true`, the resulting rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CodeReview>> upsert(
    _is.DatabaseSession session,
    List<CodeReview> rows, {
    required _is.ColumnSelections<CodeReviewTable> conflictColumns,
    _is.ColumnSelections<CodeReviewTable>? updateColumns,
    _is.WhereExpressionBuilder<CodeReviewTable>? updateWhere,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.upsert<CodeReview>(
      rows,
      conflictColumns: conflictColumns(CodeReview.t),
      updateColumns: updateColumns?.call(CodeReview.t),
      updateWhere: updateWhere?.call(CodeReview.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Upserts a single [CodeReview] and returns the resulting row.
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
  /// The returned [CodeReview] will have its `id` field set.
  Future<CodeReview?> upsertRow(
    _is.DatabaseSession session,
    CodeReview row, {
    required _is.ColumnSelections<CodeReviewTable> conflictColumns,
    _is.ColumnSelections<CodeReviewTable>? updateColumns,
    _is.WhereExpressionBuilder<CodeReviewTable>? updateWhere,
    _is.Transaction? transaction,
  }) async {
    return session.db.upsertRow<CodeReview>(
      row,
      conflictColumns: conflictColumns(CodeReview.t),
      updateColumns: updateColumns?.call(CodeReview.t),
      updateWhere: updateWhere?.call(CodeReview.t),
      transaction: transaction,
    );
  }

  /// Updates all [CodeReview]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CodeReview>> update(
    _is.DatabaseSession session,
    List<CodeReview> rows, {
    _is.ColumnSelections<CodeReviewTable>? columns,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.update<CodeReview>(
      rows,
      columns: columns?.call(CodeReview.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Updates a single [CodeReview]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<CodeReview> updateRow(
    _is.DatabaseSession session,
    CodeReview row, {
    _is.ColumnSelections<CodeReviewTable>? columns,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateRow<CodeReview>(
      row,
      columns: columns?.call(CodeReview.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CodeReview] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<CodeReview?> updateById(
    _is.DatabaseSession session,
    int id, {
    required _is.ColumnValueListBuilder<CodeReviewUpdateTable> columnValues,
    _is.Transaction? transaction,
  }) async {
    return session.db.updateById<CodeReview>(
      id,
      columnValues: columnValues(CodeReview.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [CodeReview]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  ///
  /// If [noReturn] is set to `true`, the updated rows are not read back from
  /// the database and an empty list is returned. This avoids the overhead of
  /// transferring and deserializing the rows when the result is not needed.
  Future<List<CodeReview>> updateWhere(
    _is.DatabaseSession session, {
    required _is.ColumnValueListBuilder<CodeReviewUpdateTable> columnValues,
    required _is.WhereExpressionBuilder<CodeReviewTable> where,
    int? limit,
    int? offset,
    _is.OrderByBuilder<CodeReviewTable>? orderBy,
    _is.OrderByListBuilder<CodeReviewTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.updateWhere<CodeReview>(
      columnValues: columnValues(CodeReview.t.updateTable),
      where: where(CodeReview.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CodeReview.t),
      orderByList: orderByList?.call(CodeReview.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes all [CodeReview]s in the list and returns the deleted rows.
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
  Future<List<CodeReview>> delete(
    _is.DatabaseSession session,
    List<CodeReview> rows, {
    _is.OrderByBuilder<CodeReviewTable>? orderBy,
    _is.OrderByListBuilder<CodeReviewTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.delete<CodeReview>(
      rows,
      orderBy: orderBy?.call(CodeReview.t),
      orderByList: orderByList?.call(CodeReview.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Deletes a single [CodeReview].
  Future<CodeReview> deleteRow(
    _is.DatabaseSession session,
    CodeReview row, {
    _is.Transaction? transaction,
  }) async {
    return session.db.deleteRow<CodeReview>(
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
  Future<List<CodeReview>> deleteWhere(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CodeReviewTable> where,
    _is.OrderByBuilder<CodeReviewTable>? orderBy,
    _is.OrderByListBuilder<CodeReviewTable>? orderByList,
    _is.Transaction? transaction,
    bool noReturn = false,
  }) async {
    return session.db.deleteWhere<CodeReview>(
      where: where(CodeReview.t),
      orderBy: orderBy?.call(CodeReview.t),
      orderByList: orderByList?.call(CodeReview.t),
      transaction: transaction,
      noReturn: noReturn,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _is.DatabaseSession session, {
    _is.WhereExpressionBuilder<CodeReviewTable>? where,
    int? limit,
    _is.Transaction? transaction,
  }) async {
    return session.db.count<CodeReview>(
      where: where?.call(CodeReview.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [CodeReview] rows matching the [where] expression.
  Future<void> lockRows(
    _is.DatabaseSession session, {
    required _is.WhereExpressionBuilder<CodeReviewTable> where,
    required _is.LockMode lockMode,
    required _is.Transaction transaction,
    _is.LockBehavior lockBehavior = _is.LockBehavior.wait,
  }) async {
    return session.db.lockRows<CodeReview>(
      where: where(CodeReview.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
