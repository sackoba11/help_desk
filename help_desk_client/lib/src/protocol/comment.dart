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
import 'app_user.dart' as _i3;
import 'package:help_desk_client/src/protocol/protocol.dart' as _i4;

/// Commentaire sur un ticket (historique de la conversation).
abstract class Comment implements _i1.SerializableModel {
  Comment._({
    this.id,
    required this.ticketId,
    this.ticket,
    required this.authorId,
    this.author,
    required this.body,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  factory Comment({
    int? id,
    required int ticketId,
    _i2.Ticket? ticket,
    required int authorId,
    _i3.AppUser? author,
    required String body,
    DateTime? createdAt,
  }) = _CommentImpl;

  factory Comment.fromJson(Map<String, dynamic> jsonSerialization) {
    return Comment(
      id: jsonSerialization['id'] as int?,
      ticketId: jsonSerialization['ticketId'] as int,
      ticket: jsonSerialization['ticket'] == null
          ? null
          : _i4.Protocol().deserialize<_i2.Ticket>(jsonSerialization['ticket']),
      authorId: jsonSerialization['authorId'] as int,
      author: jsonSerialization['author'] == null
          ? null
          : _i4.Protocol().deserialize<_i3.AppUser>(
              jsonSerialization['author'],
            ),
      body: jsonSerialization['body'] as String,
      createdAt: jsonSerialization['createdAt'] == null
          ? null
          : _i1.DateTimeJsonExtension.fromJson(jsonSerialization['createdAt']),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int ticketId;

  _i2.Ticket? ticket;

  int authorId;

  _i3.AppUser? author;

  String body;

  DateTime createdAt;

  /// Returns a shallow copy of this [Comment]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  Comment copyWith({
    int? id,
    int? ticketId,
    _i2.Ticket? ticket,
    int? authorId,
    _i3.AppUser? author,
    String? body,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Comment',
      if (id != null) 'id': id,
      'ticketId': ticketId,
      if (ticket != null) 'ticket': ticket?.toJson(),
      'authorId': authorId,
      if (author != null) 'author': author?.toJson(),
      'body': body,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _CommentImpl extends Comment {
  _CommentImpl({
    int? id,
    required int ticketId,
    _i2.Ticket? ticket,
    required int authorId,
    _i3.AppUser? author,
    required String body,
    DateTime? createdAt,
  }) : super._(
         id: id,
         ticketId: ticketId,
         ticket: ticket,
         authorId: authorId,
         author: author,
         body: body,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Comment]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  Comment copyWith({
    Object? id = _Undefined,
    int? ticketId,
    Object? ticket = _Undefined,
    int? authorId,
    Object? author = _Undefined,
    String? body,
    DateTime? createdAt,
  }) {
    return Comment(
      id: id is int? ? id : this.id,
      ticketId: ticketId ?? this.ticketId,
      ticket: ticket is _i2.Ticket? ? ticket : this.ticket?.copyWith(),
      authorId: authorId ?? this.authorId,
      author: author is _i3.AppUser? ? author : this.author?.copyWith(),
      body: body ?? this.body,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
