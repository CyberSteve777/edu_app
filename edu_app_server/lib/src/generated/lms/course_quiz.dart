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

abstract class CourseQuiz
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  CourseQuiz._({
    this.id,
    required this.courseId,
    required this.title,
    required this.description,
    required this.body,
    required this.sortIndex,
  });

  factory CourseQuiz({
    int? id,
    required int courseId,
    required String title,
    required String description,
    required String body,
    required int sortIndex,
  }) = _CourseQuizImpl;

  factory CourseQuiz.fromJson(Map<String, dynamic> jsonSerialization) {
    return CourseQuiz(
      id: jsonSerialization['id'] as int?,
      courseId: jsonSerialization['courseId'] as int,
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String,
      body: jsonSerialization['body'] as String,
      sortIndex: jsonSerialization['sortIndex'] as int,
    );
  }

  static final t = CourseQuizTable();

  static const db = CourseQuizRepository._();

  @override
  int? id;

  int courseId;

  String title;

  String description;

  String body;

  int sortIndex;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [CourseQuiz]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  CourseQuiz copyWith({
    int? id,
    int? courseId,
    String? title,
    String? description,
    String? body,
    int? sortIndex,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CourseQuiz',
      if (id != null) 'id': id,
      'courseId': courseId,
      'title': title,
      'description': description,
      'body': body,
      'sortIndex': sortIndex,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CourseQuiz',
      if (id != null) 'id': id,
      'courseId': courseId,
      'title': title,
      'description': description,
      'body': body,
      'sortIndex': sortIndex,
    };
  }

  static CourseQuizInclude include() {
    return CourseQuizInclude._();
  }

  static CourseQuizIncludeList includeList({
    _i1.WhereExpressionBuilder<CourseQuizTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<CourseQuizTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<CourseQuizTable>? orderByList,
    CourseQuizInclude? include,
  }) {
    return CourseQuizIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CourseQuiz.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(CourseQuiz.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CourseQuizImpl extends CourseQuiz {
  _CourseQuizImpl({
    int? id,
    required int courseId,
    required String title,
    required String description,
    required String body,
    required int sortIndex,
  }) : super._(
         id: id,
         courseId: courseId,
         title: title,
         description: description,
         body: body,
         sortIndex: sortIndex,
       );

  /// Returns a shallow copy of this [CourseQuiz]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  CourseQuiz copyWith({
    Object? id = _Undefined,
    int? courseId,
    String? title,
    String? description,
    String? body,
    int? sortIndex,
  }) {
    return CourseQuiz(
      id: id is int? ? id : this.id,
      courseId: courseId ?? this.courseId,
      title: title ?? this.title,
      description: description ?? this.description,
      body: body ?? this.body,
      sortIndex: sortIndex ?? this.sortIndex,
    );
  }
}

class CourseQuizUpdateTable extends _i1.UpdateTable<CourseQuizTable> {
  CourseQuizUpdateTable(super.table);

  _i1.ColumnValue<int, int> courseId(int value) => _i1.ColumnValue(
    table.courseId,
    value,
  );

  _i1.ColumnValue<String, String> title(String value) => _i1.ColumnValue(
    table.title,
    value,
  );

