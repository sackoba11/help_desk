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
import 'enums/user_role.dart' as _i2;
import 'ticket.dart' as _i3;
import 'comment.dart' as _i4;
import 'package:help_desk_client/src/protocol/protocol.dart' as _i5;

/// Profil utilisateur HelpDesk (lié plus tard au module auth en Module 3).
abstract class AppUser implements _i1.SerializableModel {
  AppUser._({
    this.id,
    required this.email,
    required this.fullName,
    required this.role,
    this.department,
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

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  /// Adresse e-mail professionnelle (unique en pratique).
  String email;

  /// Nom affiché dans l'application.
  String fullName;

  /// Rôle pour les permissions (employé, technicien, admin).
  _i2.UserRole role;

  /// Service / département (ex: Finance, IT).
  String? department;

  DateTime createdAt;

  /// Tickets créés par cet utilisateur.
  List<_i3.Ticket>? createdTickets;

  /// Tickets assignés à ce technicien.
  List<_i3.Ticket>? assignedTickets;

  /// Commentaires rédigés par cet utilisateur.
  List<_i4.Comment>? comments;

  /// Returns a shallow copy of this [AppUser]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  AppUser copyWith({
    int? id,
    String? email,
    String? fullName,
    _i2.UserRole? role,
    String? department,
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
