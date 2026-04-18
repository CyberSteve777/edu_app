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

abstract class EduGroup
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  EduGroup._({
    this.id,
    required this.name,
    this.starostaStudentId,
  });

  factory EduGroup({
    int? id,
    required String name,
    int? starostaStudentId,
  }) = _EduGroupImpl;

  factory EduGroup.fromJson(Map<String, dynamic> jsonSerialization) {
    return EduGroup(
      id: jsonSerialization['id'] as int?,
      name: jsonSerialization['name'] as String,
      starostaStudentId: jsonSerialization['starostaStudentId'] as int?,
    );
  }

  static final t = EduGroupTable();

  static const db = EduGroupRepository._();

  @override
  int? id;

  String name;

  int? starostaStudentId;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [EduGroup]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  EduGroup copyWith({
    int? id,
    String? name,
    int? starostaStudentId,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'EduGroup',
      if (id != null) 'id': id,
      'name': name,
      if (starostaStudentId != null) 'starostaStudentId': starostaStudentId,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'EduGroup',
      if (id != null) 'id': id,
      'name': name,
      if (starostaStudentId != null) 'starostaStudentId': starostaStudentId,
    };
  }

  static EduGroupInclude include() {
    return EduGroupInclude._();
  }

  static EduGroupIncludeList includeList({
    _i1.WhereExpressionBuilder<EduGroupTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<EduGroupTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<EduGroupTable>? orderByList,
    EduGroupInclude? include,
  }) {
    return EduGroupIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(EduGroup.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(EduGroup.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _EduGroupImpl extends EduGroup {
  _EduGroupImpl({
    int? id,
    required String name,
    int? starostaStudentId,
  }) : super._(
         id: id,
         name: name,
         starostaStudentId: starostaStudentId,
       );

  /// Returns a shallow copy of this [EduGroup]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  EduGroup copyWith({
    Object? id = _Undefined,
    String? name,
    Object? starostaStudentId = _Undefined,
  }) {
    return EduGroup(
      id: id is int? ? id : this.id,
      name: name ?? this.name,
      starostaStudentId: starostaStudentId is int?
          ? starostaStudentId
          : this.starostaStudentId,
    );
  }
}

class EduGroupUpdateTable extends _i1.UpdateTable<EduGroupTable> {
  EduGroupUpdateTable(super.table);

  _i1.ColumnValue<String, String> name(String value) => _i1.ColumnValue(
    table.name,
    value,
  );

  _i1.ColumnValue<int, int> starostaStudentId(int? value) => _i1.ColumnValue(
    table.starostaStudentId,
    value,
  );
}

class EduGroupTable extends _i1.Table<int?> {
  EduGroupTable({super.tableRelation}) : super(tableName: 'edu_groups') {
    updateTable = EduGroupUpdateTable(this);
    name = _i1.ColumnString(
      'name',
      this,
    );
    starostaStudentId = _i1.ColumnInt(
      'starostaStudentId',
      this,
    );
  }

  late final EduGroupUpdateTable updateTable;

  late final _i1.ColumnString name;

  late final _i1.ColumnInt starostaStudentId;

  @override
  List<_i1.Column> get columns => [
    id,
    name,
    starostaStudentId,
  ];
}

class EduGroupInclude extends _i1.IncludeObject {
  EduGroupInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => EduGroup.t;
}

class EduGroupIncludeList extends _i1.IncludeList {
  EduGroupIncludeList._({
    _i1.WhereExpressionBuilder<EduGroupTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(EduGroup.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => EduGroup.t;
}

class EduGroupRepository {
  const EduGroupRepository._();

  /// Returns a list of [EduGroup]s matching the given query parameters.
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
  Future<List<EduGroup>> find(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<EduGroupTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<EduGroupTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<EduGroupTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<EduGroup>(
      where: where?.call(EduGroup.t),
      orderBy: orderBy?.call(EduGroup.t),
      orderByList: orderByList?.call(EduGroup.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [EduGroup] matching the given query parameters.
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
  Future<EduGroup?> findFirstRow(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<EduGroupTable>? where,
    int? offset,
    _i1.OrderByBuilder<EduGroupTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<EduGroupTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<EduGroup>(
      where: where?.call(EduGroup.t),
      orderBy: orderBy?.call(EduGroup.t),
      orderByList: orderByList?.call(EduGroup.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [EduGroup] by its [id] or null if no such row exists.
  Future<EduGroup?> findById(
    _i1.DatabaseSession session,
    int id, {
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<EduGroup>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [EduGroup]s in the list and returns the inserted rows.
  ///
  /// The returned [EduGroup]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<EduGroup>> insert(
    _i1.DatabaseSession session,
    List<EduGroup> rows, {
    _i1.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<EduGroup>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [EduGroup] and returns the inserted row.
  ///
  /// The returned [EduGroup] will have its `id` field set.
  Future<EduGroup> insertRow(
    _i1.DatabaseSession session,
    EduGroup row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<EduGroup>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [EduGroup]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<EduGroup>> update(
    _i1.DatabaseSession session,
    List<EduGroup> rows, {
    _i1.ColumnSelections<EduGroupTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<EduGroup>(
      rows,
      columns: columns?.call(EduGroup.t),
      transaction: transaction,
    );
  }

  /// Updates a single [EduGroup]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<EduGroup> updateRow(
    _i1.DatabaseSession session,
    EduGroup row, {
    _i1.ColumnSelections<EduGroupTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<EduGroup>(
      row,
      columns: columns?.call(EduGroup.t),
      transaction: transaction,
    );
  }

  /// Updates a single [EduGroup] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<EduGroup?> updateById(
    _i1.DatabaseSession session,
    int id, {
    required _i1.ColumnValueListBuilder<EduGroupUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<EduGroup>(
      id,
      columnValues: columnValues(EduGroup.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [EduGroup]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<EduGroup>> updateWhere(
    _i1.DatabaseSession session, {
    required _i1.ColumnValueListBuilder<EduGroupUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<EduGroupTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<EduGroupTable>? orderBy,
    _i1.OrderByListBuilder<EduGroupTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<EduGroup>(
      columnValues: columnValues(EduGroup.t.updateTable),
      where: where(EduGroup.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(EduGroup.t),
      orderByList: orderByList?.call(EduGroup.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [EduGroup]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<EduGroup>> delete(
    _i1.DatabaseSession session,
    List<EduGroup> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<EduGroup>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [EduGroup].
  Future<EduGroup> deleteRow(
    _i1.DatabaseSession session,
    EduGroup row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<EduGroup>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<EduGroup>> deleteWhere(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<EduGroupTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<EduGroup>(
      where: where(EduGroup.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<EduGroupTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<EduGroup>(
      where: where?.call(EduGroup.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [EduGroup] rows matching the [where] expression.
  Future<void> lockRows(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<EduGroupTable> where,
    required _i1.LockMode lockMode,
    required _i1.Transaction transaction,
    _i1.LockBehavior lockBehavior = _i1.LockBehavior.wait,
  }) async {
    return session.db.lockRows<EduGroup>(
      where: where(EduGroup.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
