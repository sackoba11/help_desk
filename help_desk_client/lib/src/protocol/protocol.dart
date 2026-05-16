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
import 'app_user.dart' as _i2;
import 'comment.dart' as _i3;
import 'enums/ticket_category.dart' as _i4;
import 'enums/ticket_priority.dart' as _i5;
import 'enums/ticket_status.dart' as _i6;
import 'enums/user_role.dart' as _i7;
import 'greetings/greeting.dart' as _i8;
import 'tag.dart' as _i9;
import 'ticket.dart' as _i10;
import 'ticket_tag.dart' as _i11;
import 'package:help_desk_client/src/protocol/ticket.dart' as _i12;
import 'package:serverpod_auth_idp_client/serverpod_auth_idp_client.dart'
    as _i13;
import 'package:serverpod_auth_core_client/serverpod_auth_core_client.dart'
    as _i14;
export 'app_user.dart';
export 'comment.dart';
export 'enums/ticket_category.dart';
export 'enums/ticket_priority.dart';
export 'enums/ticket_status.dart';
export 'enums/user_role.dart';
export 'greetings/greeting.dart';
export 'tag.dart';
export 'ticket.dart';
export 'ticket_tag.dart';
export 'client.dart';

class Protocol extends _i1.SerializationManager {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._();

  static String? getClassNameFromObjectJson(dynamic data) {
    if (data is! Map) return null;
    final className = data['__className__'] as String?;
    return className;
  }

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;

    final dataClassName = getClassNameFromObjectJson(data);
    if (dataClassName != null && dataClassName != getClassNameForType(t)) {
      try {
        return deserializeByClassName({
          'className': dataClassName,
          'data': data,
        });
      } on FormatException catch (_) {
        // If the className is not recognized (e.g., older client receiving
        // data with a new subtype), fall back to deserializing without the
        // className, using the expected type T.
      }
    }

