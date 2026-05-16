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
import 'ticket.dart' as _i2;
import 'tag.dart' as _i3;
import 'package:help_desk_client/src/protocol/protocol.dart' as _i4;

/// Table de jonction N:M entre Ticket et Tag.
abstract class TicketTag implements _i1.SerializableModel {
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

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int ticketId;

  _i2.Ticket? ticket;

  int tagId;

  _i3.Tag? tag;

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
