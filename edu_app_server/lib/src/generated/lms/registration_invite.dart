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

abstract class RegistrationInvite
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  RegistrationInvite._({
    this.id,
    required this.inviteCode,
    required this.surname,
    required this.name,
    required this.patronymic,
    required this.intendedRole,
    this.statusText,
    required this.registeredEmail,
  });

  factory RegistrationInvite({
    int? id,
    required String inviteCode,
    required String surname,
    required String name,
    required String patronymic,
    required String intendedRole,
    String? statusText,
    required String registeredEmail,
  }) = _RegistrationInviteImpl;

  factory RegistrationInvite.fromJson(Map<String, dynamic> jsonSerialization) {
    return RegistrationInvite(
      id: jsonSerialization['id'] as int?,
      inviteCode: jsonSerialization['inviteCode'] as String,
      surname: jsonSerialization['surname'] as String,
      name: jsonSerialization['name'] as String,
      patronymic: jsonSerialization['patronymic'] as String,
      intendedRole: jsonSerialization['intendedRole'] as String,
      statusText: jsonSerialization['statusText'] as String?,
      registeredEmail: jsonSerialization['registeredEmail'] as String,
    );
  }

  static final t = RegistrationInviteTable();

  static const db = RegistrationInviteRepository._();

  @override
  int? id;

  String inviteCode;

  String surname;

  String name;

  String patronymic;

  String intendedRole;

  String? statusText;

  String registeredEmail;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [RegistrationInvite]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  RegistrationInvite copyWith({
    int? id,
    String? inviteCode,
    String? surname,
    String? name,
    String? patronymic,
    String? intendedRole,
    String? statusText,
    String? registeredEmail,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RegistrationInvite',
      if (id != null) 'id': id,
      'inviteCode': inviteCode,
      'surname': surname,
      'name': name,
      'patronymic': patronymic,
      'intendedRole': intendedRole,
      if (statusText != null) 'statusText': statusText,
      'registeredEmail': registeredEmail,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RegistrationInvite',
      if (id != null) 'id': id,
      'inviteCode': inviteCode,
      'surname': surname,
      'name': name,
      'patronymic': patronymic,
      'intendedRole': intendedRole,
      if (statusText != null) 'statusText': statusText,
      'registeredEmail': registeredEmail,
    };
  }

  static RegistrationInviteInclude include() {
    return RegistrationInviteInclude._();
  }

  static RegistrationInviteIncludeList includeList({
    _i1.WhereExpressionBuilder<RegistrationInviteTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<RegistrationInviteTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<RegistrationInviteTable>? orderByList,
    RegistrationInviteInclude? include,
  }) {
    return RegistrationInviteIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RegistrationInvite.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(RegistrationInvite.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RegistrationInviteImpl extends RegistrationInvite {
  _RegistrationInviteImpl({
    int? id,
    required String inviteCode,
    required String surname,
    required String name,
    required String patronymic,
    required String intendedRole,
    String? statusText,
    required String registeredEmail,
  }) : super._(
         id: id,
         inviteCode: inviteCode,
         surname: surname,
         name: name,
         patronymic: patronymic,
         intendedRole: intendedRole,
         statusText: statusText,
         registeredEmail: registeredEmail,
       );

  /// Returns a shallow copy of this [RegistrationInvite]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  RegistrationInvite copyWith({
    Object? id = _Undefined,
    String? inviteCode,
    String? surname,
    String? name,
    String? patronymic,
    String? intendedRole,
    Object? statusText = _Undefined,
    String? registeredEmail,
  }) {
    return RegistrationInvite(
      id: id is int? ? id : this.id,
      inviteCode: inviteCode ?? this.inviteCode,
      surname: surname ?? this.surname,
      name: name ?? this.name,
      patronymic: patronymic ?? this.patronymic,
      intendedRole: intendedRole ?? this.intendedRole,
      statusText: statusText is String? ? statusText : this.statusText,
      registeredEmail: registeredEmail ?? this.registeredEmail,
    );
  }
}

class RegistrationInviteUpdateTable
    extends _i1.UpdateTable<RegistrationInviteTable> {
  RegistrationInviteUpdateTable(super.table);

  _i1.ColumnValue<String, String> inviteCode(String value) => _i1.ColumnValue(
    table.inviteCode,
    value,
  );

  _i1.ColumnValue<String, String> surname(String value) => _i1.ColumnValue(
    table.surname,
    value,
  );

  _i1.ColumnValue<String, String> name(String value) => _i1.ColumnValue(
    table.name,
    value,
  );

  _i1.ColumnValue<String, String> patronymic(String value) => _i1.ColumnValue(
    table.patronymic,
    value,
  );

  _i1.ColumnValue<String, String> intendedRole(String value) => _i1.ColumnValue(
    table.intendedRole,
    value,
  );

  _i1.ColumnValue<String, String> statusText(String? value) => _i1.ColumnValue(
    table.statusText,
    value,
  );

  _i1.ColumnValue<String, String> registeredEmail(String value) =>
      _i1.ColumnValue(
        table.registeredEmail,
        value,
      );
}

class RegistrationInviteTable extends _i1.Table<int?> {
  RegistrationInviteTable({super.tableRelation})
    : super(tableName: 'registration_invite') {
    updateTable = RegistrationInviteUpdateTable(this);
    inviteCode = _i1.ColumnString(
      'inviteCode',
      this,
    );
    surname = _i1.ColumnString(
      'surname',
      this,
    );
    name = _i1.ColumnString(
      'name',
      this,
    );
    patronymic = _i1.ColumnString(
      'patronymic',
      this,
    );
    intendedRole = _i1.ColumnString(
      'intendedRole',
      this,
    );
    statusText = _i1.ColumnString(
      'statusText',
      this,
    );
    registeredEmail = _i1.ColumnString(
      'registeredEmail',
      this,
    );
  }

