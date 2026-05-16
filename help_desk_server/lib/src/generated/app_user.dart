/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member
// ignore_for_file: unnecessary_null_comparison

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod/serverpod.dart' as _i1;
import 'enums/user_role.dart' as _i2;
import 'ticket.dart' as _i3;
import 'comment.dart' as _i4;
import 'package:help_desk_server/src/generated/protocol.dart' as _i5;

/// Profil utilisateur HelpDesk (lié plus tard au module auth en Module 3).
abstract class AppUser
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  AppUser._({
    this.id,
    required this.email,
    required this.fullName,
    required this.role,
    this.department,
    this.authUserId,
    DateTime? createdAt,
    this.createdTickets,
    this.assignedTickets,
    this.comments,
  }) : createdAt = createdAt ?? DateTime.now();

  factory AppUser({
    int? id,
    required String email,
    required String fullName,
    required _i2.UserRole role,
    String? department,
    int? authUserId,
    DateTime? createdAt,
    List<_i3.Ticket>? createdTickets,
    List<_i3.Ticket>? assignedTickets,
    List<_i4.Comment>? comments,
  }) = _AppUserImpl;

  factory AppUser.fromJson(Map<String, dynamic> jsonSerialization) {
    return AppUser(
      id: jsonSerialization['id'] as int?,
      email: jsonSerialization['email'] as String,
      fullName: jsonSerialization['fullName'] as String,
      role: _i2.UserRole.fromJson((jsonSerialization['role'] as String)),
      department: jsonSerialization['department'] as String?,
      authUserId: jsonSerialization['authUserId'] as int?,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      createdTickets: jsonSerialization['createdTickets'] == null
          ? null
          : _i5.Protocol().deserialize<List<_i3.Ticket>>(
              jsonSerialization['createdTickets'],
            ),
      assignedTickets: jsonSerialization['assignedTickets'] == null
          ? null
          : _i5.Protocol().deserialize<List<_i3.Ticket>>(
              jsonSerialization['assignedTickets'],
            ),
      comments: jsonSerialization['comments'] == null
          ? null
          : _i5.Protocol().deserialize<List<_i4.Comment>>(
              jsonSerialization['comments'],
            ),
    );
  }

  static final t = AppUserTable();

  static const db = AppUserRepository._();

  @override
  int? id;

  /// Adresse e-mail professionnelle (unique en pratique).
  String email;

  /// Nom affiché dans l'application.
  String fullName;

  /// Rôle pour les permissions (employé, technicien, admin).
  _i2.UserRole role;

  /// Service / département (ex: Finance, IT).
  String? department;

  /// Identifiant auth Serverpod (Module 3) — optionnel pour l'instant.
  int? authUserId;

  DateTime createdAt;

  /// Tickets créés par cet utilisateur.
  List<_i3.Ticket>? createdTickets;

  /// Tickets assignés à ce technicien.
  List<_i3.Ticket>? assignedTickets;

  /// Commentaires rédigés par cet utilisateur.
  List<_i4.Comment>? comments;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [AppUser]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  AppUser copyWith({
    int? id,
    String? email,
    String? fullName,
    _i2.UserRole? role,
    String? department,
    int? authUserId,
    DateTime? createdAt,
    List<_i3.Ticket>? createdTickets,
    List<_i3.Ticket>? assignedTickets,
    List<_i4.Comment>? comments,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AppUser',
      if (id != null) 'id': id,
      'email': email,
      'fullName': fullName,
      'role': role.toJson(),
      if (department != null) 'department': department,
      if (authUserId != null) 'authUserId': authUserId,
      'createdAt': createdAt.toJson(),
      if (createdTickets != null)
        'createdTickets': createdTickets?.toJson(
          valueToJson: (v) => v.toJson(),
        ),
      if (assignedTickets != null)
        'assignedTickets': assignedTickets?.toJson(
          valueToJson: (v) => v.toJson(),
        ),
      if (comments != null)
        'comments': comments?.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AppUser',
      if (id != null) 'id': id,
      'email': email,
      'fullName': fullName,
      'role': role.toJson(),
      if (department != null) 'department': department,
      'createdAt': createdAt.toJson(),
      if (createdTickets != null)
        'createdTickets': createdTickets?.toJson(
          valueToJson: (v) => v.toJsonForProtocol(),
        ),
      if (assignedTickets != null)
        'assignedTickets': assignedTickets?.toJson(
          valueToJson: (v) => v.toJsonForProtocol(),
        ),
      if (comments != null)
        'comments': comments?.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  static AppUserInclude include({
    _i3.TicketIncludeList? createdTickets,
    _i3.TicketIncludeList? assignedTickets,
    _i4.CommentIncludeList? comments,
  }) {
    return AppUserInclude._(
      createdTickets: createdTickets,
      assignedTickets: assignedTickets,
      comments: comments,
    );
  }

  static AppUserIncludeList includeList({
    _i1.WhereExpressionBuilder<AppUserTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<AppUserTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<AppUserTable>? orderByList,
    AppUserInclude? include,
  }) {
    return AppUserIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(AppUser.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(AppUser.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AppUserImpl extends AppUser {
  _AppUserImpl({
    int? id,
    required String email,
    required String fullName,
    required _i2.UserRole role,
    String? department,
    int? authUserId,
    DateTime? createdAt,
    List<_i3.Ticket>? createdTickets,
    List<_i3.Ticket>? assignedTickets,
    List<_i4.Comment>? comments,
  }) : super._(
         id: id,
         email: email,
         fullName: fullName,
         role: role,
         department: department,
         authUserId: authUserId,
         createdAt: createdAt,
         createdTickets: createdTickets,
         assignedTickets: assignedTickets,
         comments: comments,
       );

  /// Returns a shallow copy of this [AppUser]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  AppUser copyWith({
    Object? id = _Undefined,
    String? email,
    String? fullName,
    _i2.UserRole? role,
    Object? department = _Undefined,
    Object? authUserId = _Undefined,
    DateTime? createdAt,
    Object? createdTickets = _Undefined,
    Object? assignedTickets = _Undefined,
    Object? comments = _Undefined,
  }) {
    return AppUser(
      id: id is int? ? id : this.id,
      email: email ?? this.email,
      fullName: fullName ?? this.fullName,
      role: role ?? this.role,
      department: department is String? ? department : this.department,
      authUserId: authUserId is int? ? authUserId : this.authUserId,
      createdAt: createdAt ?? this.createdAt,
      createdTickets: createdTickets is List<_i3.Ticket>?
          ? createdTickets
          : this.createdTickets?.map((e0) => e0.copyWith()).toList(),
      assignedTickets: assignedTickets is List<_i3.Ticket>?
          ? assignedTickets
          : this.assignedTickets?.map((e0) => e0.copyWith()).toList(),
      comments: comments is List<_i4.Comment>?
          ? comments
          : this.comments?.map((e0) => e0.copyWith()).toList(),
    );
  }
}

class AppUserUpdateTable extends _i1.UpdateTable<AppUserTable> {
  AppUserUpdateTable(super.table);

  _i1.ColumnValue<String, String> email(String value) => _i1.ColumnValue(
    table.email,
    value,
  );

  _i1.ColumnValue<String, String> fullName(String value) => _i1.ColumnValue(
    table.fullName,
    value,
  );

  _i1.ColumnValue<_i2.UserRole, _i2.UserRole> role(_i2.UserRole value) =>
      _i1.ColumnValue(
        table.role,
        value,
      );

  _i1.ColumnValue<String, String> department(String? value) => _i1.ColumnValue(
    table.department,
    value,
  );

  _i1.ColumnValue<int, int> authUserId(int? value) => _i1.ColumnValue(
    table.authUserId,
    value,
  );

  _i1.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _i1.ColumnValue(
        table.createdAt,
        value,
      );
}

class AppUserTable extends _i1.Table<int?> {
  AppUserTable({super.tableRelation}) : super(tableName: 'app_user') {
    updateTable = AppUserUpdateTable(this);
    email = _i1.ColumnString(
      'email',
      this,
    );
    fullName = _i1.ColumnString(
      'fullName',
      this,
    );
    role = _i1.ColumnEnum(
      'role',
      this,
      _i1.EnumSerialization.byName,
    );
    department = _i1.ColumnString(
      'department',
      this,
    );
    authUserId = _i1.ColumnInt(
      'authUserId',
      this,
    );
    createdAt = _i1.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
  }

  late final AppUserUpdateTable updateTable;

  /// Adresse e-mail professionnelle (unique en pratique).
  late final _i1.ColumnString email;

  /// Nom affiché dans l'application.
  late final _i1.ColumnString fullName;

  /// Rôle pour les permissions (employé, technicien, admin).
  late final _i1.ColumnEnum<_i2.UserRole> role;

  /// Service / département (ex: Finance, IT).
  late final _i1.ColumnString department;

  /// Identifiant auth Serverpod (Module 3) — optionnel pour l'instant.
  late final _i1.ColumnInt authUserId;

  late final _i1.ColumnDateTime createdAt;

  /// Tickets créés par cet utilisateur.
  _i3.TicketTable? ___createdTickets;

  /// Tickets créés par cet utilisateur.
  _i1.ManyRelation<_i3.TicketTable>? _createdTickets;

  /// Tickets assignés à ce technicien.
  _i3.TicketTable? ___assignedTickets;

  /// Tickets assignés à ce technicien.
  _i1.ManyRelation<_i3.TicketTable>? _assignedTickets;

  /// Commentaires rédigés par cet utilisateur.
  _i4.CommentTable? ___comments;

  /// Commentaires rédigés par cet utilisateur.
  _i1.ManyRelation<_i4.CommentTable>? _comments;

  _i3.TicketTable get __createdTickets {
    if (___createdTickets != null) return ___createdTickets!;
    ___createdTickets = _i1.createRelationTable(
      relationFieldName: '__createdTickets',
      field: AppUser.t.id,
      foreignField: _i3.Ticket.t.createdById,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i3.TicketTable(tableRelation: foreignTableRelation),
    );
    return ___createdTickets!;
  }

  _i3.TicketTable get __assignedTickets {
    if (___assignedTickets != null) return ___assignedTickets!;
    ___assignedTickets = _i1.createRelationTable(
      relationFieldName: '__assignedTickets',
      field: AppUser.t.id,
      foreignField: _i3.Ticket.t.assignedToId,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i3.TicketTable(tableRelation: foreignTableRelation),
    );
    return ___assignedTickets!;
  }

  _i4.CommentTable get __comments {
    if (___comments != null) return ___comments!;
    ___comments = _i1.createRelationTable(
      relationFieldName: '__comments',
      field: AppUser.t.id,
      foreignField: _i4.Comment.t.authorId,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i4.CommentTable(tableRelation: foreignTableRelation),
    );
    return ___comments!;
  }

  _i1.ManyRelation<_i3.TicketTable> get createdTickets {
    if (_createdTickets != null) return _createdTickets!;
    var relationTable = _i1.createRelationTable(
      relationFieldName: 'createdTickets',
      field: AppUser.t.id,
      foreignField: _i3.Ticket.t.createdById,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i3.TicketTable(tableRelation: foreignTableRelation),
    );
    _createdTickets = _i1.ManyRelation<_i3.TicketTable>(
      tableWithRelations: relationTable,
      table: _i3.TicketTable(
        tableRelation: relationTable.tableRelation!.lastRelation,
      ),
    );
    return _createdTickets!;
  }

  _i1.ManyRelation<_i3.TicketTable> get assignedTickets {
    if (_assignedTickets != null) return _assignedTickets!;
    var relationTable = _i1.createRelationTable(
      relationFieldName: 'assignedTickets',
      field: AppUser.t.id,
      foreignField: _i3.Ticket.t.assignedToId,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i3.TicketTable(tableRelation: foreignTableRelation),
    );
    _assignedTickets = _i1.ManyRelation<_i3.TicketTable>(
      tableWithRelations: relationTable,
      table: _i3.TicketTable(
        tableRelation: relationTable.tableRelation!.lastRelation,
      ),
    );
    return _assignedTickets!;
  }

  _i1.ManyRelation<_i4.CommentTable> get comments {
    if (_comments != null) return _comments!;
    var relationTable = _i1.createRelationTable(
      relationFieldName: 'comments',
      field: AppUser.t.id,
      foreignField: _i4.Comment.t.authorId,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i4.CommentTable(tableRelation: foreignTableRelation),
    );
    _comments = _i1.ManyRelation<_i4.CommentTable>(
      tableWithRelations: relationTable,
      table: _i4.CommentTable(
        tableRelation: relationTable.tableRelation!.lastRelation,
      ),
    );
    return _comments!;
  }

  @override
  List<_i1.Column> get columns => [
    id,
    email,
    fullName,
    role,
    department,
    authUserId,
    createdAt,
  ];

  @override
  _i1.Table? getRelationTable(String relationField) {
    if (relationField == 'createdTickets') {
      return __createdTickets;
    }
    if (relationField == 'assignedTickets') {
      return __assignedTickets;
    }
    if (relationField == 'comments') {
      return __comments;
    }
    return null;
  }
}

class AppUserInclude extends _i1.IncludeObject {
  AppUserInclude._({
    _i3.TicketIncludeList? createdTickets,
    _i3.TicketIncludeList? assignedTickets,
    _i4.CommentIncludeList? comments,
  }) {
    _createdTickets = createdTickets;
    _assignedTickets = assignedTickets;
    _comments = comments;
  }

  _i3.TicketIncludeList? _createdTickets;

  _i3.TicketIncludeList? _assignedTickets;

  _i4.CommentIncludeList? _comments;

  @override
  Map<String, _i1.Include?> get includes => {
    'createdTickets': _createdTickets,
    'assignedTickets': _assignedTickets,
    'comments': _comments,
  };

  @override
  _i1.Table<int?> get table => AppUser.t;
}

class AppUserIncludeList extends _i1.IncludeList {
  AppUserIncludeList._({
    _i1.WhereExpressionBuilder<AppUserTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(AppUser.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => AppUser.t;
}

class AppUserRepository {
  const AppUserRepository._();

  final attach = const AppUserAttachRepository._();

  final attachRow = const AppUserAttachRowRepository._();

  final detach = const AppUserDetachRepository._();

  final detachRow = const AppUserDetachRowRepository._();

  /// Returns a list of [AppUser]s matching the given query parameters.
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
  Future<List<AppUser>> find(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<AppUserTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<AppUserTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<AppUserTable>? orderByList,
    _i1.Transaction? transaction,
    AppUserInclude? include,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<AppUser>(
      where: where?.call(AppUser.t),
      orderBy: orderBy?.call(AppUser.t),
      orderByList: orderByList?.call(AppUser.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [AppUser] matching the given query parameters.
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
  Future<AppUser?> findFirstRow(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<AppUserTable>? where,
    int? offset,
    _i1.OrderByBuilder<AppUserTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<AppUserTable>? orderByList,
    _i1.Transaction? transaction,
    AppUserInclude? include,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<AppUser>(
      where: where?.call(AppUser.t),
      orderBy: orderBy?.call(AppUser.t),
      orderByList: orderByList?.call(AppUser.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [AppUser] by its [id] or null if no such row exists.
  Future<AppUser?> findById(
    _i1.DatabaseSession session,
    int id, {
    _i1.Transaction? transaction,
    AppUserInclude? include,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<AppUser>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [AppUser]s in the list and returns the inserted rows.
  ///
  /// The returned [AppUser]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<AppUser>> insert(
    _i1.DatabaseSession session,
    List<AppUser> rows, {
    _i1.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<AppUser>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [AppUser] and returns the inserted row.
  ///
  /// The returned [AppUser] will have its `id` field set.
  Future<AppUser> insertRow(
    _i1.DatabaseSession session,
    AppUser row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<AppUser>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [AppUser]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<AppUser>> update(
    _i1.DatabaseSession session,
    List<AppUser> rows, {
    _i1.ColumnSelections<AppUserTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<AppUser>(
      rows,
      columns: columns?.call(AppUser.t),
      transaction: transaction,
    );
  }

  /// Updates a single [AppUser]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<AppUser> updateRow(
    _i1.DatabaseSession session,
    AppUser row, {
    _i1.ColumnSelections<AppUserTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<AppUser>(
      row,
      columns: columns?.call(AppUser.t),
      transaction: transaction,
    );
  }

  /// Updates a single [AppUser] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<AppUser?> updateById(
    _i1.DatabaseSession session,
    int id, {
    required _i1.ColumnValueListBuilder<AppUserUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<AppUser>(
      id,
      columnValues: columnValues(AppUser.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [AppUser]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<AppUser>> updateWhere(
    _i1.DatabaseSession session, {
    required _i1.ColumnValueListBuilder<AppUserUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<AppUserTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<AppUserTable>? orderBy,
    _i1.OrderByListBuilder<AppUserTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<AppUser>(
      columnValues: columnValues(AppUser.t.updateTable),
      where: where(AppUser.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(AppUser.t),
      orderByList: orderByList?.call(AppUser.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [AppUser]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<AppUser>> delete(
    _i1.DatabaseSession session,
    List<AppUser> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<AppUser>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [AppUser].
  Future<AppUser> deleteRow(
    _i1.DatabaseSession session,
    AppUser row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<AppUser>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<AppUser>> deleteWhere(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<AppUserTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<AppUser>(
      where: where(AppUser.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<AppUserTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<AppUser>(
      where: where?.call(AppUser.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [AppUser] rows matching the [where] expression.
  Future<void> lockRows(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<AppUserTable> where,
    required _i1.LockMode lockMode,
    required _i1.Transaction transaction,
    _i1.LockBehavior lockBehavior = _i1.LockBehavior.wait,
  }) async {
    return session.db.lockRows<AppUser>(
      where: where(AppUser.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class AppUserAttachRepository {
  const AppUserAttachRepository._();

  /// Creates a relation between this [AppUser] and the given [Ticket]s
  /// by setting each [Ticket]'s foreign key `createdById` to refer to this [AppUser].
  Future<void> createdTickets(
    _i1.DatabaseSession session,
    AppUser appUser,
    List<_i3.Ticket> ticket, {
    _i1.Transaction? transaction,
  }) async {
    if (ticket.any((e) => e.id == null)) {
      throw ArgumentError.notNull('ticket.id');
    }
    if (appUser.id == null) {
      throw ArgumentError.notNull('appUser.id');
    }

    var $ticket = ticket
        .map((e) => e.copyWith(createdById: appUser.id))
        .toList();
    await session.db.update<_i3.Ticket>(
      $ticket,
      columns: [_i3.Ticket.t.createdById],
      transaction: transaction,
    );
  }

  /// Creates a relation between this [AppUser] and the given [Ticket]s
  /// by setting each [Ticket]'s foreign key `assignedToId` to refer to this [AppUser].
  Future<void> assignedTickets(
    _i1.DatabaseSession session,
    AppUser appUser,
    List<_i3.Ticket> ticket, {
    _i1.Transaction? transaction,
  }) async {
    if (ticket.any((e) => e.id == null)) {
      throw ArgumentError.notNull('ticket.id');
    }
    if (appUser.id == null) {
      throw ArgumentError.notNull('appUser.id');
    }

    var $ticket = ticket
        .map((e) => e.copyWith(assignedToId: appUser.id))
        .toList();
    await session.db.update<_i3.Ticket>(
      $ticket,
      columns: [_i3.Ticket.t.assignedToId],
      transaction: transaction,
    );
  }

  /// Creates a relation between this [AppUser] and the given [Comment]s
  /// by setting each [Comment]'s foreign key `authorId` to refer to this [AppUser].
  Future<void> comments(
    _i1.DatabaseSession session,
    AppUser appUser,
    List<_i4.Comment> comment, {
    _i1.Transaction? transaction,
  }) async {
    if (comment.any((e) => e.id == null)) {
      throw ArgumentError.notNull('comment.id');
    }
    if (appUser.id == null) {
      throw ArgumentError.notNull('appUser.id');
    }

    var $comment = comment
        .map((e) => e.copyWith(authorId: appUser.id))
        .toList();
    await session.db.update<_i4.Comment>(
      $comment,
      columns: [_i4.Comment.t.authorId],
      transaction: transaction,
    );
  }
}

class AppUserAttachRowRepository {
  const AppUserAttachRowRepository._();

  /// Creates a relation between this [AppUser] and the given [Ticket]
  /// by setting the [Ticket]'s foreign key `createdById` to refer to this [AppUser].
  Future<void> createdTickets(
    _i1.DatabaseSession session,
    AppUser appUser,
    _i3.Ticket ticket, {
    _i1.Transaction? transaction,
  }) async {
    if (ticket.id == null) {
      throw ArgumentError.notNull('ticket.id');
    }
    if (appUser.id == null) {
      throw ArgumentError.notNull('appUser.id');
    }

    var $ticket = ticket.copyWith(createdById: appUser.id);
    await session.db.updateRow<_i3.Ticket>(
      $ticket,
      columns: [_i3.Ticket.t.createdById],
      transaction: transaction,
    );
  }

  /// Creates a relation between this [AppUser] and the given [Ticket]
  /// by setting the [Ticket]'s foreign key `assignedToId` to refer to this [AppUser].
  Future<void> assignedTickets(
    _i1.DatabaseSession session,
    AppUser appUser,
    _i3.Ticket ticket, {
    _i1.Transaction? transaction,
  }) async {
    if (ticket.id == null) {
      throw ArgumentError.notNull('ticket.id');
    }
    if (appUser.id == null) {
      throw ArgumentError.notNull('appUser.id');
    }

    var $ticket = ticket.copyWith(assignedToId: appUser.id);
    await session.db.updateRow<_i3.Ticket>(
      $ticket,
      columns: [_i3.Ticket.t.assignedToId],
      transaction: transaction,
    );
  }

  /// Creates a relation between this [AppUser] and the given [Comment]
  /// by setting the [Comment]'s foreign key `authorId` to refer to this [AppUser].
  Future<void> comments(
    _i1.DatabaseSession session,
    AppUser appUser,
    _i4.Comment comment, {
    _i1.Transaction? transaction,
  }) async {
    if (comment.id == null) {
      throw ArgumentError.notNull('comment.id');
    }
    if (appUser.id == null) {
      throw ArgumentError.notNull('appUser.id');
    }

    var $comment = comment.copyWith(authorId: appUser.id);
    await session.db.updateRow<_i4.Comment>(
      $comment,
      columns: [_i4.Comment.t.authorId],
      transaction: transaction,
    );
  }
}

class AppUserDetachRepository {
  const AppUserDetachRepository._();

  /// Detaches the relation between this [AppUser] and the given [Ticket]
  /// by setting the [Ticket]'s foreign key `createdById` to `null`.
  ///
  /// This removes the association between the two models without deleting
  /// the related record.
  Future<void> createdTickets(
    _i1.DatabaseSession session,
    List<_i3.Ticket> ticket, {
    _i1.Transaction? transaction,
  }) async {
    if (ticket.any((e) => e.id == null)) {
      throw ArgumentError.notNull('ticket.id');
    }

    var $ticket = ticket.map((e) => e.copyWith(createdById: null)).toList();
    await session.db.update<_i3.Ticket>(
      $ticket,
      columns: [_i3.Ticket.t.createdById],
      transaction: transaction,
    );
  }

  /// Detaches the relation between this [AppUser] and the given [Ticket]
  /// by setting the [Ticket]'s foreign key `assignedToId` to `null`.
  ///
  /// This removes the association between the two models without deleting
  /// the related record.
  Future<void> assignedTickets(
    _i1.DatabaseSession session,
    List<_i3.Ticket> ticket, {
    _i1.Transaction? transaction,
  }) async {
    if (ticket.any((e) => e.id == null)) {
      throw ArgumentError.notNull('ticket.id');
    }

    var $ticket = ticket.map((e) => e.copyWith(assignedToId: null)).toList();
    await session.db.update<_i3.Ticket>(
      $ticket,
      columns: [_i3.Ticket.t.assignedToId],
      transaction: transaction,
    );
  }

  /// Detaches the relation between this [AppUser] and the given [Comment]
  /// by setting the [Comment]'s foreign key `authorId` to `null`.
  ///
  /// This removes the association between the two models without deleting
  /// the related record.
  Future<void> comments(
    _i1.DatabaseSession session,
    List<_i4.Comment> comment, {
    _i1.Transaction? transaction,
  }) async {
    if (comment.any((e) => e.id == null)) {
      throw ArgumentError.notNull('comment.id');
    }

    var $comment = comment.map((e) => e.copyWith(authorId: null)).toList();
    await session.db.update<_i4.Comment>(
      $comment,
      columns: [_i4.Comment.t.authorId],
      transaction: transaction,
    );
  }
}

class AppUserDetachRowRepository {
  const AppUserDetachRowRepository._();

  /// Detaches the relation between this [AppUser] and the given [Ticket]
  /// by setting the [Ticket]'s foreign key `createdById` to `null`.
  ///
  /// This removes the association between the two models without deleting
  /// the related record.
  Future<void> createdTickets(
    _i1.DatabaseSession session,
    _i3.Ticket ticket, {
    _i1.Transaction? transaction,
  }) async {
    if (ticket.id == null) {
      throw ArgumentError.notNull('ticket.id');
    }

    var $ticket = ticket.copyWith(createdById: null);
    await session.db.updateRow<_i3.Ticket>(
      $ticket,
      columns: [_i3.Ticket.t.createdById],
      transaction: transaction,
    );
  }

  /// Detaches the relation between this [AppUser] and the given [Ticket]
  /// by setting the [Ticket]'s foreign key `assignedToId` to `null`.
  ///
  /// This removes the association between the two models without deleting
  /// the related record.
  Future<void> assignedTickets(
    _i1.DatabaseSession session,
    _i3.Ticket ticket, {
    _i1.Transaction? transaction,
  }) async {
    if (ticket.id == null) {
      throw ArgumentError.notNull('ticket.id');
    }

    var $ticket = ticket.copyWith(assignedToId: null);
    await session.db.updateRow<_i3.Ticket>(
      $ticket,
      columns: [_i3.Ticket.t.assignedToId],
      transaction: transaction,
    );
  }

  /// Detaches the relation between this [AppUser] and the given [Comment]
  /// by setting the [Comment]'s foreign key `authorId` to `null`.
  ///
  /// This removes the association between the two models without deleting
  /// the related record.
  Future<void> comments(
    _i1.DatabaseSession session,
    _i4.Comment comment, {
    _i1.Transaction? transaction,
  }) async {
    if (comment.id == null) {
      throw ArgumentError.notNull('comment.id');
    }

    var $comment = comment.copyWith(authorId: null);
    await session.db.updateRow<_i4.Comment>(
      $comment,
      columns: [_i4.Comment.t.authorId],
      transaction: transaction,
    );
  }
}
