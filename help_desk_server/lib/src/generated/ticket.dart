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
import 'enums/ticket_status.dart' as _i2;
import 'enums/ticket_priority.dart' as _i3;
import 'enums/ticket_category.dart' as _i4;
import 'app_user.dart' as _i5;
import 'comment.dart' as _i6;
import 'ticket_tag.dart' as _i7;
import 'package:help_desk_server/src/generated/protocol.dart' as _i8;

/// Ticket d'incident déclaré par un employé.
abstract class Ticket implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  Ticket._({
    this.id,
    required this.title,
    required this.description,
    _i2.TicketStatus? status,
    _i3.TicketPriority? priority,
    _i4.TicketCategory? category,
    required this.createdById,
    this.createdBy,
    this.assignedToId,
    this.assignedTo,
    this.comments,
    this.ticketTags,
    DateTime? createdAt,
    DateTime? updatedAt,
    this.resolvedAt,
  }) : status = status ?? _i2.TicketStatus.open,
       priority = priority ?? _i3.TicketPriority.medium,
       category = category ?? _i4.TicketCategory.other,
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  factory Ticket({
    int? id,
    required String title,
    required String description,
    _i2.TicketStatus? status,
    _i3.TicketPriority? priority,
    _i4.TicketCategory? category,
    required int createdById,
    _i5.AppUser? createdBy,
    int? assignedToId,
    _i5.AppUser? assignedTo,
    List<_i6.Comment>? comments,
    List<_i7.TicketTag>? ticketTags,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? resolvedAt,
  }) = _TicketImpl;

  factory Ticket.fromJson(Map<String, dynamic> jsonSerialization) {
    return Ticket(
      id: jsonSerialization['id'] as int?,
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String,
      status: jsonSerialization['status'] == null
          ? null
          : _i2.TicketStatus.fromJson((jsonSerialization['status'] as String)),
      priority: jsonSerialization['priority'] == null
          ? null
          : _i3.TicketPriority.fromJson(
              (jsonSerialization['priority'] as String),
            ),
      category: jsonSerialization['category'] == null
          ? null
          : _i4.TicketCategory.fromJson(
              (jsonSerialization['category'] as String),
            ),
      createdById: jsonSerialization['createdById'] as int,
      createdBy: jsonSerialization['createdBy'] == null
          ? null
          : _i8.Protocol().deserialize<_i5.AppUser>(
              jsonSerialization['createdBy'],
            ),
      assignedToId: jsonSerialization['assignedToId'] as int?,
      assignedTo: jsonSerialization['assignedTo'] == null
          ? null
          : _i8.Protocol().deserialize<_i5.AppUser>(
              jsonSerialization['assignedTo'],
            ),
      comments: jsonSerialization['comments'] == null
          ? null
          : _i8.Protocol().deserialize<List<_i6.Comment>>(
              jsonSerialization['comments'],
            ),
      ticketTags: jsonSerialization['ticketTags'] == null
          ? null
          : _i8.Protocol().deserialize<List<_i7.TicketTag>>(
              jsonSerialization['ticketTags'],
            ),
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
      updatedAt: jsonSerialization['updatedAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['updatedAt']),
      resolvedAt: jsonSerialization['resolvedAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['resolvedAt']),
    );
  }

  static final t = TicketTable();

  static const db = TicketRepository._();

  @override
  int? id;

  String title;

  String description;

  _i2.TicketStatus status;

  _i3.TicketPriority priority;

  _i4.TicketCategory category;

  int createdById;

  _i5.AppUser? createdBy;

  int? assignedToId;

  /// Technicien assigné (null tant que le ticket n'est pas pris en charge).
  _i5.AppUser? assignedTo;

  List<_i6.Comment>? comments;

  /// Liaison N:M vers les étiquettes (Module 2 — relation avancée).
  List<_i7.TicketTag>? ticketTags;

  DateTime createdAt;

  DateTime updatedAt;

  DateTime? resolvedAt;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [Ticket]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Ticket copyWith({
    int? id,
    String? title,
    String? description,
    _i2.TicketStatus? status,
    _i3.TicketPriority? priority,
    _i4.TicketCategory? category,
    int? createdById,
    _i5.AppUser? createdBy,
    int? assignedToId,
    _i5.AppUser? assignedTo,
    List<_i6.Comment>? comments,
    List<_i7.TicketTag>? ticketTags,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? resolvedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Ticket',
      if (id != null) 'id': id,
      'title': title,
      'description': description,
      'status': status.toJson(),
      'priority': priority.toJson(),
      'category': category.toJson(),
      'createdById': createdById,
      if (createdBy != null) 'createdBy': createdBy?.toJson(),
      if (assignedToId != null) 'assignedToId': assignedToId,
      if (assignedTo != null) 'assignedTo': assignedTo?.toJson(),
      if (comments != null)
        'comments': comments?.toJson(valueToJson: (v) => v.toJson()),
      if (ticketTags != null)
        'ticketTags': ticketTags?.toJson(valueToJson: (v) => v.toJson()),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
      if (resolvedAt != null) 'resolvedAt': resolvedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Ticket',
      if (id != null) 'id': id,
      'title': title,
      'description': description,
      'status': status.toJson(),
      'priority': priority.toJson(),
      'category': category.toJson(),
      'createdById': createdById,
      if (createdBy != null) 'createdBy': createdBy?.toJsonForProtocol(),
      if (assignedToId != null) 'assignedToId': assignedToId,
      if (assignedTo != null) 'assignedTo': assignedTo?.toJsonForProtocol(),
      if (comments != null)
        'comments': comments?.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      if (ticketTags != null)
        'ticketTags': ticketTags?.toJson(
          valueToJson: (v) => v.toJsonForProtocol(),
        ),
      'createdAt': createdAt.toJson(),
      'updatedAt': updatedAt.toJson(),
      if (resolvedAt != null) 'resolvedAt': resolvedAt?.toJson(),
    };
  }

  static TicketInclude include({
    _i5.AppUserInclude? createdBy,
    _i5.AppUserInclude? assignedTo,
    _i6.CommentIncludeList? comments,
    _i7.TicketTagIncludeList? ticketTags,
  }) {
    return TicketInclude._(
      createdBy: createdBy,
      assignedTo: assignedTo,
      comments: comments,
      ticketTags: ticketTags,
    );
  }

  static TicketIncludeList includeList({
    _i1.WhereExpressionBuilder<TicketTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<TicketTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<TicketTable>? orderByList,
    TicketInclude? include,
  }) {
    return TicketIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Ticket.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(Ticket.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _TicketImpl extends Ticket {
  _TicketImpl({
    int? id,
    required String title,
    required String description,
    _i2.TicketStatus? status,
    _i3.TicketPriority? priority,
    _i4.TicketCategory? category,
    required int createdById,
    _i5.AppUser? createdBy,
    int? assignedToId,
    _i5.AppUser? assignedTo,
    List<_i6.Comment>? comments,
    List<_i7.TicketTag>? ticketTags,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? resolvedAt,
  }) : super._(
         id: id,
         title: title,
         description: description,
         status: status,
         priority: priority,
         category: category,
         createdById: createdById,
         createdBy: createdBy,
         assignedToId: assignedToId,
         assignedTo: assignedTo,
         comments: comments,
         ticketTags: ticketTags,
         createdAt: createdAt,
         updatedAt: updatedAt,
         resolvedAt: resolvedAt,
       );

  /// Returns a shallow copy of this [Ticket]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Ticket copyWith({
    Object? id = _Undefined,
    String? title,
    String? description,
    _i2.TicketStatus? status,
    _i3.TicketPriority? priority,
    _i4.TicketCategory? category,
    int? createdById,
    Object? createdBy = _Undefined,
    Object? assignedToId = _Undefined,
    Object? assignedTo = _Undefined,
    Object? comments = _Undefined,
    Object? ticketTags = _Undefined,
    DateTime? createdAt,
    DateTime? updatedAt,
    Object? resolvedAt = _Undefined,
  }) {
    return Ticket(
      id: id is int? ? id : this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      status: status ?? this.status,
      priority: priority ?? this.priority,
      category: category ?? this.category,
      createdById: createdById ?? this.createdById,
      createdBy: createdBy is _i5.AppUser?
          ? createdBy
          : this.createdBy?.copyWith(),
      assignedToId: assignedToId is int? ? assignedToId : this.assignedToId,
      assignedTo: assignedTo is _i5.AppUser?
          ? assignedTo
          : this.assignedTo?.copyWith(),
      comments: comments is List<_i6.Comment>?
          ? comments
          : this.comments?.map((e0) => e0.copyWith()).toList(),
      ticketTags: ticketTags is List<_i7.TicketTag>?
          ? ticketTags
          : this.ticketTags?.map((e0) => e0.copyWith()).toList(),
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      resolvedAt: resolvedAt is DateTime? ? resolvedAt : this.resolvedAt,
    );
  }
}

class TicketUpdateTable extends _i1.UpdateTable<TicketTable> {
  TicketUpdateTable(super.table);

  _i1.ColumnValue<String, String> title(String value) => _i1.ColumnValue(
    table.title,
    value,
  );

  _i1.ColumnValue<String, String> description(String value) => _i1.ColumnValue(
    table.description,
    value,
  );

  _i1.ColumnValue<_i2.TicketStatus, _i2.TicketStatus> status(
    _i2.TicketStatus value,
  ) => _i1.ColumnValue(
    table.status,
    value,
  );

  _i1.ColumnValue<_i3.TicketPriority, _i3.TicketPriority> priority(
    _i3.TicketPriority value,
  ) => _i1.ColumnValue(
    table.priority,
    value,
  );

  _i1.ColumnValue<_i4.TicketCategory, _i4.TicketCategory> category(
    _i4.TicketCategory value,
  ) => _i1.ColumnValue(
    table.category,
    value,
  );

  _i1.ColumnValue<int, int> createdById(int value) => _i1.ColumnValue(
    table.createdById,
    value,
  );

  _i1.ColumnValue<int, int> assignedToId(int? value) => _i1.ColumnValue(
    table.assignedToId,
    value,
  );

  _i1.ColumnValue<DateTime, DateTime> createdAt(DateTime value) =>
      _i1.ColumnValue(
        table.createdAt,
        value,
      );

  _i1.ColumnValue<DateTime, DateTime> updatedAt(DateTime value) =>
      _i1.ColumnValue(
        table.updatedAt,
        value,
      );

  _i1.ColumnValue<DateTime, DateTime> resolvedAt(DateTime? value) =>
      _i1.ColumnValue(
        table.resolvedAt,
        value,
      );
}

class TicketTable extends _i1.Table<int?> {
  TicketTable({super.tableRelation}) : super(tableName: 'ticket') {
    updateTable = TicketUpdateTable(this);
    title = _i1.ColumnString(
      'title',
      this,
    );
    description = _i1.ColumnString(
      'description',
      this,
    );
    status = _i1.ColumnEnum(
      'status',
      this,
      _i1.EnumSerialization.byName,
      hasDefault: true,
    );
    priority = _i1.ColumnEnum(
      'priority',
      this,
      _i1.EnumSerialization.byName,
      hasDefault: true,
    );
    category = _i1.ColumnEnum(
      'category',
      this,
      _i1.EnumSerialization.byName,
      hasDefault: true,
    );
    createdById = _i1.ColumnInt(
      'createdById',
      this,
    );
    assignedToId = _i1.ColumnInt(
      'assignedToId',
      this,
    );
    createdAt = _i1.ColumnDateTime(
      'createdAt',
      this,
      hasDefault: true,
    );
    updatedAt = _i1.ColumnDateTime(
      'updatedAt',
      this,
      hasDefault: true,
    );
    resolvedAt = _i1.ColumnDateTime(
      'resolvedAt',
      this,
    );
  }

  late final TicketUpdateTable updateTable;

  late final _i1.ColumnString title;

  late final _i1.ColumnString description;

  late final _i1.ColumnEnum<_i2.TicketStatus> status;

  late final _i1.ColumnEnum<_i3.TicketPriority> priority;

  late final _i1.ColumnEnum<_i4.TicketCategory> category;

  late final _i1.ColumnInt createdById;

  _i5.AppUserTable? _createdBy;

  late final _i1.ColumnInt assignedToId;

  /// Technicien assigné (null tant que le ticket n'est pas pris en charge).
  _i5.AppUserTable? _assignedTo;

  _i6.CommentTable? ___comments;

  _i1.ManyRelation<_i6.CommentTable>? _comments;

  /// Liaison N:M vers les étiquettes (Module 2 — relation avancée).
  _i7.TicketTagTable? ___ticketTags;

  /// Liaison N:M vers les étiquettes (Module 2 — relation avancée).
  _i1.ManyRelation<_i7.TicketTagTable>? _ticketTags;

  late final _i1.ColumnDateTime createdAt;

  late final _i1.ColumnDateTime updatedAt;

  late final _i1.ColumnDateTime resolvedAt;

  _i5.AppUserTable get createdBy {
    if (_createdBy != null) return _createdBy!;
    _createdBy = _i1.createRelationTable(
      relationFieldName: 'createdBy',
      field: Ticket.t.createdById,
      foreignField: _i5.AppUser.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i5.AppUserTable(tableRelation: foreignTableRelation),
    );
    return _createdBy!;
  }

  _i5.AppUserTable get assignedTo {
    if (_assignedTo != null) return _assignedTo!;
    _assignedTo = _i1.createRelationTable(
      relationFieldName: 'assignedTo',
      field: Ticket.t.assignedToId,
      foreignField: _i5.AppUser.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i5.AppUserTable(tableRelation: foreignTableRelation),
    );
    return _assignedTo!;
  }

  _i6.CommentTable get __comments {
    if (___comments != null) return ___comments!;
    ___comments = _i1.createRelationTable(
      relationFieldName: '__comments',
      field: Ticket.t.id,
      foreignField: _i6.Comment.t.ticketId,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i6.CommentTable(tableRelation: foreignTableRelation),
    );
    return ___comments!;
  }

  _i7.TicketTagTable get __ticketTags {
    if (___ticketTags != null) return ___ticketTags!;
    ___ticketTags = _i1.createRelationTable(
      relationFieldName: '__ticketTags',
      field: Ticket.t.id,
      foreignField: _i7.TicketTag.t.ticketId,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i7.TicketTagTable(tableRelation: foreignTableRelation),
    );
    return ___ticketTags!;
  }

  _i1.ManyRelation<_i6.CommentTable> get comments {
    if (_comments != null) return _comments!;
    var relationTable = _i1.createRelationTable(
      relationFieldName: 'comments',
      field: Ticket.t.id,
      foreignField: _i6.Comment.t.ticketId,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i6.CommentTable(tableRelation: foreignTableRelation),
    );
    _comments = _i1.ManyRelation<_i6.CommentTable>(
      tableWithRelations: relationTable,
      table: _i6.CommentTable(
        tableRelation: relationTable.tableRelation!.lastRelation,
      ),
    );
    return _comments!;
  }

  _i1.ManyRelation<_i7.TicketTagTable> get ticketTags {
    if (_ticketTags != null) return _ticketTags!;
    var relationTable = _i1.createRelationTable(
      relationFieldName: 'ticketTags',
      field: Ticket.t.id,
      foreignField: _i7.TicketTag.t.ticketId,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i7.TicketTagTable(tableRelation: foreignTableRelation),
    );
    _ticketTags = _i1.ManyRelation<_i7.TicketTagTable>(
      tableWithRelations: relationTable,
      table: _i7.TicketTagTable(
        tableRelation: relationTable.tableRelation!.lastRelation,
      ),
    );
    return _ticketTags!;
  }

  @override
  List<_i1.Column> get columns => [
    id,
    title,
    description,
    status,
    priority,
    category,
    createdById,
    assignedToId,
    createdAt,
    updatedAt,
    resolvedAt,
  ];

  @override
  _i1.Table? getRelationTable(String relationField) {
    if (relationField == 'createdBy') {
      return createdBy;
    }
    if (relationField == 'assignedTo') {
      return assignedTo;
    }
    if (relationField == 'comments') {
      return __comments;
    }
    if (relationField == 'ticketTags') {
      return __ticketTags;
    }
    return null;
  }
}

class TicketInclude extends _i1.IncludeObject {
  TicketInclude._({
    _i5.AppUserInclude? createdBy,
    _i5.AppUserInclude? assignedTo,
    _i6.CommentIncludeList? comments,
    _i7.TicketTagIncludeList? ticketTags,
  }) {
    _createdBy = createdBy;
    _assignedTo = assignedTo;
    _comments = comments;
    _ticketTags = ticketTags;
  }

  _i5.AppUserInclude? _createdBy;

  _i5.AppUserInclude? _assignedTo;

  _i6.CommentIncludeList? _comments;

  _i7.TicketTagIncludeList? _ticketTags;

  @override
  Map<String, _i1.Include?> get includes => {
    'createdBy': _createdBy,
    'assignedTo': _assignedTo,
    'comments': _comments,
    'ticketTags': _ticketTags,
  };

  @override
  _i1.Table<int?> get table => Ticket.t;
}

class TicketIncludeList extends _i1.IncludeList {
  TicketIncludeList._({
    _i1.WhereExpressionBuilder<TicketTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(Ticket.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => Ticket.t;
}

class TicketRepository {
  const TicketRepository._();

  final attach = const TicketAttachRepository._();

  final attachRow = const TicketAttachRowRepository._();

  final detach = const TicketDetachRepository._();

  final detachRow = const TicketDetachRowRepository._();

  /// Returns a list of [Ticket]s matching the given query parameters.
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
  Future<List<Ticket>> find(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<TicketTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<TicketTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<TicketTable>? orderByList,
    _i1.Transaction? transaction,
    TicketInclude? include,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<Ticket>(
      where: where?.call(Ticket.t),
      orderBy: orderBy?.call(Ticket.t),
      orderByList: orderByList?.call(Ticket.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [Ticket] matching the given query parameters.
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
  Future<Ticket?> findFirstRow(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<TicketTable>? where,
    int? offset,
    _i1.OrderByBuilder<TicketTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<TicketTable>? orderByList,
    _i1.Transaction? transaction,
    TicketInclude? include,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<Ticket>(
      where: where?.call(Ticket.t),
      orderBy: orderBy?.call(Ticket.t),
      orderByList: orderByList?.call(Ticket.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [Ticket] by its [id] or null if no such row exists.
  Future<Ticket?> findById(
    _i1.DatabaseSession session,
    int id, {
    _i1.Transaction? transaction,
    TicketInclude? include,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<Ticket>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [Ticket]s in the list and returns the inserted rows.
  ///
  /// The returned [Ticket]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<Ticket>> insert(
    _i1.DatabaseSession session,
    List<Ticket> rows, {
    _i1.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<Ticket>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [Ticket] and returns the inserted row.
  ///
  /// The returned [Ticket] will have its `id` field set.
  Future<Ticket> insertRow(
    _i1.DatabaseSession session,
    Ticket row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<Ticket>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [Ticket]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<Ticket>> update(
    _i1.DatabaseSession session,
    List<Ticket> rows, {
    _i1.ColumnSelections<TicketTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<Ticket>(
      rows,
      columns: columns?.call(Ticket.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Ticket]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<Ticket> updateRow(
    _i1.DatabaseSession session,
    Ticket row, {
    _i1.ColumnSelections<TicketTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<Ticket>(
      row,
      columns: columns?.call(Ticket.t),
      transaction: transaction,
    );
  }

  /// Updates a single [Ticket] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<Ticket?> updateById(
    _i1.DatabaseSession session,
    int id, {
    required _i1.ColumnValueListBuilder<TicketUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<Ticket>(
      id,
      columnValues: columnValues(Ticket.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [Ticket]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<Ticket>> updateWhere(
    _i1.DatabaseSession session, {
    required _i1.ColumnValueListBuilder<TicketUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<TicketTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<TicketTable>? orderBy,
    _i1.OrderByListBuilder<TicketTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<Ticket>(
      columnValues: columnValues(Ticket.t.updateTable),
      where: where(Ticket.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(Ticket.t),
      orderByList: orderByList?.call(Ticket.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [Ticket]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<Ticket>> delete(
    _i1.DatabaseSession session,
    List<Ticket> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<Ticket>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [Ticket].
  Future<Ticket> deleteRow(
    _i1.DatabaseSession session,
    Ticket row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<Ticket>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<Ticket>> deleteWhere(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<TicketTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<Ticket>(
      where: where(Ticket.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<TicketTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<Ticket>(
      where: where?.call(Ticket.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [Ticket] rows matching the [where] expression.
  Future<void> lockRows(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<TicketTable> where,
    required _i1.LockMode lockMode,
    required _i1.Transaction transaction,
    _i1.LockBehavior lockBehavior = _i1.LockBehavior.wait,
  }) async {
    return session.db.lockRows<Ticket>(
      where: where(Ticket.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class TicketAttachRepository {
  const TicketAttachRepository._();

  /// Creates a relation between this [Ticket] and the given [Comment]s
  /// by setting each [Comment]'s foreign key `ticketId` to refer to this [Ticket].
  Future<void> comments(
    _i1.DatabaseSession session,
    Ticket ticket,
    List<_i6.Comment> comment, {
    _i1.Transaction? transaction,
  }) async {
    if (comment.any((e) => e.id == null)) {
      throw ArgumentError.notNull('comment.id');
    }
    if (ticket.id == null) {
      throw ArgumentError.notNull('ticket.id');
    }

    var $comment = comment.map((e) => e.copyWith(ticketId: ticket.id)).toList();
    await session.db.update<_i6.Comment>(
      $comment,
      columns: [_i6.Comment.t.ticketId],
      transaction: transaction,
    );
  }

  /// Creates a relation between this [Ticket] and the given [TicketTag]s
  /// by setting each [TicketTag]'s foreign key `ticketId` to refer to this [Ticket].
  Future<void> ticketTags(
    _i1.DatabaseSession session,
    Ticket ticket,
    List<_i7.TicketTag> ticketTag, {
    _i1.Transaction? transaction,
  }) async {
    if (ticketTag.any((e) => e.id == null)) {
      throw ArgumentError.notNull('ticketTag.id');
    }
    if (ticket.id == null) {
      throw ArgumentError.notNull('ticket.id');
    }

    var $ticketTag = ticketTag
        .map((e) => e.copyWith(ticketId: ticket.id))
        .toList();
    await session.db.update<_i7.TicketTag>(
      $ticketTag,
      columns: [_i7.TicketTag.t.ticketId],
      transaction: transaction,
    );
  }
}

class TicketAttachRowRepository {
  const TicketAttachRowRepository._();

  /// Creates a relation between the given [Ticket] and [AppUser]
  /// by setting the [Ticket]'s foreign key `createdById` to refer to the [AppUser].
  Future<void> createdBy(
    _i1.DatabaseSession session,
    Ticket ticket,
    _i5.AppUser createdBy, {
    _i1.Transaction? transaction,
  }) async {
    if (ticket.id == null) {
      throw ArgumentError.notNull('ticket.id');
    }
    if (createdBy.id == null) {
      throw ArgumentError.notNull('createdBy.id');
    }

    var $ticket = ticket.copyWith(createdById: createdBy.id);
    await session.db.updateRow<Ticket>(
      $ticket,
      columns: [Ticket.t.createdById],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [Ticket] and [AppUser]
  /// by setting the [Ticket]'s foreign key `assignedToId` to refer to the [AppUser].
  Future<void> assignedTo(
    _i1.DatabaseSession session,
    Ticket ticket,
    _i5.AppUser assignedTo, {
    _i1.Transaction? transaction,
  }) async {
    if (ticket.id == null) {
      throw ArgumentError.notNull('ticket.id');
    }
    if (assignedTo.id == null) {
      throw ArgumentError.notNull('assignedTo.id');
    }

    var $ticket = ticket.copyWith(assignedToId: assignedTo.id);
    await session.db.updateRow<Ticket>(
      $ticket,
      columns: [Ticket.t.assignedToId],
      transaction: transaction,
    );
  }

  /// Creates a relation between this [Ticket] and the given [Comment]
  /// by setting the [Comment]'s foreign key `ticketId` to refer to this [Ticket].
  Future<void> comments(
    _i1.DatabaseSession session,
    Ticket ticket,
    _i6.Comment comment, {
    _i1.Transaction? transaction,
  }) async {
    if (comment.id == null) {
      throw ArgumentError.notNull('comment.id');
    }
    if (ticket.id == null) {
      throw ArgumentError.notNull('ticket.id');
    }

    var $comment = comment.copyWith(ticketId: ticket.id);
    await session.db.updateRow<_i6.Comment>(
      $comment,
      columns: [_i6.Comment.t.ticketId],
      transaction: transaction,
    );
  }

  /// Creates a relation between this [Ticket] and the given [TicketTag]
  /// by setting the [TicketTag]'s foreign key `ticketId` to refer to this [Ticket].
  Future<void> ticketTags(
    _i1.DatabaseSession session,
    Ticket ticket,
    _i7.TicketTag ticketTag, {
    _i1.Transaction? transaction,
  }) async {
    if (ticketTag.id == null) {
      throw ArgumentError.notNull('ticketTag.id');
    }
    if (ticket.id == null) {
      throw ArgumentError.notNull('ticket.id');
    }

    var $ticketTag = ticketTag.copyWith(ticketId: ticket.id);
    await session.db.updateRow<_i7.TicketTag>(
      $ticketTag,
      columns: [_i7.TicketTag.t.ticketId],
      transaction: transaction,
    );
  }
}

class TicketDetachRepository {
  const TicketDetachRepository._();

  /// Detaches the relation between this [Ticket] and the given [TicketTag]
  /// by setting the [TicketTag]'s foreign key `ticketId` to `null`.
  ///
  /// This removes the association between the two models without deleting
  /// the related record.
  Future<void> ticketTags(
    _i1.DatabaseSession session,
    List<_i7.TicketTag> ticketTag, {
    _i1.Transaction? transaction,
  }) async {
    if (ticketTag.any((e) => e.id == null)) {
      throw ArgumentError.notNull('ticketTag.id');
    }

    var $ticketTag = ticketTag.map((e) => e.copyWith(ticketId: null)).toList();
    await session.db.update<_i7.TicketTag>(
      $ticketTag,
      columns: [_i7.TicketTag.t.ticketId],
      transaction: transaction,
    );
  }
}

class TicketDetachRowRepository {
  const TicketDetachRowRepository._();

  /// Detaches the relation between this [Ticket] and the [AppUser] set in `assignedTo`
  /// by setting the [Ticket]'s foreign key `assignedToId` to `null`.
  ///
  /// This removes the association between the two models without deleting
  /// the related record.
  Future<void> assignedTo(
    _i1.DatabaseSession session,
    Ticket ticket, {
    _i1.Transaction? transaction,
  }) async {
    if (ticket.id == null) {
      throw ArgumentError.notNull('ticket.id');
    }

    var $ticket = ticket.copyWith(assignedToId: null);
    await session.db.updateRow<Ticket>(
      $ticket,
      columns: [Ticket.t.assignedToId],
      transaction: transaction,
    );
  }

  /// Detaches the relation between this [Ticket] and the given [TicketTag]
  /// by setting the [TicketTag]'s foreign key `ticketId` to `null`.
  ///
  /// This removes the association between the two models without deleting
  /// the related record.
  Future<void> ticketTags(
    _i1.DatabaseSession session,
    _i7.TicketTag ticketTag, {
    _i1.Transaction? transaction,
  }) async {
    if (ticketTag.id == null) {
      throw ArgumentError.notNull('ticketTag.id');
    }

    var $ticketTag = ticketTag.copyWith(ticketId: null);
    await session.db.updateRow<_i7.TicketTag>(
      $ticketTag,
      columns: [_i7.TicketTag.t.ticketId],
      transaction: transaction,
    );
  }
}