    if (t == _i2.AppUser) {
      return _i2.AppUser.fromJson(data) as T;
    }
    if (t == _i3.Comment) {
      return _i3.Comment.fromJson(data) as T;
    }
    if (t == _i4.TicketCategory) {
      return _i4.TicketCategory.fromJson(data) as T;
    }
    if (t == _i5.TicketPriority) {
      return _i5.TicketPriority.fromJson(data) as T;
    }
    if (t == _i6.TicketStatus) {
      return _i6.TicketStatus.fromJson(data) as T;
    }
    if (t == _i7.UserRole) {
      return _i7.UserRole.fromJson(data) as T;
    }
    if (t == _i8.Greeting) {
      return _i8.Greeting.fromJson(data) as T;
    }
    if (t == _i9.Tag) {
      return _i9.Tag.fromJson(data) as T;
    }
    if (t == _i10.Ticket) {
      return _i10.Ticket.fromJson(data) as T;
    }
    if (t == _i11.TicketTag) {
      return _i11.TicketTag.fromJson(data) as T;
    }
    if (t == _i1.getType<_i2.AppUser?>()) {
      return (data != null ? _i2.AppUser.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i3.Comment?>()) {
      return (data != null ? _i3.Comment.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i4.TicketCategory?>()) {
      return (data != null ? _i4.TicketCategory.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i5.TicketPriority?>()) {
      return (data != null ? _i5.TicketPriority.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i6.TicketStatus?>()) {
      return (data != null ? _i6.TicketStatus.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i7.UserRole?>()) {
      return (data != null ? _i7.UserRole.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i8.Greeting?>()) {
      return (data != null ? _i8.Greeting.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i9.Tag?>()) {
      return (data != null ? _i9.Tag.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i10.Ticket?>()) {
      return (data != null ? _i10.Ticket.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i11.TicketTag?>()) {
      return (data != null ? _i11.TicketTag.fromJson(data) : null) as T;
    }
    if (t == List<_i10.Ticket>) {
      return (data as List).map((e) => deserialize<_i10.Ticket>(e)).toList()
          as T;
    }
    if (t == _i1.getType<List<_i10.Ticket>?>()) {
      return (data != null
              ? (data as List).map((e) => deserialize<_i10.Ticket>(e)).toList()
              : null)
          as T;
    }
    if (t == List<_i3.Comment>) {
      return (data as List).map((e) => deserialize<_i3.Comment>(e)).toList()
          as T;
    }
    if (t == _i1.getType<List<_i3.Comment>?>()) {
      return (data != null
              ? (data as List).map((e) => deserialize<_i3.Comment>(e)).toList()
              : null)
          as T;
    }
    if (t == List<_i11.TicketTag>) {
      return (data as List).map((e) => deserialize<_i11.TicketTag>(e)).toList()
          as T;
    }
    if (t == _i1.getType<List<_i11.TicketTag>?>()) {
      return (data != null
              ? (data as List)
                    .map((e) => deserialize<_i11.TicketTag>(e))
                    .toList()
              : null)
          as T;
    }
    if (t == List<_i12.Ticket>) {
      return (data as List).map((e) => deserialize<_i12.Ticket>(e)).toList()
          as T;
    }
    try {
      return _i13.Protocol().deserialize<T>(data, t);
    } on _i1.DeserializationTypeNotFoundException catch (_) {}
    try {
      return _i14.Protocol().deserialize<T>(data, t);
    } on _i1.DeserializationTypeNotFoundException catch (_) {}
    return super.deserialize<T>(data, t);
  }

  static String? getClassNameForType(Type type) {
    return switch (type) {
      _i2.AppUser => 'AppUser',
      _i3.Comment => 'Comment',
      _i4.TicketCategory => 'TicketCategory',
      _i5.TicketPriority => 'TicketPriority',
      _i6.TicketStatus => 'TicketStatus',
      _i7.UserRole => 'UserRole',
      _i8.Greeting => 'Greeting',
      _i9.Tag => 'Tag',
      _i10.Ticket => 'Ticket',
      _i11.TicketTag => 'TicketTag',
      _ => null,
    };
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;

    if (data is Map<String, dynamic> && data['__className__'] is String) {
      return (data['__className__'] as String).replaceFirst('help_desk.', '');
    }

    switch (data) {
      case _i2.AppUser():
        return 'AppUser';
      case _i3.Comment():
        return 'Comment';
      case _i4.TicketCategory():
        return 'TicketCategory';
      case _i5.TicketPriority():
        return 'TicketPriority';
      case _i6.TicketStatus():
        return 'TicketStatus';
      case _i7.UserRole():
        return 'UserRole';
      case _i8.Greeting():
        return 'Greeting';
      case _i9.Tag():
        return 'Tag';
      case _i10.Ticket():
        return 'Ticket';
      case _i11.TicketTag():
        return 'TicketTag';
    }
    className = _i13.Protocol().getClassNameForObject(data);
    if (className != null) {
      return 'serverpod_auth_idp.$className';
    }
    className = _i14.Protocol().getClassNameForObject(data);
    if (className != null) {
      return 'serverpod_auth_core.$className';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'AppUser') {
      return deserialize<_i2.AppUser>(data['data']);
    }
    if (dataClassName == 'Comment') {
      return deserialize<_i3.Comment>(data['data']);
    }
    if (dataClassName == 'TicketCategory') {
      return deserialize<_i4.TicketCategory>(data['data']);
    }
    if (dataClassName == 'TicketPriority') {
      return deserialize<_i5.TicketPriority>(data['data']);
    }
    if (dataClassName == 'TicketStatus') {
      return deserialize<_i6.TicketStatus>(data['data']);
    }
    if (dataClassName == 'UserRole') {
      return deserialize<_i7.UserRole>(data['data']);
    }
    if (dataClassName == 'Greeting') {
      return deserialize<_i8.Greeting>(data['data']);
    }
    if (dataClassName == 'Tag') {
      return deserialize<_i9.Tag>(data['data']);
    }
    if (dataClassName == 'Ticket') {
      return deserialize<_i10.Ticket>(data['data']);
    }
    if (dataClassName == 'TicketTag') {
      return deserialize<_i11.TicketTag>(data['data']);
    }
    if (dataClassName.startsWith('serverpod_auth_idp.')) {
      data['className'] = dataClassName.substring(19);
      return _i13.Protocol().deserializeByClassName(data);
    }
    if (dataClassName.startsWith('serverpod_auth_core.')) {
      data['className'] = dataClassName.substring(20);
      return _i14.Protocol().deserializeByClassName(data);
    }
    return super.deserializeByClassName(data);
  }

  /// Maps any `Record`s known to this [Protocol] to their JSON representation
  ///
  /// Throws in case the record type is not known.
  ///
  /// This method will return `null` (only) for `null` inputs.
  Map<String, dynamic>? mapRecordToJson(Record? record) {
    if (record == null) {
      return null;
    }
    try {
      return _i13.Protocol().mapRecordToJson(record);
    } catch (_) {}
    try {
      return _i14.Protocol().mapRecordToJson(record);
    } catch (_) {}
    throw Exception('Unsupported record type ${record.runtimeType}');
  }
}
