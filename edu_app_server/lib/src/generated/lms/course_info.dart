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

abstract class CourseInfo
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  CourseInfo._({
    this.id,
    required this.code,
    required this.name,
    required this.description,
    required this.semester,
    required this.teacher,
    required this.schedule,
    required this.room,
    required this.credits,
    required this.imageUrl,
    required this.progress,
  });

  factory CourseInfo({
    int? id,
    required String code,
    required String name,
    required String description,
    required String semester,
    required String teacher,
    required String schedule,
    required String room,
    required int credits,
    required String imageUrl,
    required double progress,
  }) = _CourseInfoImpl;

  factory CourseInfo.fromJson(Map<String, dynamic> jsonSerialization) {
    return CourseInfo(
      id: jsonSerialization['id'] as int?,
      code: jsonSerialization['code'] as String,
      name: jsonSerialization['name'] as String,
      description: jsonSerialization['description'] as String,
      semester: jsonSerialization['semester'] as String,
      teacher: jsonSerialization['teacher'] as String,
      schedule: jsonSerialization['schedule'] as String,
      room: jsonSerialization['room'] as String,
      credits: jsonSerialization['credits'] as int,
      imageUrl: jsonSerialization['imageUrl'] as String,
      progress: (jsonSerialization['progress'] as num).toDouble(),
    );
  }

  static final t = CourseInfoTable();

  static const db = CourseInfoRepository._();

  @override
  int? id;

  String code;

  String name;

  String description;

  String semester;

  String teacher;

  String schedule;

  String room;

  int credits;

  String imageUrl;

  double progress;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [CourseInfo]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  CourseInfo copyWith({
    int? id,
    String? code,
    String? name,
    String? description,
    String? semester,
    String? teacher,
    String? schedule,
    String? room,
    int? credits,
    String? imageUrl,
    double? progress,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CourseInfo',
      if (id != null) 'id': id,
      'code': code,
      'name': name,
      'description': description,
      'semester': semester,
      'teacher': teacher,
      'schedule': schedule,
      'room': room,
      'credits': credits,
      'imageUrl': imageUrl,
      'progress': progress,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CourseInfo',
      if (id != null) 'id': id,
      'code': code,
      'name': name,
      'description': description,
      'semester': semester,
      'teacher': teacher,
      'schedule': schedule,
      'room': room,
      'credits': credits,
      'imageUrl': imageUrl,
      'progress': progress,
    };
  }

  static CourseInfoInclude include() {
    return CourseInfoInclude._();
  }

  static CourseInfoIncludeList includeList({
    _i1.WhereExpressionBuilder<CourseInfoTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<CourseInfoTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<CourseInfoTable>? orderByList,
    CourseInfoInclude? include,
  }) {
    return CourseInfoIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CourseInfo.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(CourseInfo.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CourseInfoImpl extends CourseInfo {
  _CourseInfoImpl({
    int? id,
    required String code,
    required String name,
    required String description,
    required String semester,
    required String teacher,
    required String schedule,
    required String room,
    required int credits,
    required String imageUrl,
    required double progress,
  }) : super._(
         id: id,
         code: code,
         name: name,
         description: description,
         semester: semester,
         teacher: teacher,
         schedule: schedule,
         room: room,
         credits: credits,
         imageUrl: imageUrl,
         progress: progress,
       );

  /// Returns a shallow copy of this [CourseInfo]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  CourseInfo copyWith({
    Object? id = _Undefined,
    String? code,
    String? name,
    String? description,
    String? semester,
    String? teacher,
    String? schedule,
    String? room,
    int? credits,
    String? imageUrl,
    double? progress,
  }) {
    return CourseInfo(
      id: id is int? ? id : this.id,
      code: code ?? this.code,
      name: name ?? this.name,
      description: description ?? this.description,
      semester: semester ?? this.semester,
      teacher: teacher ?? this.teacher,
      schedule: schedule ?? this.schedule,
      room: room ?? this.room,
      credits: credits ?? this.credits,
      imageUrl: imageUrl ?? this.imageUrl,
      progress: progress ?? this.progress,
    );
  }
}

class CourseInfoUpdateTable extends _i1.UpdateTable<CourseInfoTable> {
  CourseInfoUpdateTable(super.table);

  _i1.ColumnValue<String, String> code(String value) => _i1.ColumnValue(
    table.code,
    value,
  );

  _i1.ColumnValue<String, String> name(String value) => _i1.ColumnValue(
    table.name,
    value,
  );

  _i1.ColumnValue<String, String> description(String value) => _i1.ColumnValue(
    table.description,
    value,
  );

  _i1.ColumnValue<String, String> semester(String value) => _i1.ColumnValue(
    table.semester,
    value,
  );

  _i1.ColumnValue<String, String> teacher(String value) => _i1.ColumnValue(
    table.teacher,
    value,
  );

  _i1.ColumnValue<String, String> schedule(String value) => _i1.ColumnValue(
    table.schedule,
    value,
  );

  _i1.ColumnValue<String, String> room(String value) => _i1.ColumnValue(
    table.room,
    value,
  );

  _i1.ColumnValue<int, int> credits(int value) => _i1.ColumnValue(
    table.credits,
    value,
  );

  _i1.ColumnValue<String, String> imageUrl(String value) => _i1.ColumnValue(
    table.imageUrl,
    value,
  );

  _i1.ColumnValue<double, double> progress(double value) => _i1.ColumnValue(
    table.progress,
    value,
  );
}

