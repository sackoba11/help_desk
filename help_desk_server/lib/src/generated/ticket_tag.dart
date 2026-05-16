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
import 'ticket.dart' as _i2;
import 'tag.dart' as _i3;
import 'package:help_desk_server/src/generated/protocol.dart' as _i4;

/// Table de jonction N:M entre Ticket et Tag.
abstract class TicketTag
    implements _i1.TableRow<int?>, _i1.ProtocolSerialization {
  TicketTag._({
    this.id,
    required this.ticketId,
    this.ticket,
    required this.tagId,
    this.tag,
  });

  factory TicketTag({
    int? id,
    required int ticketId,
    _i2.Ticket? ticket,
    required int tagId,
    _i3.Tag? tag,
  }) = _TicketTagImpl;

  factory TicketTag.fromJson(Map<String, dynamic> jsonSerialization) {
    return TicketTag(
      id: jsonSerialization['id'] as int?,
      ticketId: jsonSerialization['ticketId'] as int,
      ticket: jsonSerialization['ticket'] == null
          ? null
          : _i4.Protocol().deserialize<_i2.Ticket>(jsonSerialization['ticket']),
      tagId: jsonSerialization['tagId'] as int,
      tag: jsonSerialization['tag'] == null
          ? null
          : _i4.Protocol().deserialize<_i3.Tag>(jsonSerialization['tag']),
    );
  }

  static final t = TicketTagTable();

  static const db = TicketTagRepository._();

  @override
  int? id;

  int ticketId;

  _i2.Ticket? ticket;

  int tagId;

  _i3.Tag? tag;

  @override
  _i1.Table<int?> get table => t;

  /// Returns a shallow copy of this [TicketTag]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  TicketTag copyWith({
    int? id,
    int? ticketId,
    _i2.Ticket? ticket,
    int? tagId,
    _i3.Tag? tag,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TicketTag',
      if (id != null) 'id': id,
      'ticketId': ticketId,
      if (ticket != null) 'ticket': ticket?.toJson(),
      'tagId': tagId,
      if (tag != null) 'tag': tag?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TicketTag',
      if (id != null) 'id': id,
      'ticketId': ticketId,
      if (ticket != null) 'ticket': ticket?.toJsonForProtocol(),
      'tagId': tagId,
      if (tag != null) 'tag': tag?.toJsonForProtocol(),
    };
  }

  static TicketTagInclude include({
    _i2.TicketInclude? ticket,
    _i3.TagInclude? tag,
  }) {
    return TicketTagInclude._(
      ticket: ticket,
      tag: tag,
    );
  }

  static TicketTagIncludeList includeList({
    _i1.WhereExpressionBuilder<TicketTagTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<TicketTagTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<TicketTagTable>? orderByList,
    TicketTagInclude? include,
  }) {
    return TicketTagIncludeList._(
      where: where,
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(TicketTag.t),
      orderDescending: orderDescending,
      orderByList: orderByList?.call(TicketTag.t),
      include: include,
    );
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _TicketTagImpl extends TicketTag {
  _TicketTagImpl({
    int? id,
    required int ticketId,
    _i2.Ticket? ticket,
    required int tagId,
    _i3.Tag? tag,
  }) : super._(
         id: id,
         ticketId: ticketId,
         ticket: ticket,
         tagId: tagId,
         tag: tag,
       );

  /// Returns a shallow copy of this [TicketTag]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  TicketTag copyWith({
    Object? id = _Undefined,
    int? ticketId,
    Object? ticket = _Undefined,
    int? tagId,
    Object? tag = _Undefined,
  }) {
    return TicketTag(
      id: id is int? ? id : this.id,
      ticketId: ticketId ?? this.ticketId,
      ticket: ticket is _i2.Ticket? ? ticket : this.ticket?.copyWith(),
      tagId: tagId ?? this.tagId,
      tag: tag is _i3.Tag? ? tag : this.tag?.copyWith(),
    );
  }
}

class TicketTagUpdateTable extends _i1.UpdateTable<TicketTagTable> {
  TicketTagUpdateTable(super.table);