  _i1.ColumnValue<String, String> description(String value) => _i1.ColumnValue(
    table.description,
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

class CourseQuizTable extends _i1.Table<int?> {
  CourseQuizTable({super.tableRelation}) : super(tableName: 'course_quiz') {
    updateTable = CourseQuizUpdateTable(this);
    courseId = _i1.ColumnInt(
      'courseId',
      this,
    );
    title = _i1.ColumnString(
      'title',
      this,
    );
    description = _i1.ColumnString(
      'description',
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

  late final CourseQuizUpdateTable updateTable;

  late final _i1.ColumnInt courseId;

  late final _i1.ColumnString title;

  late final _i1.ColumnString description;

  late final _i1.ColumnString body;

  late final _i1.ColumnInt sortIndex;

  @override
  List<_i1.Column> get columns => [
    id,
    courseId,
    title,
    description,
    body,
    sortIndex,
  ];
}

class CourseQuizInclude extends _i1.IncludeObject {
  CourseQuizInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => CourseQuiz.t;
}

class CourseQuizIncludeList extends _i1.IncludeList {
  CourseQuizIncludeList._({
    _i1.WhereExpressionBuilder<CourseQuizTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(CourseQuiz.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => CourseQuiz.t;
}

class CourseQuizRepository {
  const CourseQuizRepository._();

  /// Returns a list of [CourseQuiz]s matching the given query parameters.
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
  Future<List<CourseQuiz>> find(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<CourseQuizTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<CourseQuizTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<CourseQuizTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<CourseQuiz>(
      where: where?.call(CourseQuiz.t),
      orderBy: orderBy?.call(CourseQuiz.t),
      orderByList: orderByList?.call(CourseQuiz.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [CourseQuiz] matching the given query parameters.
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
  Future<CourseQuiz?> findFirstRow(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<CourseQuizTable>? where,
    int? offset,
    _i1.OrderByBuilder<CourseQuizTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<CourseQuizTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<CourseQuiz>(
      where: where?.call(CourseQuiz.t),
      orderBy: orderBy?.call(CourseQuiz.t),
      orderByList: orderByList?.call(CourseQuiz.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [CourseQuiz] by its [id] or null if no such row exists.
  Future<CourseQuiz?> findById(
    _i1.DatabaseSession session,
    int id, {
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<CourseQuiz>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [CourseQuiz]s in the list and returns the inserted rows.
  ///
  /// The returned [CourseQuiz]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<CourseQuiz>> insert(
    _i1.DatabaseSession session,
    List<CourseQuiz> rows, {
    _i1.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<CourseQuiz>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [CourseQuiz] and returns the inserted row.
  ///
  /// The returned [CourseQuiz] will have its `id` field set.
  Future<CourseQuiz> insertRow(
    _i1.DatabaseSession session,
    CourseQuiz row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<CourseQuiz>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [CourseQuiz]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<CourseQuiz>> update(
    _i1.DatabaseSession session,
    List<CourseQuiz> rows, {
    _i1.ColumnSelections<CourseQuizTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<CourseQuiz>(
      rows,
      columns: columns?.call(CourseQuiz.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CourseQuiz]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<CourseQuiz> updateRow(
    _i1.DatabaseSession session,
    CourseQuiz row, {
    _i1.ColumnSelections<CourseQuizTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<CourseQuiz>(
      row,
      columns: columns?.call(CourseQuiz.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CourseQuiz] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<CourseQuiz?> updateById(
    _i1.DatabaseSession session,
    int id, {
    required _i1.ColumnValueListBuilder<CourseQuizUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<CourseQuiz>(
      id,
      columnValues: columnValues(CourseQuiz.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [CourseQuiz]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<CourseQuiz>> updateWhere(
    _i1.DatabaseSession session, {
    required _i1.ColumnValueListBuilder<CourseQuizUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<CourseQuizTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<CourseQuizTable>? orderBy,
    _i1.OrderByListBuilder<CourseQuizTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<CourseQuiz>(
      columnValues: columnValues(CourseQuiz.t.updateTable),
      where: where(CourseQuiz.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CourseQuiz.t),
      orderByList: orderByList?.call(CourseQuiz.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [CourseQuiz]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<CourseQuiz>> delete(
    _i1.DatabaseSession session,
    List<CourseQuiz> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<CourseQuiz>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [CourseQuiz].
  Future<CourseQuiz> deleteRow(
    _i1.DatabaseSession session,
    CourseQuiz row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<CourseQuiz>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<CourseQuiz>> deleteWhere(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<CourseQuizTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<CourseQuiz>(
      where: where(CourseQuiz.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<CourseQuizTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<CourseQuiz>(
      where: where?.call(CourseQuiz.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [CourseQuiz] rows matching the [where] expression.
  Future<void> lockRows(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<CourseQuizTable> where,
    required _i1.LockMode lockMode,
    required _i1.Transaction transaction,
    _i1.LockBehavior lockBehavior = _i1.LockBehavior.wait,
  }) async {
    return session.db.lockRows<CourseQuiz>(
      where: where(CourseQuiz.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
