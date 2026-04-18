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
import 'package:serverpod/serverpod.dart' as _i1;

abstract class LearningMaterial
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  LearningMaterial._({
    this.id,
    required this.courseId,
    required this.title,
    required this.body,
    required this.sortIndex,
  });

  factory LearningMaterial({
    int? id,
    required int courseId,
    required String title,
    required String body,
    required int sortIndex,
  }) = _LearningMaterialImpl;

  factory LearningMaterial.fromJson(Map<String, dynamic> jsonSerialization) {
    return LearningMaterial(
      id: jsonSerialization['id'] as int?,
      courseId: jsonSerialization['courseId'] as int,
      title: jsonSerialization['title'] as String,
      body: jsonSerialization['body'] as String,
      sortIndex: jsonSerialization['sortIndex'] as int,
    );
  }

  static final t = LearningMaterialTable();

  static const db = LearningMaterialRepository._();

  @override
  int? id;

  int courseId;

  String title;

  String body;

  int sortIndex;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [LearningMaterial]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  LearningMaterial copyWith({
    int? id,
    int? courseId,
    String? title,
    String? body,
    int? sortIndex,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'LearningMaterial',
      if (id != null) 'id': id,
      'courseId': courseId,
      'title': title,
      'body': body,
      'sortIndex': sortIndex,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'LearningMaterial',
      if (id != null) 'id': id,
      'courseId': courseId,
      'title': title,
      'body': body,
      'sortIndex': sortIndex,
    };
  }

  static LearningMaterialInclude include() {
    return LearningMaterialInclude._();
  }

  static LearningMaterialIncludeList includeList({
    _i1.WhereExpressionBuilder<LearningMaterialTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<LearningMaterialTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<LearningMaterialTable>? orderByList,
    LearningMaterialInclude? include,
  }) {
    return LearningMaterialIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(LearningMaterial.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(LearningMaterial.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _LearningMaterialImpl extends LearningMaterial {
  _LearningMaterialImpl({
    int? id,
    required int courseId,
    required String title,
    required String body,
    required int sortIndex,
  }) : super._(
         id: id,
         courseId: courseId,
         title: title,
         body: body,
         sortIndex: sortIndex,
       );

  /// Returns a shallow copy of this [LearningMaterial]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  LearningMaterial copyWith({
    Object? id = _Undefined,
    int? courseId,
    String? title,
    String? body,
    int? sortIndex,
  }) {
    return LearningMaterial(
      id: id is int? ? id : this.id,
      courseId: courseId ?? this.courseId,
      title: title ?? this.title,
      body: body ?? this.body,
      sortIndex: sortIndex ?? this.sortIndex,
    );
  }
}

class LearningMaterialUpdateTable
    extends _i1.UpdateTable<LearningMaterialTable> {
  LearningMaterialUpdateTable(super.table);

  _i1.ColumnValue<int, int> courseId(int value) => _i1.ColumnValue(
    table.courseId,
    value,
  );

  _i1.ColumnValue<String, String> title(String value) => _i1.ColumnValue(
    table.title,
    value,
  );

  _i1.ColumnValue<String, String> body(String value) => _i1.ColumnValue(
    table.body,
    value,
  );

  _i1.ColumnValue<int, int> sortIndex(int value) => _i1.ColumnValue(
    table.sortIndex,
    value,
  );
}

class LearningMaterialTable extends _i1.Table<int?> {
  LearningMaterialTable({super.tableRelation})
    : super(tableName: 'learning_material') {
    updateTable = LearningMaterialUpdateTable(this);
    courseId = _i1.ColumnInt(
      'courseId',
      this,
    );
    title = _i1.ColumnString(
      'title',
      this,
    );
    body = _i1.ColumnString(
      'body',
      this,
    );
    sortIndex = _i1.ColumnInt(
      'sortIndex',
      this,
    );
  }

  late final LearningMaterialUpdateTable updateTable;

  late final _i1.ColumnInt courseId;

  late final _i1.ColumnString title;

  late final _i1.ColumnString body;

  late final _i1.ColumnInt sortIndex;

  @override
  List<_i1.Column> get columns => [
    id,
    courseId,
    title,
    body,
    sortIndex,
  ];
}

class LearningMaterialInclude extends _i1.IncludeObject {
  LearningMaterialInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => LearningMaterial.t;
}

class LearningMaterialIncludeList extends _i1.IncludeList {
  LearningMaterialIncludeList._({
    _i1.WhereExpressionBuilder<LearningMaterialTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(LearningMaterial.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => LearningMaterial.t;
}

class LearningMaterialRepository {
  const LearningMaterialRepository._();

  /// Returns a list of [LearningMaterial]s matching the given query parameters.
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
  Future<List<LearningMaterial>> find(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<LearningMaterialTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<LearningMaterialTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<LearningMaterialTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<LearningMaterial>(
      where: where?.call(LearningMaterial.t),
      orderBy: orderBy?.call(LearningMaterial.t),
      orderByList: orderByList?.call(LearningMaterial.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [LearningMaterial] matching the given query parameters.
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
  Future<LearningMaterial?> findFirstRow(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<LearningMaterialTable>? where,
    int? offset,
    _i1.OrderByBuilder<LearningMaterialTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<LearningMaterialTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<LearningMaterial>(
      where: where?.call(LearningMaterial.t),
      orderBy: orderBy?.call(LearningMaterial.t),
      orderByList: orderByList?.call(LearningMaterial.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [LearningMaterial] by its [id] or null if no such row exists.
  Future<LearningMaterial?> findById(
    _i1.DatabaseSession session,
    int id, {
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<LearningMaterial>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [LearningMaterial]s in the list and returns the inserted rows.
  ///
  /// The returned [LearningMaterial]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<LearningMaterial>> insert(
    _i1.DatabaseSession session,
    List<LearningMaterial> rows, {
    _i1.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<LearningMaterial>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [LearningMaterial] and returns the inserted row.
  ///
  /// The returned [LearningMaterial] will have its `id` field set.
  Future<LearningMaterial> insertRow(
    _i1.DatabaseSession session,
    LearningMaterial row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<LearningMaterial>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [LearningMaterial]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<LearningMaterial>> update(
    _i1.DatabaseSession session,
    List<LearningMaterial> rows, {
    _i1.ColumnSelections<LearningMaterialTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<LearningMaterial>(
      rows,
      columns: columns?.call(LearningMaterial.t),
      transaction: transaction,
    );
  }

  /// Updates a single [LearningMaterial]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<LearningMaterial> updateRow(
    _i1.DatabaseSession session,
    LearningMaterial row, {
    _i1.ColumnSelections<LearningMaterialTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<LearningMaterial>(
      row,
      columns: columns?.call(LearningMaterial.t),
      transaction: transaction,
    );
  }

  /// Updates a single [LearningMaterial] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<LearningMaterial?> updateById(
    _i1.DatabaseSession session,
    int id, {
    required _i1.ColumnValueListBuilder<LearningMaterialUpdateTable>
    columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<LearningMaterial>(
      id,
      columnValues: columnValues(LearningMaterial.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [LearningMaterial]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<LearningMaterial>> updateWhere(
    _i1.DatabaseSession session, {
    required _i1.ColumnValueListBuilder<LearningMaterialUpdateTable>
    columnValues,
    required _i1.WhereExpressionBuilder<LearningMaterialTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<LearningMaterialTable>? orderBy,
    _i1.OrderByListBuilder<LearningMaterialTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<LearningMaterial>(
      columnValues: columnValues(LearningMaterial.t.updateTable),
      where: where(LearningMaterial.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(LearningMaterial.t),
      orderByList: orderByList?.call(LearningMaterial.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [LearningMaterial]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<LearningMaterial>> delete(
    _i1.DatabaseSession session,
    List<LearningMaterial> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<LearningMaterial>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [LearningMaterial].
  Future<LearningMaterial> deleteRow(
    _i1.DatabaseSession session,
    LearningMaterial row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<LearningMaterial>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<LearningMaterial>> deleteWhere(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<LearningMaterialTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<LearningMaterial>(
      where: where(LearningMaterial.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<LearningMaterialTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<LearningMaterial>(
      where: where?.call(LearningMaterial.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [LearningMaterial] rows matching the [where] expression.
  Future<void> lockRows(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<LearningMaterialTable> where,
    required _i1.LockMode lockMode,
    required _i1.Transaction transaction,
    _i1.LockBehavior lockBehavior = _i1.LockBehavior.wait,
  }) async {
    return session.db.lockRows<LearningMaterial>(
      where: where(LearningMaterial.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
