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

abstract class JuniorAdmin
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  JuniorAdmin._({
    this.id,
    required this.username,
    required this.passwordHash,
  });

  factory JuniorAdmin({
    int? id,
    required String username,
    required String passwordHash,
  }) = _JuniorAdminImpl;

  factory JuniorAdmin.fromJson(Map<String, dynamic> jsonSerialization) {
    return JuniorAdmin(
      id: jsonSerialization['id'] as int?,
      username: jsonSerialization['username'] as String,
      passwordHash: jsonSerialization['passwordHash'] as String,
    );
  }

  static final t = JuniorAdminTable();

  static const db = JuniorAdminRepository._();

  @override
  int? id;

  String username;

  String passwordHash;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [JuniorAdmin]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  JuniorAdmin copyWith({
    int? id,
    String? username,
    String? passwordHash,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'JuniorAdmin',
      if (id != null) 'id': id,
      'username': username,
      'passwordHash': passwordHash,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'JuniorAdmin',
      if (id != null) 'id': id,
      'username': username,
      'passwordHash': passwordHash,
    };
  }

  static JuniorAdminInclude include() {
    return JuniorAdminInclude._();
  }

  static JuniorAdminIncludeList includeList({
    _i1.WhereExpressionBuilder<JuniorAdminTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<JuniorAdminTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<JuniorAdminTable>? orderByList,
    JuniorAdminInclude? include,
  }) {
    return JuniorAdminIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(JuniorAdmin.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(JuniorAdmin.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _JuniorAdminImpl extends JuniorAdmin {
  _JuniorAdminImpl({
    int? id,
    required String username,
    required String passwordHash,
  }) : super._(
         id: id,
         username: username,
         passwordHash: passwordHash,
       );

  /// Returns a shallow copy of this [JuniorAdmin]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  JuniorAdmin copyWith({
    Object? id = _Undefined,
    String? username,
    String? passwordHash,
  }) {
    return JuniorAdmin(
      id: id is int? ? id : this.id,
      username: username ?? this.username,
      passwordHash: passwordHash ?? this.passwordHash,
    );
  }
}

class JuniorAdminUpdateTable extends _i1.UpdateTable<JuniorAdminTable> {
  JuniorAdminUpdateTable(super.table);

  _i1.ColumnValue<String, String> username(String value) => _i1.ColumnValue(
    table.username,
    value,
  );

  _i1.ColumnValue<String, String> passwordHash(String value) => _i1.ColumnValue(
    table.passwordHash,
    value,
  );
}

class JuniorAdminTable extends _i1.Table<int?> {
  JuniorAdminTable({super.tableRelation}) : super(tableName: 'junior_admin') {
    updateTable = JuniorAdminUpdateTable(this);
    username = _i1.ColumnString(
      'username',
      this,
    );
    passwordHash = _i1.ColumnString(
      'passwordHash',
      this,
    );
  }

  late final JuniorAdminUpdateTable updateTable;

  late final _i1.ColumnString username;

  late final _i1.ColumnString passwordHash;

  @override
  List<_i1.Column> get columns => [
    id,
    username,
    passwordHash,
  ];
}

class JuniorAdminInclude extends _i1.IncludeObject {
  JuniorAdminInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => JuniorAdmin.t;
}

class JuniorAdminIncludeList extends _i1.IncludeList {
  JuniorAdminIncludeList._({
    _i1.WhereExpressionBuilder<JuniorAdminTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(JuniorAdmin.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => JuniorAdmin.t;
}

class JuniorAdminRepository {
  const JuniorAdminRepository._();

  /// Returns a list of [JuniorAdmin]s matching the given query parameters.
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
  Future<List<JuniorAdmin>> find(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<JuniorAdminTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<JuniorAdminTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<JuniorAdminTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<JuniorAdmin>(
      where: where?.call(JuniorAdmin.t),
      orderBy: orderBy?.call(JuniorAdmin.t),
      orderByList: orderByList?.call(JuniorAdmin.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [JuniorAdmin] matching the given query parameters.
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
  Future<JuniorAdmin?> findFirstRow(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<JuniorAdminTable>? where,
    int? offset,
    _i1.OrderByBuilder<JuniorAdminTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<JuniorAdminTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<JuniorAdmin>(
      where: where?.call(JuniorAdmin.t),
      orderBy: orderBy?.call(JuniorAdmin.t),
      orderByList: orderByList?.call(JuniorAdmin.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [JuniorAdmin] by its [id] or null if no such row exists.
  Future<JuniorAdmin?> findById(
    _i1.DatabaseSession session,
    int id, {
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<JuniorAdmin>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [JuniorAdmin]s in the list and returns the inserted rows.
  ///
  /// The returned [JuniorAdmin]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<JuniorAdmin>> insert(
    _i1.DatabaseSession session,
    List<JuniorAdmin> rows, {
    _i1.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<JuniorAdmin>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [JuniorAdmin] and returns the inserted row.
  ///
  /// The returned [JuniorAdmin] will have its `id` field set.
  Future<JuniorAdmin> insertRow(
    _i1.DatabaseSession session,
    JuniorAdmin row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<JuniorAdmin>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [JuniorAdmin]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<JuniorAdmin>> update(
    _i1.DatabaseSession session,
    List<JuniorAdmin> rows, {
    _i1.ColumnSelections<JuniorAdminTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<JuniorAdmin>(
      rows,
      columns: columns?.call(JuniorAdmin.t),
      transaction: transaction,
    );
  }

  /// Updates a single [JuniorAdmin]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<JuniorAdmin> updateRow(
    _i1.DatabaseSession session,
    JuniorAdmin row, {
    _i1.ColumnSelections<JuniorAdminTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<JuniorAdmin>(
      row,
      columns: columns?.call(JuniorAdmin.t),
      transaction: transaction,
    );
  }

  /// Updates a single [JuniorAdmin] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<JuniorAdmin?> updateById(
    _i1.DatabaseSession session,
    int id, {
    required _i1.ColumnValueListBuilder<JuniorAdminUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<JuniorAdmin>(
      id,
      columnValues: columnValues(JuniorAdmin.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [JuniorAdmin]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<JuniorAdmin>> updateWhere(
    _i1.DatabaseSession session, {
    required _i1.ColumnValueListBuilder<JuniorAdminUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<JuniorAdminTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<JuniorAdminTable>? orderBy,
    _i1.OrderByListBuilder<JuniorAdminTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<JuniorAdmin>(
      columnValues: columnValues(JuniorAdmin.t.updateTable),
      where: where(JuniorAdmin.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(JuniorAdmin.t),
      orderByList: orderByList?.call(JuniorAdmin.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [JuniorAdmin]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<JuniorAdmin>> delete(
    _i1.DatabaseSession session,
    List<JuniorAdmin> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<JuniorAdmin>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [JuniorAdmin].
  Future<JuniorAdmin> deleteRow(
    _i1.DatabaseSession session,
    JuniorAdmin row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<JuniorAdmin>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<JuniorAdmin>> deleteWhere(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<JuniorAdminTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<JuniorAdmin>(
      where: where(JuniorAdmin.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<JuniorAdminTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<JuniorAdmin>(
      where: where?.call(JuniorAdmin.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [JuniorAdmin] rows matching the [where] expression.
  Future<void> lockRows(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<JuniorAdminTable> where,
    required _i1.LockMode lockMode,
    required _i1.Transaction transaction,
    _i1.LockBehavior lockBehavior = _i1.LockBehavior.wait,
  }) async {
    return session.db.lockRows<JuniorAdmin>(
      where: where(JuniorAdmin.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
