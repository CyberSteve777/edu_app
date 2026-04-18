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

abstract class StudentProfile
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  StudentProfile._({
    this.id,
    required this.userIdentifier,
    required this.fio,
    required this.groupName,
    required this.studentId,
    required this.program,
    required this.courseYear,
    required this.avgGrade5,
  });

  factory StudentProfile({
    int? id,
    required String userIdentifier,
    required String fio,
    required String groupName,
    required String studentId,
    required String program,
    required int courseYear,
    required double avgGrade5,
  }) = _StudentProfileImpl;

  factory StudentProfile.fromJson(Map<String, dynamic> jsonSerialization) {
    return StudentProfile(
      id: jsonSerialization['id'] as int?,
      userIdentifier: jsonSerialization['userIdentifier'] as String,
      fio: jsonSerialization['fio'] as String,
      groupName: jsonSerialization['groupName'] as String,
      studentId: jsonSerialization['studentId'] as String,
      program: jsonSerialization['program'] as String,
      courseYear: jsonSerialization['courseYear'] as int,
      avgGrade5: (jsonSerialization['avgGrade5'] as num).toDouble(),
    );
  }

  static final t = StudentProfileTable();

  static const db = StudentProfileRepository._();

  @override
  int? id;

  String userIdentifier;

  String fio;

  String groupName;

  String studentId;

  String program;

  int courseYear;

  double avgGrade5;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [StudentProfile]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  StudentProfile copyWith({
    int? id,
    String? userIdentifier,
    String? fio,
    String? groupName,
    String? studentId,
    String? program,
    int? courseYear,
    double? avgGrade5,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'StudentProfile',
      if (id != null) 'id': id,
      'userIdentifier': userIdentifier,
      'fio': fio,
      'groupName': groupName,
      'studentId': studentId,
      'program': program,
      'courseYear': courseYear,
      'avgGrade5': avgGrade5,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'StudentProfile',
      if (id != null) 'id': id,
      'userIdentifier': userIdentifier,
      'fio': fio,
      'groupName': groupName,
      'studentId': studentId,
      'program': program,
      'courseYear': courseYear,
      'avgGrade5': avgGrade5,
    };
  }

  static StudentProfileInclude include() {
    return StudentProfileInclude._();
  }

  static StudentProfileIncludeList includeList({
    _i1.WhereExpressionBuilder<StudentProfileTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<StudentProfileTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<StudentProfileTable>? orderByList,
    StudentProfileInclude? include,
  }) {
    return StudentProfileIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(StudentProfile.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(StudentProfile.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _StudentProfileImpl extends StudentProfile {
  _StudentProfileImpl({
    int? id,
    required String userIdentifier,
    required String fio,
    required String groupName,
    required String studentId,
    required String program,
    required int courseYear,
    required double avgGrade5,
  }) : super._(
         id: id,
         userIdentifier: userIdentifier,
         fio: fio,
         groupName: groupName,
         studentId: studentId,
         program: program,
         courseYear: courseYear,
         avgGrade5: avgGrade5,
       );

  /// Returns a shallow copy of this [StudentProfile]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  StudentProfile copyWith({
    Object? id = _Undefined,
    String? userIdentifier,
    String? fio,
    String? groupName,
    String? studentId,
    String? program,
    int? courseYear,
    double? avgGrade5,
  }) {
    return StudentProfile(
      id: id is int? ? id : this.id,
      userIdentifier: userIdentifier ?? this.userIdentifier,
      fio: fio ?? this.fio,
      groupName: groupName ?? this.groupName,
      studentId: studentId ?? this.studentId,
      program: program ?? this.program,
      courseYear: courseYear ?? this.courseYear,
      avgGrade5: avgGrade5 ?? this.avgGrade5,
    );
  }
}

class StudentProfileUpdateTable extends _i1.UpdateTable<StudentProfileTable> {
  StudentProfileUpdateTable(super.table);

  _i1.ColumnValue<String, String> userIdentifier(String value) =>
      _i1.ColumnValue(
        table.userIdentifier,
        value,
      );

  _i1.ColumnValue<String, String> fio(String value) => _i1.ColumnValue(
    table.fio,
    value,
  );

  _i1.ColumnValue<String, String> groupName(String value) => _i1.ColumnValue(
    table.groupName,
    value,
  );

  _i1.ColumnValue<String, String> studentId(String value) => _i1.ColumnValue(
    table.studentId,
    value,
  );

  _i1.ColumnValue<String, String> program(String value) => _i1.ColumnValue(
    table.program,
    value,
  );

  _i1.ColumnValue<int, int> courseYear(int value) => _i1.ColumnValue(
    table.courseYear,
    value,
  );

  _i1.ColumnValue<double, double> avgGrade5(double value) => _i1.ColumnValue(
    table.avgGrade5,
    value,
  );
}

class StudentProfileTable extends _i1.Table<int?> {
  StudentProfileTable({super.tableRelation})
    : super(tableName: 'student_profile') {
    updateTable = StudentProfileUpdateTable(this);
    userIdentifier = _i1.ColumnString(
      'userIdentifier',
      this,
    );
    fio = _i1.ColumnString(
      'fio',
      this,
    );
    groupName = _i1.ColumnString(
      'groupName',
      this,
    );
    studentId = _i1.ColumnString(
      'studentId',
      this,
    );
    program = _i1.ColumnString(
      'program',
      this,
    );
    courseYear = _i1.ColumnInt(
      'courseYear',
      this,
    );
    avgGrade5 = _i1.ColumnDouble(
      'avgGrade5',
      this,
    );
  }

  late final StudentProfileUpdateTable updateTable;

  late final _i1.ColumnString userIdentifier;

  late final _i1.ColumnString fio;

  late final _i1.ColumnString groupName;

  late final _i1.ColumnString studentId;

  late final _i1.ColumnString program;

  late final _i1.ColumnInt courseYear;

  late final _i1.ColumnDouble avgGrade5;

  @override
  List<_i1.Column> get columns => [
    id,
    userIdentifier,
    fio,
    groupName,
    studentId,
    program,
    courseYear,
    avgGrade5,
  ];
}

class StudentProfileInclude extends _i1.IncludeObject {
  StudentProfileInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => StudentProfile.t;
}

class StudentProfileIncludeList extends _i1.IncludeList {
  StudentProfileIncludeList._({
    _i1.WhereExpressionBuilder<StudentProfileTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(StudentProfile.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => StudentProfile.t;
}

class StudentProfileRepository {
  const StudentProfileRepository._();

  /// Returns a list of [StudentProfile]s matching the given query parameters.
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
  Future<List<StudentProfile>> find(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<StudentProfileTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<StudentProfileTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<StudentProfileTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<StudentProfile>(
      where: where?.call(StudentProfile.t),
      orderBy: orderBy?.call(StudentProfile.t),
      orderByList: orderByList?.call(StudentProfile.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [StudentProfile] matching the given query parameters.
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
  Future<StudentProfile?> findFirstRow(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<StudentProfileTable>? where,
    int? offset,
    _i1.OrderByBuilder<StudentProfileTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<StudentProfileTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<StudentProfile>(
      where: where?.call(StudentProfile.t),
      orderBy: orderBy?.call(StudentProfile.t),
      orderByList: orderByList?.call(StudentProfile.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [StudentProfile] by its [id] or null if no such row exists.
  Future<StudentProfile?> findById(
    _i1.DatabaseSession session,
    int id, {
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<StudentProfile>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [StudentProfile]s in the list and returns the inserted rows.
  ///
  /// The returned [StudentProfile]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<StudentProfile>> insert(
    _i1.DatabaseSession session,
    List<StudentProfile> rows, {
    _i1.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<StudentProfile>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [StudentProfile] and returns the inserted row.
  ///
  /// The returned [StudentProfile] will have its `id` field set.
  Future<StudentProfile> insertRow(
    _i1.DatabaseSession session,
    StudentProfile row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<StudentProfile>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [StudentProfile]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<StudentProfile>> update(
    _i1.DatabaseSession session,
    List<StudentProfile> rows, {
    _i1.ColumnSelections<StudentProfileTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<StudentProfile>(
      rows,
      columns: columns?.call(StudentProfile.t),
      transaction: transaction,
    );
  }

  /// Updates a single [StudentProfile]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<StudentProfile> updateRow(
    _i1.DatabaseSession session,
    StudentProfile row, {
    _i1.ColumnSelections<StudentProfileTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<StudentProfile>(
      row,
      columns: columns?.call(StudentProfile.t),
      transaction: transaction,
    );
  }

  /// Updates a single [StudentProfile] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<StudentProfile?> updateById(
    _i1.DatabaseSession session,
    int id, {
    required _i1.ColumnValueListBuilder<StudentProfileUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<StudentProfile>(
      id,
      columnValues: columnValues(StudentProfile.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [StudentProfile]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<StudentProfile>> updateWhere(
    _i1.DatabaseSession session, {
    required _i1.ColumnValueListBuilder<StudentProfileUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<StudentProfileTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<StudentProfileTable>? orderBy,
    _i1.OrderByListBuilder<StudentProfileTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<StudentProfile>(
      columnValues: columnValues(StudentProfile.t.updateTable),
      where: where(StudentProfile.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(StudentProfile.t),
      orderByList: orderByList?.call(StudentProfile.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [StudentProfile]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<StudentProfile>> delete(
    _i1.DatabaseSession session,
    List<StudentProfile> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<StudentProfile>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [StudentProfile].
  Future<StudentProfile> deleteRow(
    _i1.DatabaseSession session,
    StudentProfile row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<StudentProfile>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<StudentProfile>> deleteWhere(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<StudentProfileTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<StudentProfile>(
      where: where(StudentProfile.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<StudentProfileTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<StudentProfile>(
      where: where?.call(StudentProfile.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [StudentProfile] rows matching the [where] expression.
  Future<void> lockRows(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<StudentProfileTable> where,
    required _i1.LockMode lockMode,
    required _i1.Transaction transaction,
    _i1.LockBehavior lockBehavior = _i1.LockBehavior.wait,
  }) async {
    return session.db.lockRows<StudentProfile>(
      where: where(StudentProfile.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