  _i1.ColumnValue<int, int> ticketId(int value) => _i1.ColumnValue(
    table.ticketId,
    value,
  );

  _i1.ColumnValue<int, int> tagId(int value) => _i1.ColumnValue(
    table.tagId,
    value,
  );
}

class TicketTagTable extends _i1.Table<int?> {
  TicketTagTable({super.tableRelation}) : super(tableName: 'ticket_tag') {
    updateTable = TicketTagUpdateTable(this);
    ticketId = _i1.ColumnInt(
      'ticketId',
      this,
    );
    tagId = _i1.ColumnInt(
      'tagId',
      this,
    );
  }

  late final TicketTagUpdateTable updateTable;

  late final _i1.ColumnInt ticketId;

  _i2.TicketTable? _ticket;

  late final _i1.ColumnInt tagId;

  _i3.TagTable? _tag;

  _i2.TicketTable get ticket {
    if (_ticket != null) return _ticket!;
    _ticket = _i1.createRelationTable(
      relationFieldName: 'ticket',
      field: TicketTag.t.ticketId,
      foreignField: _i2.Ticket.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i2.TicketTable(tableRelation: foreignTableRelation),
    );
    return _ticket!;
  }

  _i3.TagTable get tag {
    if (_tag != null) return _tag!;
    _tag = _i1.createRelationTable(
      relationFieldName: 'tag',
      field: TicketTag.t.tagId,
      foreignField: _i3.Tag.t.id,
      tableRelation: tableRelation,
      createTable: (foreignTableRelation) =>
          _i3.TagTable(tableRelation: foreignTableRelation),
    );
    return _tag!;
  }

  @override
  List<_i1.Column> get columns => [
    id,
    ticketId,
    tagId,
  ];

  @override
  _i1.Table? getRelationTable(String relationField) {
    if (relationField == 'ticket') {
      return ticket;
    }
    if (relationField == 'tag') {
      return tag;
    }
    return null;
  }
}

class TicketTagInclude extends _i1.IncludeObject {
  TicketTagInclude._({
    _i2.TicketInclude? ticket,
    _i3.TagInclude? tag,
  }) {
    _ticket = ticket;
    _tag = tag;
  }

  _i2.TicketInclude? _ticket;

  _i3.TagInclude? _tag;

  @override
  Map<String, _i1.Include?> get includes => {
    'ticket': _ticket,
    'tag': _tag,
  };

  @override
  _i1.Table<int?> get table => TicketTag.t;
}

class TicketTagIncludeList extends _i1.IncludeList {
  TicketTagIncludeList._({
    _i1.WhereExpressionBuilder<TicketTagTable>? where,
    super.limit,
    super.offset,
    super.orderBy,
    super.orderDescending,
    super.orderByList,
    super.include,
  }) {
    super.where = where?.call(TicketTag.t);
  }

  @override
  Map<String, _i1.Include?> get includes => include?.includes ?? {};

  @override
  _i1.Table<int?> get table => TicketTag.t;
}

class TicketTagRepository {
  const TicketTagRepository._();

  final attachRow = const TicketTagAttachRowRepository._();

