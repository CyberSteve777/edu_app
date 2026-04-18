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

abstract class Teacher
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  Teacher._({
    this.id,
    required this.userIdentifier,
    this.statusText,
  });

  factory Teacher({
    int? id,
    required String userIdentifier,
    String? statusText,
  }) = _TeacherImpl;

  factory Teacher.fromJson(Map<String, dynamic> jsonSerialization) {
    return Teacher(
      id: jsonSerialization['id'] as int?,
      userIdentifier: jsonSerialization['userIdentifier'] as String,
      statusText: jsonSerialization['statusText'] as String?,
    );
  }

  static final t = TeacherTable();

  static const db = TeacherRepository._();

  @override
  int? id;

  String userIdentifier;

  String? statusText;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [Teacher]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Teacher copyWith({
    int? id,
    String? userIdentifier,
    String? statusText,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Teacher',
      if (id != null) 'id': id,
      'userIdentifier': userIdentifier,
      if (statusText != null) 'statusText': statusText,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Teacher',
      if (id != null) 'id': id,
      'userIdentifier': userIdentifier,
      if (statusText != null) 'statusText': statusText,
    };
  }

  static TeacherInclude include() {
    return TeacherInclude._();
  }

  static TeacherIncludeList includeList({
    _i1.WhereExpressionBuilder<TeacherTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<TeacherTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<TeacherTable>? orderByList,
    TeacherInclude? include,
  }) {
    return TeacherIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Teacher.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(Teacher.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _TeacherImpl extends Teacher {
  _TeacherImpl({
    int? id,
    required String userIdentifier,
    String? statusText,
  }) : super._(
         id: id,
         userIdentifier: userIdentifier,
         statusText: statusText,
       );

  /// Returns a shallow copy of this [Teacher]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Teacher copyWith({
    Object? id = _Undefined,
    String? userIdentifier,
    Object? statusText = _Undefined,
  }) {
    return Teacher(
      id: id is int? ? id : this.id,
      userIdentifier: userIdentifier ?? this.userIdentifier,
      statusText: statusText is String? ? statusText : this.statusText,
    );
  }
}

class TeacherUpdateTable extends _i1.UpdateTable<TeacherTable> {
  TeacherUpdateTable(super.table);

  _i1.ColumnValue<String, String> userIdentifier(String value) =>
      _i1.ColumnValue(
        table.userIdentifier,
        value,
      );

  _i1.ColumnValue<String, String> statusText(String? value) => _i1.ColumnValue(
    table.statusText,
    value,
  );
}

class TeacherTable extends _i1.Table<int?> {
  TeacherTable({super.tableRelation}) : super(tableName: 'teachers') {
    updateTable = TeacherUpdateTable(this);
    userIdentifier = _i1.ColumnString(
      'userIdentifier',
      this,
    );
    statusText = _i1.ColumnString(
      'statusText',
      this,
    );
  }

  late final TeacherUpdateTable updateTable;

  late final _i1.ColumnString userIdentifier;

  late final _i1.ColumnString statusText;

  @override
  List<_i1.Column> get columns => [
    id,
    userIdentifier,
    statusText,
  ];
}

class TeacherInclude extends _i1.IncludeObject {
  TeacherInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => Teacher.t;
}

class TeacherIncludeList extends _i1.IncludeList {
  TeacherIncludeList._({
    _i1.WhereExpressionBuilder<TeacherTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Teacher.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => Teacher.t;
}

class TeacherRepository {
  const TeacherRepository._();

  /// Returns a list of [Teacher]s matching the given query parameters.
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
  Future<List<Teacher>> find(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<TeacherTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<TeacherTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<TeacherTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Teacher>(
      where: where?.call(Teacher.t),
      orderBy: orderBy?.call(Teacher.t),
      orderByList: orderByList?.call(Teacher.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [Teacher] matching the given query parameters.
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
  Future<Teacher?> findFirstRow(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<TeacherTable>? where,
    int? offset,
    _i1.OrderByBuilder<TeacherTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<TeacherTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Teacher>(
      where: where?.call(Teacher.t),
      orderBy: orderBy?.call(Teacher.t),
      orderByList: orderByList?.call(Teacher.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Teacher] by its [id] or null if no such row exists.
  Future<Teacher?> findById(
    _i1.DatabaseSession session,
    int id, {
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Teacher>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Teacher]s in the list and returns the inserted rows.
  ///
  /// The returned [Teacher]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<Teacher>> insert(
    _i1.DatabaseSession session,
    List<Teacher> rows, {
    _i1.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<Teacher>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [Teacher] and returns the inserted row.
  ///
  /// The returned [Teacher] will have its `id` field set.
  Future<Teacher> insertRow(
    _i1.DatabaseSession session,
    Teacher row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<Teacher>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [Teacher]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<Teacher>> update(
    _i1.DatabaseSession session,
    List<Teacher> rows, {
    _i1.ColumnSelections<TeacherTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<Teacher>(
      rows,
      columns: columns?.call(Teacher.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Teacher]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Teacher> updateRow(
    _i1.DatabaseSession session,
    Teacher row, {
    _i1.ColumnSelections<TeacherTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<Teacher>(
      row,
      columns: columns?.call(Teacher.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Teacher] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Teacher?> updateById(
    _i1.DatabaseSession session,
    int id, {
    required _i1.ColumnValueListBuilder<TeacherUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<Teacher>(
      id,
      columnValues: columnValues(Teacher.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Teacher]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<Teacher>> updateWhere(
    _i1.DatabaseSession session, {
    required _i1.ColumnValueListBuilder<TeacherUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<TeacherTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<TeacherTable>? orderBy,
    _i1.OrderByListBuilder<TeacherTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<Teacher>(
      columnValues: columnValues(Teacher.t.updateTable),
      where: where(Teacher.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Teacher.t),
      orderByList: orderByList?.call(Teacher.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [Teacher]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<Teacher>> delete(
    _i1.DatabaseSession session,
    List<Teacher> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<Teacher>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [Teacher].
  Future<Teacher> deleteRow(
    _i1.DatabaseSession session,
    Teacher row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Teacher>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<Teacher>> deleteWhere(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<TeacherTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<Teacher>(
      where: where(Teacher.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<TeacherTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<Teacher>(
      where: where?.call(Teacher.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Teacher] rows matching the [where] expression.
  Future<void> lockRows(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<TeacherTable> where,
    required _i1.LockMode lockMode,
    required _i1.Transaction transaction,
    _i1.LockBehavior lockBehavior = _i1.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Teacher>(
      where: where(Teacher.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