  late final RegistrationInviteUpdateTable updateTable;

  late final _i1.ColumnString inviteCode;

  late final _i1.ColumnString surname;

  late final _i1.ColumnString name;

  late final _i1.ColumnString patronymic;

  late final _i1.ColumnString intendedRole;

  late final _i1.ColumnString statusText;

  late final _i1.ColumnString registeredEmail;

  @override
  List<_i1.Column> get columns => [
    id,
    inviteCode,
    surname,
    name,
    patronymic,
    intendedRole,
    statusText,
    registeredEmail,
  ];
}

class RegistrationInviteInclude extends _i1.IncludeObject {
  RegistrationInviteInclude._();

  @override
  Map<String, _i1.Include?> get includes => {};

  @override
  _i1.Table<int?> get table => RegistrationInvite.t;
}

class RegistrationInviteIncludeList extends _i1.IncludeList {
  RegistrationInviteIncludeList._({
    _i1.WhereExpressionBuilder<RegistrationInviteTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(RegistrationInvite.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => RegistrationInvite.t;
}

class RegistrationInviteRepository {
  const RegistrationInviteRepository._();

  /// Returns a list of [RegistrationInvite]s matching the given query parameters.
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
  Future<List<RegistrationInvite>> find(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<RegistrationInviteTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<RegistrationInviteTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<RegistrationInviteTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<RegistrationInvite>(
      where: where?.call(RegistrationInvite.t),
      orderBy: orderBy?.call(RegistrationInvite.t),
      orderByList: orderByList?.call(RegistrationInvite.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [RegistrationInvite] matching the given query parameters.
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
  Future<RegistrationInvite?> findFirstRow(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<RegistrationInviteTable>? where,
    int? offset,
    _i1.OrderByBuilder<RegistrationInviteTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<RegistrationInviteTable>? orderByList,
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<RegistrationInvite>(
      where: where?.call(RegistrationInvite.t),
      orderBy: orderBy?.call(RegistrationInvite.t),
      orderByList: orderByList?.call(RegistrationInvite.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [RegistrationInvite] by its [id] or null if no such row exists.
  Future<RegistrationInvite?> findById(
    _i1.DatabaseSession session,
    int id, {
    _i1.Transaction? transaction,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<RegistrationInvite>(
      id,
      transaction: transaction,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [RegistrationInvite]s in the list and returns the inserted rows.
  ///
  /// The returned [RegistrationInvite]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<RegistrationInvite>> insert(
    _i1.DatabaseSession session,
    List<RegistrationInvite> rows, {
    _i1.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<RegistrationInvite>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [RegistrationInvite] and returns the inserted row.
  ///
  /// The returned [RegistrationInvite] will have its `id` field set.
  Future<RegistrationInvite> insertRow(
    _i1.DatabaseSession session,
    RegistrationInvite row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<RegistrationInvite>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [RegistrationInvite]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<RegistrationInvite>> update(
    _i1.DatabaseSession session,
    List<RegistrationInvite> rows, {
    _i1.ColumnSelections<RegistrationInviteTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<RegistrationInvite>(
      rows,
      columns: columns?.call(RegistrationInvite.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RegistrationInvite]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<RegistrationInvite> updateRow(
    _i1.DatabaseSession session,
    RegistrationInvite row, {
    _i1.ColumnSelections<RegistrationInviteTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<RegistrationInvite>(
      row,
      columns: columns?.call(RegistrationInvite.t),
      transaction: transaction,
    );
  }

  /// Updates a single [RegistrationInvite] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<RegistrationInvite?> updateById(
    _i1.DatabaseSession session,
    int id, {
    required _i1.ColumnValueListBuilder<RegistrationInviteUpdateTable>
    columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<RegistrationInvite>(
      id,
      columnValues: columnValues(RegistrationInvite.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [RegistrationInvite]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<RegistrationInvite>> updateWhere(
    _i1.DatabaseSession session, {
    required _i1.ColumnValueListBuilder<RegistrationInviteUpdateTable>
    columnValues,
    required _i1.WhereExpressionBuilder<RegistrationInviteTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<RegistrationInviteTable>? orderBy,
    _i1.OrderByListBuilder<RegistrationInviteTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<RegistrationInvite>(
      columnValues: columnValues(RegistrationInvite.t.updateTable),
      where: where(RegistrationInvite.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(RegistrationInvite.t),
      orderByList: orderByList?.call(RegistrationInvite.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [RegistrationInvite]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<RegistrationInvite>> delete(
    _i1.DatabaseSession session,
    List<RegistrationInvite> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<RegistrationInvite>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [RegistrationInvite].
  Future<RegistrationInvite> deleteRow(
    _i1.DatabaseSession session,
    RegistrationInvite row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<RegistrationInvite>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<RegistrationInvite>> deleteWhere(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<RegistrationInviteTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<RegistrationInvite>(
      where: where(RegistrationInvite.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<RegistrationInviteTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<RegistrationInvite>(
      where: where?.call(RegistrationInvite.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [RegistrationInvite] rows matching the [where] expression.
  Future<void> lockRows(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<RegistrationInviteTable> where,
    required _i1.LockMode lockMode,
    required _i1.Transaction transaction,
    _i1.LockBehavior lockBehavior = _i1.LockBehavior.wait,
  }) async {
    return session.db.lockRows<RegistrationInvite>(
      where: where(RegistrationInvite.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}