  /// Returns a list of [TicketTag]s matching the given query parameters.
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
  Future<List<TicketTag>> find(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<TicketTagTable>? where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<TicketTagTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<TicketTagTable>? orderByList,
    _i1.Transaction? transaction,
    TicketTagInclude? include,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.find<TicketTag>(
      where: where?.call(TicketTag.t),
      orderBy: orderBy?.call(TicketTag.t),
      orderByList: orderByList?.call(TicketTag.t),
      orderDescending: orderDescending,
      limit: limit,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Returns the first matching [TicketTag] matching the given query parameters.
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
  Future<TicketTag?> findFirstRow(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<TicketTagTable>? where,
    int? offset,
    _i1.OrderByBuilder<TicketTagTable>? orderBy,
    bool orderDescending = false,
    _i1.OrderByListBuilder<TicketTagTable>? orderByList,
    _i1.Transaction? transaction,
    TicketTagInclude? include,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findFirstRow<TicketTag>(
      where: where?.call(TicketTag.t),
      orderBy: orderBy?.call(TicketTag.t),
      orderByList: orderByList?.call(TicketTag.t),
      orderDescending: orderDescending,
      offset: offset,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Finds a single [TicketTag] by its [id] or null if no such row exists.
  Future<TicketTag?> findById(
    _i1.DatabaseSession session,
    int id, {
    _i1.Transaction? transaction,
    TicketTagInclude? include,
    _i1.LockMode? lockMode,
    _i1.LockBehavior? lockBehavior,
  }) async {
    return session.db.findById<TicketTag>(
      id,
      transaction: transaction,
      include: include,
      lockMode: lockMode,
      lockBehavior: lockBehavior,
    );
  }

  /// Inserts all [TicketTag]s in the list and returns the inserted rows.
  ///
  /// The returned [TicketTag]s will have their `id` fields set.
  ///
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// insert, none of the rows will be inserted.
  ///
  /// If [ignoreConflicts] is set to `true`, rows that conflict with existing
  /// rows are silently skipped, and only the successfully inserted rows are
  /// returned.
  Future<List<TicketTag>> insert(
    _i1.DatabaseSession session,
    List<TicketTag> rows, {
    _i1.Transaction? transaction,
    bool ignoreConflicts = false,
  }) async {
    return session.db.insert<TicketTag>(
      rows,
      transaction: transaction,
      ignoreConflicts: ignoreConflicts,
    );
  }

  /// Inserts a single [TicketTag] and returns the inserted row.
  ///
  /// The returned [TicketTag] will have its `id` field set.
  Future<TicketTag> insertRow(
    _i1.DatabaseSession session,
    TicketTag row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.insertRow<TicketTag>(
      row,
      transaction: transaction,
    );
  }

  /// Updates all [TicketTag]s in the list and returns the updated rows. If
  /// [columns] is provided, only those columns will be updated. Defaults to
  /// all columns.
  /// This is an atomic operation, meaning that if one of the rows fails to
  /// update, none of the rows will be updated.
  Future<List<TicketTag>> update(
    _i1.DatabaseSession session,
    List<TicketTag> rows, {
    _i1.ColumnSelections<TicketTagTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.update<TicketTag>(
      rows,
      columns: columns?.call(TicketTag.t),
      transaction: transaction,
    );
  }

  /// Updates a single [TicketTag]. The row needs to have its id set.
  /// Optionally, a list of [columns] can be provided to only update those
  /// columns. Defaults to all columns.
  Future<TicketTag> updateRow(
    _i1.DatabaseSession session,
    TicketTag row, {
    _i1.ColumnSelections<TicketTagTable>? columns,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateRow<TicketTag>(
      row,
      columns: columns?.call(TicketTag.t),
      transaction: transaction,
    );
  }

  /// Updates a single [TicketTag] by its [id] with the specified [columnValues].
  /// Returns the updated row or null if no row with the given id exists.
  Future<TicketTag?> updateById(
    _i1.DatabaseSession session,
    int id, {
    required _i1.ColumnValueListBuilder<TicketTagUpdateTable> columnValues,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateById<TicketTag>(
      id,
      columnValues: columnValues(TicketTag.t.updateTable),
      transaction: transaction,
    );
  }

  /// Updates all [TicketTag]s matching the [where] expression with the specified [columnValues].
  /// Returns the list of updated rows.
  Future<List<TicketTag>> updateWhere(
    _i1.DatabaseSession session, {
    required _i1.ColumnValueListBuilder<TicketTagUpdateTable> columnValues,
    required _i1.WhereExpressionBuilder<TicketTagTable> where,
    int? limit,
    int? offset,
    _i1.OrderByBuilder<TicketTagTable>? orderBy,
    _i1.OrderByListBuilder<TicketTagTable>? orderByList,
    bool orderDescending = false,
    _i1.Transaction? transaction,
  }) async {
    return session.db.updateWhere<TicketTag>(
      columnValues: columnValues(TicketTag.t.updateTable),
      where: where(TicketTag.t),
      limit: limit,
      offset: offset,
      orderBy: orderBy?.call(TicketTag.t),
      orderByList: orderByList?.call(TicketTag.t),
      orderDescending: orderDescending,
      transaction: transaction,
    );
  }

  /// Deletes all [TicketTag]s in the list and returns the deleted rows.
  /// This is an atomic operation, meaning that if one of the rows fail to
  /// be deleted, none of the rows will be deleted.
  Future<List<TicketTag>> delete(
    _i1.DatabaseSession session,
    List<TicketTag> rows, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.delete<TicketTag>(
      rows,
      transaction: transaction,
    );
  }

  /// Deletes a single [TicketTag].
  Future<TicketTag> deleteRow(
    _i1.DatabaseSession session,
    TicketTag row, {
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteRow<TicketTag>(
      row,
      transaction: transaction,
    );
  }

  /// Deletes all rows matching the [where] expression.
  Future<List<TicketTag>> deleteWhere(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<TicketTagTable> where,
    _i1.Transaction? transaction,
  }) async {
    return session.db.deleteWhere<TicketTag>(
      where: where(TicketTag.t),
      transaction: transaction,
    );
  }

  /// Counts the number of rows matching the [where] expression. If omitted,
  /// will return the count of all rows in the table.
  Future<int> count(
    _i1.DatabaseSession session, {
    _i1.WhereExpressionBuilder<TicketTagTable>? where,
    int? limit,
    _i1.Transaction? transaction,
  }) async {
    return session.db.count<TicketTag>(
      where: where?.call(TicketTag.t),
      limit: limit,
      transaction: transaction,
    );
  }

  /// Acquires row-level locks on [TicketTag] rows matching the [where] expression.
  Future<void> lockRows(
    _i1.DatabaseSession session, {
    required _i1.WhereExpressionBuilder<TicketTagTable> where,
    required _i1.LockMode lockMode,
    required _i1.Transaction transaction,
    _i1.LockBehavior lockBehavior = _i1.LockBehavior.wait,
  }) async {
    return session.db.lockRows<TicketTag>(
      where: where(TicketTag.t),
      lockMode: lockMode,
      lockBehavior: lockBehavior,
      transaction: transaction,
    );
  }
}

class TicketTagAttachRowRepository {
  const TicketTagAttachRowRepository._();

  /// Creates a relation between the given [TicketTag] and [Ticket]
  /// by setting the [TicketTag]'s foreign key `ticketId` to refer to the [Ticket].
  Future<void> ticket(
    _i1.DatabaseSession session,
    TicketTag ticketTag,
    _i2.Ticket ticket, {
    _i1.Transaction? transaction,
  }) async {
    if (ticketTag.id == null) {
      throw ArgumentError.notNull('ticketTag.id');
    }
    if (ticket.id == null) {
      throw ArgumentError.notNull('ticket.id');
    }

    var $ticketTag = ticketTag.copyWith(ticketId: ticket.id);
    await session.db.updateRow<TicketTag>(
      $ticketTag,
      columns: [TicketTag.t.ticketId],
      transaction: transaction,
    );
  }

  /// Creates a relation between the given [TicketTag] and [Tag]
  /// by setting the [TicketTag]'s foreign key `tagId` to refer to the [Tag].
  Future<void> tag(
    _i1.DatabaseSession session,
    TicketTag ticketTag,
    _i3.Tag tag, {
    _i1.Transaction? transaction,
  }) async {
    if (ticketTag.id == null) {
      throw ArgumentError.notNull('ticketTag.id');
    }
    if (tag.id == null) {
      throw ArgumentError.notNull('tag.id');
    }

    var $ticketTag = ticketTag.copyWith(tagId: tag.id);
    await session.db.updateRow<TicketTag>(
      $ticketTag,
      columns: [TicketTag.t.tagId],
      transaction: transaction,
    );
  }
}
