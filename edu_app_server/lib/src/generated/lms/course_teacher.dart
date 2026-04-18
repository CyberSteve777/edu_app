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

abstract class CourseTeacher
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  CourseTeacher._({
    this.id,
    required this.teacherId,
    required this.courseId,
  });

  factory CourseTeacher({
    int? id,
    required int teacherId,
    required int courseId,
  }) = _CourseTeacherImpl;

  factory CourseTeacher.fromJson(Map<String, dynamic> jsonSerialization) {
    return CourseTeacher(
      id: jsonSerialization['id'] as int?,
      teacherId: jsonSerialization['teacherId'] as int,
      courseId: jsonSerialization['courseId'] as int,
    );
  }

  static final t = CourseTeacherTable();

  static const db = CourseTeacherRepository._();

  @override
  int? id;

  int teacherId;

  int courseId;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [CourseTeacher]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  CourseTeacher copyWith({
    int? id,
    int? teacherId,
    int? courseId,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CourseTeacher',
      if (id != null) 'id': id,
      'teacherId': teacherId,
      'courseId': courseId,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CourseTeacher',
      if (id != null) 'id': id,
      'teacherId': teacherId,
      'courseId': courseId,
    };
  }

  static CourseTeacherInclude include() {
    return CourseTeacherInclude._();
  }

  static CourseTeacherIncludeList includeList({
    _i1.WhereExpressionBuilder<CourseTeacherTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<CourseTeacherTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<CourseTeacherTable>? orderByList,
    CourseTeacherInclude? include,
  }) {
    return CourseTeacherIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CourseTeacher.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(CourseTeacher.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CourseTeacherImpl extends CourseTeacher {
  _CourseTeacherImpl({
    int? id,
    required int teacherId,
    required int courseId,
  }) : super._(
         id: id,
         teacherId: teacherId,
         courseId: courseId,
       );

  /// Returns a shallow copy of this [CourseTeacher]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  CourseTeacher copyWith({
    Object? id = _Undefined,
    int? teacherId,
    int? courseId,
  }) {
    return CourseTeacher(
      id: id is int? ? id : this.id,
      teacherId: teacherId ?? this.teacherId,
      courseId: courseId ?? this.courseId,
    );
  }
}

class CourseTeacherUpdateTable extends _i1.UpdateTable<CourseTeacherTable> {
  CourseTeacherUpdateTable(super.table);

  _i1.ColumnValue<int, int> teacherId(int value) => _i1.ColumnValue(
    table.teacherId,
    value,
  );

  _i1.ColumnValue<int, int> courseId(int value) => _i1.ColumnValue(
    table.courseId,
    value,
  );
}

class CourseTeacherTable extends _i1.Table<int?> {
  CourseTeacherTable({super.tableRelation})
    : super(tableName: 'course_teacher') {
    updateTable = CourseTeacherUpdateTable(this);
    teacherId = _i1.ColumnInt(
      'teacherId',
      this,
    );
    courseId = _i1.ColumnInt(
      'courseId',
      this,
    );
  }

  late final CourseTeacherUpdateTable updateTable;

  late final _i1.ColumnInt teacherId;

  late final _i1.ColumnInt courseId;

  @override
  List<_i1.Column> get columns => [
    id,
    teacherId,
    courseId,
  ];
}

class CourseTeacherInclude extends _i1.IncludeObject {
  CourseTeacherInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => CourseTeacher.t;
}

class CourseTeacherIncludeList extends _i1.IncludeList {
  CourseTeacherIncludeList._({
    _i1.WhereExpressionBuilder<CourseTeacherTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(CourseTeacher.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => CourseTeacher.t;
}

class CourseTeacherRepository {
  const CourseTeacherRepository._();

  /// Returns a list of [CourseTeacher]s matching the given query parameters.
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
  Future<List<CourseTeacher>> find(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<CourseTeacherTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<CourseTeacherTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<CourseTeacherTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<CourseTeacher>(
      where: where?.call(CourseTeacher.t),
      orderBy: orderBy?.call(CourseTeacher.t),
      orderByList: orderByList?.call(CourseTeacher.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [CourseTeacher] matching the given query parameters.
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
  Future<CourseTeacher?> findFirstRow(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<CourseTeacherTable>? where,
    int? offset,
    _i1.OrderByBuilder<CourseTeacherTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<CourseTeacherTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<CourseTeacher>(
      where: where?.call(CourseTeacher.t),
      orderBy: orderBy?.call(CourseTeacher.t),
      orderByList: orderByList?.call(CourseTeacher.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [CourseTeacher] by its [id] or null if no such row exists.
  Future<CourseTeacher?> findById(
    _i1.DatabaseSession session,
    int id, {
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<CourseTeacher>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [CourseTeacher]s in the list and returns the inserted rows.
  ///
  /// The returned [CourseTeacher]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<CourseTeacher>> insert(
    _i1.DatabaseSession session,
    List<CourseTeacher> rows, {
    _i1.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<CourseTeacher>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [CourseTeacher] and returns the inserted row.
  ///
  /// The returned [CourseTeacher] will have its `id` field set.
  Future<CourseTeacher> insertRow(
    _i1.DatabaseSession session,
    CourseTeacher row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<CourseTeacher>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [CourseTeacher]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<CourseTeacher>> update(
    _i1.DatabaseSession session,
    List<CourseTeacher> rows, {
    _i1.ColumnSelections<CourseTeacherTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<CourseTeacher>(
      rows,
      columns: columns?.call(CourseTeacher.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CourseTeacher]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<CourseTeacher> updateRow(
    _i1.DatabaseSession session,
    CourseTeacher row, {
    _i1.ColumnSelections<CourseTeacherTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<CourseTeacher>(
      row,
      columns: columns?.call(CourseTeacher.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CourseTeacher] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<CourseTeacher?> updateById(
    _i1.DatabaseSession session,
    int id, {
    required _i1.ColumnValueListBuilder<CourseTeacherUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<CourseTeacher>(
      id,
      columnValues: columnValues(CourseTeacher.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [CourseTeacher]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<CourseTeacher>> updateWhere(
    _i1.DatabaseSession session, {
    required _i1.ColumnValueListBuilder<CourseTeacherUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<CourseTeacherTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<CourseTeacherTable>? orderBy,
    _i1.OrderByListBuilder<CourseTeacherTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<CourseTeacher>(
      columnValues: columnValues(CourseTeacher.t.updateTable),
      where: where(CourseTeacher.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CourseTeacher.t),
      orderByList: orderByList?.call(CourseTeacher.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [CourseTeacher]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<CourseTeacher>> delete(
    _i1.DatabaseSession session,
    List<CourseTeacher> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<CourseTeacher>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [CourseTeacher].
  Future<CourseTeacher> deleteRow(
    _i1.DatabaseSession session,
    CourseTeacher row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<CourseTeacher>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<CourseTeacher>> deleteWhere(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<CourseTeacherTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<CourseTeacher>(
      where: where(CourseTeacher.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<CourseTeacherTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<CourseTeacher>(
      where: where?.call(CourseTeacher.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [CourseTeacher] rows matching the [where] expression.
  Future<void> lockRows(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<CourseTeacherTable> where,
    required _i1.LockMode lockMode,
    required _i1.Transaction transaction,
    _i1.LockBehavior lockBehavior = _i1.LockBehavior.wait,
  }) async {
    return session.db.lockRows<CourseTeacher>(
      where: where(CourseTeacher.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