class CourseInfoTable extends _i1.Table<int?> {
  CourseInfoTable({super.tableRelation}) : super(tableName: 'course_info') {
    updateTable = CourseInfoUpdateTable(this);
    code = _i1.ColumnString(
      'code',
      this,
    );
    name = _i1.ColumnString(
      'name',
      this,
    );
    description = _i1.ColumnString(
      'description',
      this,
    );
    semester = _i1.ColumnString(
      'semester',
      this,
    );
    teacher = _i1.ColumnString(
      'teacher',
      this,
    );
    schedule = _i1.ColumnString(
      'schedule',
      this,
    );
    room = _i1.ColumnString(
      'room',
      this,
    );
    credits = _i1.ColumnInt(
      'credits',
      this,
    );
    imageUrl = _i1.ColumnString(
      'imageUrl',
      this,
    );
    progress = _i1.ColumnDouble(
      'progress',
      this,
    );
  }

  late final CourseInfoUpdateTable updateTable;

  late final _i1.ColumnString code;

  late final _i1.ColumnString name;

  late final _i1.ColumnString description;

  late final _i1.ColumnString semester;

  late final _i1.ColumnString teacher;

  late final _i1.ColumnString schedule;

  late final _i1.ColumnString room;

  late final _i1.ColumnInt credits;

  late final _i1.ColumnString imageUrl;

  late final _i1.ColumnDouble progress;

  @override
  List<_i1.Column> get columns => [
    id,
    code,
    name,
    description,
    semester,
    teacher,
    schedule,
    room,
    credits,
    imageUrl,
    progress,
  ];
}

class CourseInfoInclude extends _i1.IncludeObject {
  CourseInfoInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => CourseInfo.t;
}

class CourseInfoIncludeList extends _i1.IncludeList {
  CourseInfoIncludeList._({
    _i1.WhereExpressionBuilder<CourseInfoTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(CourseInfo.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => CourseInfo.t;
}

class CourseInfoRepository {
  const CourseInfoRepository._();

  /// Returns a list of [CourseInfo]s matching the given query parameters.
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
  Future<List<CourseInfo>> find(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<CourseInfoTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<CourseInfoTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<CourseInfoTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<CourseInfo>(
      where: where?.call(CourseInfo.t),
      orderBy: orderBy?.call(CourseInfo.t),
      orderByList: orderByList?.call(CourseInfo.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [CourseInfo] matching the given query parameters.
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
  Future<CourseInfo?> findFirstRow(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<CourseInfoTable>? where,
    int? offset,
    _i1.OrderByBuilder<CourseInfoTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<CourseInfoTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<CourseInfo>(
      where: where?.call(CourseInfo.t),
      orderBy: orderBy?.call(CourseInfo.t),
      orderByList: orderByList?.call(CourseInfo.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [CourseInfo] by its [id] or null if no such row exists.
  Future<CourseInfo?> findById(
    _i1.DatabaseSession session,
    int id, {
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<CourseInfo>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [CourseInfo]s in the list and returns the inserted rows.
  ///
  /// The returned [CourseInfo]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<CourseInfo>> insert(
    _i1.DatabaseSession session,
    List<CourseInfo> rows, {
    _i1.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<CourseInfo>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [CourseInfo] and returns the inserted row.
  ///
  /// The returned [CourseInfo] will have its `id` field set.
  Future<CourseInfo> insertRow(
    _i1.DatabaseSession session,
    CourseInfo row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<CourseInfo>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [CourseInfo]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<CourseInfo>> update(
    _i1.DatabaseSession session,
    List<CourseInfo> rows, {
    _i1.ColumnSelections<CourseInfoTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<CourseInfo>(
      rows,
      columns: columns?.call(CourseInfo.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CourseInfo]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<CourseInfo> updateRow(
    _i1.DatabaseSession session,
    CourseInfo row, {
    _i1.ColumnSelections<CourseInfoTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<CourseInfo>(
      row,
      columns: columns?.call(CourseInfo.t),
      transaction: transaction,
    );
  }

  /// Updates a single [CourseInfo] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<CourseInfo?> updateById(
    _i1.DatabaseSession session,
    int id, {
    required _i1.ColumnValueListBuilder<CourseInfoUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<CourseInfo>(
      id,
      columnValues: columnValues(CourseInfo.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [CourseInfo]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<CourseInfo>> updateWhere(
    _i1.DatabaseSession session, {
    required _i1.ColumnValueListBuilder<CourseInfoUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<CourseInfoTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<CourseInfoTable>? orderBy,
    _i1.OrderByListBuilder<CourseInfoTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<CourseInfo>(
      columnValues: columnValues(CourseInfo.t.updateTable),
      where: where(CourseInfo.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(CourseInfo.t),
      orderByList: orderByList?.call(CourseInfo.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [CourseInfo]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<CourseInfo>> delete(
    _i1.DatabaseSession session,
    List<CourseInfo> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<CourseInfo>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [CourseInfo].
  Future<CourseInfo> deleteRow(
    _i1.DatabaseSession session,
    CourseInfo row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<CourseInfo>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<CourseInfo>> deleteWhere(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<CourseInfoTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<CourseInfo>(
      where: where(CourseInfo.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<CourseInfoTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<CourseInfo>(
      where: where?.call(CourseInfo.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [CourseInfo] rows matching the [where] expression.
  Future<void> lockRows(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<CourseInfoTable> where,
    required _i1.LockMode lockMode,
    required _i1.Transaction transaction,
    _i1.LockBehavior lockBehavior = _i1.LockBehavior.wait,
  }) async {
    return session.db.lockRows<CourseInfo>(
      where: where(CourseInfo.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
