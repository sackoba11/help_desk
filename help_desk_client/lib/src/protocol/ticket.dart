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
import 'package:serverpod_client/serverpod_client.dart' as _i1;
import 'enums/ticket_status.dart' as _i2;
import 'enums/ticket_priority.dart' as _i3;
import 'enums/ticket_category.dart' as _i4;
import 'app_user.dart' as _i5;
import 'comment.dart' as _i6;
import 'ticket_tag.dart' as _i7;
import 'package:help_desk_client/src/protocol/protocol.dart' as _i8;

/// Ticket d'incident déclaré par un employé.
abstract class Ticket implements _i1.SerializableModel {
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

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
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
