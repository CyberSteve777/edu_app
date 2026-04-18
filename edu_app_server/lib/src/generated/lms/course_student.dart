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

abstract class CourseStudent
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  CourseStudent._({
    this.id,
    required this.studentId,
    required this.courseId,
  });

  factory CourseStudent({
    int? id,
    required int studentId,
    required int courseId,
  }) = _CourseStudentImpl;

  factory CourseStudent.fromJson(Map<String, dynamic> jsonSerialization) {
    return CourseStudent(
      id: jsonSerialization['id'] as int?,
      studentId: jsonSerialization['studentId'] as int,
      courseId: jsonSerialization['courseId'] as int,
    );
  }

  static final t = CourseStudentTable();

  static const db = CourseStudentRepository._();

  @override
  int? id;

  int studentId;

  int courseId;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [CourseStudent]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  CourseStudent copyWith({
    int? id,
    int? studentId,
    int? courseId,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CourseStudent',
      if (id != null) 'id': id,
      'studentId': studentId,
      'courseId': courseId,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CourseStudent',
      if (id != null) 'id': id,
      'studentId': studentId,
      'courseId': courseId,
    };
  }

  static CourseStudentInclude include() {
    return CourseStudentInclude._();
  }

  static CourseStudentIncludeList includeList({
    _i1.WhereExpressionBuilder<CourseStudentTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<CourseStudentTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<CourseStudentTable>? orderByList,
    CourseStudentInclude? include,
  }) {
    return CourseStudentIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CourseStudent.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(CourseStudent.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CourseStudentImpl extends CourseStudent {
  _CourseStudentImpl({
    int? id,
    required int studentId,
    required int courseId,
  }) : super._(
         id: id,
         studentId: studentId,
         courseId: courseId,
       );

  /// Returns a shallow copy of this [CourseStudent]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  CourseStudent copyWith({
    Object? id = _Undefined,
    int? studentId,
    int? courseId,
  }) {
    return CourseStudent(
      id: id is int? ? id : this.id,
      studentId: studentId ?? this.studentId,
      courseId: courseId ?? this.courseId,
    );
  }
}

class CourseStudentUpdateTable extends _i1.UpdateTable<CourseStudentTable> {
  CourseStudentUpdateTable(super.table);

  _i1.ColumnValue<int, int> studentId(int value) => _i1.ColumnValue(
    table.studentId,
    value,
  );

  _i1.ColumnValue<int, int> courseId(int value) => _i1.ColumnValue(
    table.courseId,
    value,
  );
}

class CourseStudentTable extends _i1.Table<int?> {
  CourseStudentTable({super.tableRelation})
    : super(tableName: 'course_student') {
    updateTable = CourseStudentUpdateTable(this);
    studentId = _i1.ColumnInt(
      'studentId',
      this,
    );
    courseId = _i1.ColumnInt(
      'courseId',
      this,
    );
  }

  late final CourseStudentUpdateTable updateTable;

  late final _i1.ColumnInt studentId;

  late final _i1.ColumnInt courseId;

  @override
  List<_i1.Column> get columns => [
    id,
    studentId,
    courseId,
  ];
}

class CourseStudentInclude extends _i1.IncludeObject {
  CourseStudentInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => CourseStudent.t;
}

class CourseStudentIncludeList extends _i1.IncludeList {
  CourseStudentIncludeList._({
    _i1.WhereExpressionBuilder<CourseStudentTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(CourseStudent.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => CourseStudent.t;
}

class CourseStudentRepository {
  const CourseStudentRepository._();

  /// Returns a list of [CourseStudent]s matching the given query parameters.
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
  Future<List<CourseStudent>> find(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<CourseStudentTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<CourseStudentTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<CourseStudentTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<CourseStudent>(
      where: where?.call(CourseStudent.t),
      orderBy: orderBy?.call(CourseStudent.t),
      orderByList: orderByList?.call(CourseStudent.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [CourseStudent] matching the given query parameters.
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
  Future<CourseStudent?> findFirstRow(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<CourseStudentTable>? where,
    int? offset,
    _i1.OrderByBuilder<CourseStudentTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<CourseStudentTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<CourseStudent>(
      where: where?.call(CourseStudent.t),
      orderBy: orderBy?.call(CourseStudent.t),
      orderByList: orderByList?.call(CourseStudent.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [CourseStudent] by its [id] or null if no such row exists.
  Future<CourseStudent?> findById(
    _i1.DatabaseSession session,
    int id, {
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<CourseStudent>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [CourseStudent]s in the list and returns the inserted rows.
  ///
  /// The returned [CourseStudent]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<CourseStudent>> insert(
    _i1.DatabaseSession session,
    List<CourseStudent> rows, {
    _i1.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<CourseStudent>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [CourseStudent] and returns the inserted row.
  ///
  /// The returned [CourseStudent] will have its `id` field set.
  Future<CourseStudent> insertRow(
    _i1.DatabaseSession session,
    CourseStudent row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<CourseStudent>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [CourseStudent]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<CourseStudent>> update(
    _i1.DatabaseSession session,
    List<CourseStudent> rows, {
    _i1.ColumnSelections<CourseStudentTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<CourseStudent>(
      rows,
      columns: columns?.call(CourseStudent.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CourseStudent]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<CourseStudent> updateRow(
    _i1.DatabaseSession session,
    CourseStudent row, {
    _i1.ColumnSelections<CourseStudentTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<CourseStudent>(
      row,
      columns: columns?.call(CourseStudent.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CourseStudent] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<CourseStudent?> updateById(
    _i1.DatabaseSession session,
    int id, {
    required _i1.ColumnValueListBuilder<CourseStudentUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<CourseStudent>(
      id,
      columnValues: columnValues(CourseStudent.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [CourseStudent]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<CourseStudent>> updateWhere(
    _i1.DatabaseSession session, {
    required _i1.ColumnValueListBuilder<CourseStudentUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<CourseStudentTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<CourseStudentTable>? orderBy,
    _i1.OrderByListBuilder<CourseStudentTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<CourseStudent>(
      columnValues: columnValues(CourseStudent.t.updateTable),
      where: where(CourseStudent.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CourseStudent.t),
      orderByList: orderByList?.call(CourseStudent.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [CourseStudent]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<CourseStudent>> delete(
    _i1.DatabaseSession session,
    List<CourseStudent> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<CourseStudent>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [CourseStudent].
  Future<CourseStudent> deleteRow(
    _i1.DatabaseSession session,
    CourseStudent row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<CourseStudent>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<CourseStudent>> deleteWhere(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<CourseStudentTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<CourseStudent>(
      where: where(CourseStudent.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<CourseStudentTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<CourseStudent>(
      where: where?.call(CourseStudent.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [CourseStudent] rows matching the [where] expression.
  Future<void> lockRows(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<CourseStudentTable> where,
    required _i1.LockMode lockMode,
    required _i1.Transaction transaction,
    _i1.LockBehavior lockBehavior = _i1.LockBehavior.wait,
  }) async {
    return session.db.lockRows<CourseStudent>(
      where: where(CourseStudent.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
