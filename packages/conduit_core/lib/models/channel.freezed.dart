// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'channel.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Channel {

 String get id; String get name;@JsonKey(name: 'user_id') String? get userId;/// Channel type: 'group', 'dm', or null for standard ACL-based.
 String? get type; String get description;@JsonKey(name: 'is_private') bool get isPrivate; Map<String, dynamic>? get data; Map<String, dynamic>? get meta;@JsonKey(name: 'access_grants') List<Map<String, dynamic>> get accessGrants;@JsonKey(name: 'created_at') int? get createdAt;@JsonKey(name: 'updated_at') int? get updatedAt;@JsonKey(name: 'updated_by') String? get updatedBy;@JsonKey(name: 'archived_at') int? get archivedAt;@JsonKey(name: 'archived_by') String? get archivedBy;@JsonKey(name: 'deleted_at') int? get deletedAt;@JsonKey(name: 'deleted_by') String? get deletedBy;@JsonKey(name: 'is_manager') bool get isManager;@JsonKey(name: 'write_access') bool get writeAccess;@JsonKey(name: 'user_count') int? get userCount;@JsonKey(name: 'last_read_at') int? get lastReadAt;@JsonKey(name: 'unread_count') int get unreadCount;@JsonKey(name: 'last_message_at') int? get lastMessageAt;/// Whether the signed-in user set this channel to notify for mentions
/// only (Open WebUI 0.12.1). Its messages still count as unread.
@JsonKey(name: 'is_channel_muted') bool get isChannelMuted;/// Member user IDs (group/dm channels only).
@JsonKey(name: 'user_ids') List<String>? get userIds;/// Member user objects (group/dm channels only).
 List<Map<String, dynamic>>? get users;
/// Create a copy of Channel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChannelCopyWith<Channel> get copyWith => _$ChannelCopyWithImpl<Channel>(this as Channel, _$identity);

  /// Serializes this Channel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Channel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Channel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.userId, _this.userId) || other.userId == _this.userId)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.isPrivate, _this.isPrivate) || other.isPrivate == _this.isPrivate)&&const DeepCollectionEquality().equals(other.data, _this.data)&&const DeepCollectionEquality().equals(other.meta, _this.meta)&&const DeepCollectionEquality().equals(other.accessGrants, _this.accessGrants)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.updatedBy, _this.updatedBy) || other.updatedBy == _this.updatedBy)&&(identical(other.archivedAt, _this.archivedAt) || other.archivedAt == _this.archivedAt)&&(identical(other.archivedBy, _this.archivedBy) || other.archivedBy == _this.archivedBy)&&(identical(other.deletedAt, _this.deletedAt) || other.deletedAt == _this.deletedAt)&&(identical(other.deletedBy, _this.deletedBy) || other.deletedBy == _this.deletedBy)&&(identical(other.isManager, _this.isManager) || other.isManager == _this.isManager)&&(identical(other.writeAccess, _this.writeAccess) || other.writeAccess == _this.writeAccess)&&(identical(other.userCount, _this.userCount) || other.userCount == _this.userCount)&&(identical(other.lastReadAt, _this.lastReadAt) || other.lastReadAt == _this.lastReadAt)&&(identical(other.unreadCount, _this.unreadCount) || other.unreadCount == _this.unreadCount)&&(identical(other.lastMessageAt, _this.lastMessageAt) || other.lastMessageAt == _this.lastMessageAt)&&(identical(other.isChannelMuted, _this.isChannelMuted) || other.isChannelMuted == _this.isChannelMuted)&&const DeepCollectionEquality().equals(other.userIds, _this.userIds)&&const DeepCollectionEquality().equals(other.users, _this.users));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Channel;
  return Object.hashAll([runtimeType,_this.id,_this.name,_this.userId,_this.type,_this.description,_this.isPrivate,const DeepCollectionEquality().hash(_this.data),const DeepCollectionEquality().hash(_this.meta),const DeepCollectionEquality().hash(_this.accessGrants),_this.createdAt,_this.updatedAt,_this.updatedBy,_this.archivedAt,_this.archivedBy,_this.deletedAt,_this.deletedBy,_this.isManager,_this.writeAccess,_this.userCount,_this.lastReadAt,_this.unreadCount,_this.lastMessageAt,_this.isChannelMuted,const DeepCollectionEquality().hash(_this.userIds),const DeepCollectionEquality().hash(_this.users)]);
}

@override
String toString() {
  final _this = this as Channel;
  return 'Channel(id: ${_this.id}, name: ${_this.name}, userId: ${_this.userId}, type: ${_this.type}, description: ${_this.description}, isPrivate: ${_this.isPrivate}, data: ${_this.data}, meta: ${_this.meta}, accessGrants: ${_this.accessGrants}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, updatedBy: ${_this.updatedBy}, archivedAt: ${_this.archivedAt}, archivedBy: ${_this.archivedBy}, deletedAt: ${_this.deletedAt}, deletedBy: ${_this.deletedBy}, isManager: ${_this.isManager}, writeAccess: ${_this.writeAccess}, userCount: ${_this.userCount}, lastReadAt: ${_this.lastReadAt}, unreadCount: ${_this.unreadCount}, lastMessageAt: ${_this.lastMessageAt}, isChannelMuted: ${_this.isChannelMuted}, userIds: ${_this.userIds}, users: ${_this.users})';
}


}

/// @nodoc
abstract mixin class $ChannelCopyWith<$Res>  {
  factory $ChannelCopyWith(Channel value, $Res Function(Channel) _then) = _$ChannelCopyWithImpl;
@useResult
$Res call({
 String id, String name,@JsonKey(name: 'user_id') String? userId, String? type, String description,@JsonKey(name: 'is_private') bool isPrivate, Map<String, dynamic>? data, Map<String, dynamic>? meta,@JsonKey(name: 'access_grants') List<Map<String, dynamic>> accessGrants,@JsonKey(name: 'created_at') int? createdAt,@JsonKey(name: 'updated_at') int? updatedAt,@JsonKey(name: 'updated_by') String? updatedBy,@JsonKey(name: 'archived_at') int? archivedAt,@JsonKey(name: 'archived_by') String? archivedBy,@JsonKey(name: 'deleted_at') int? deletedAt,@JsonKey(name: 'deleted_by') String? deletedBy,@JsonKey(name: 'is_manager') bool isManager,@JsonKey(name: 'write_access') bool writeAccess,@JsonKey(name: 'user_count') int? userCount,@JsonKey(name: 'last_read_at') int? lastReadAt,@JsonKey(name: 'unread_count') int unreadCount,@JsonKey(name: 'last_message_at') int? lastMessageAt,@JsonKey(name: 'is_channel_muted') bool isChannelMuted,@JsonKey(name: 'user_ids') List<String>? userIds, List<Map<String, dynamic>>? users
});




}
/// @nodoc
class _$ChannelCopyWithImpl<$Res>
    implements $ChannelCopyWith<$Res> {
  _$ChannelCopyWithImpl(this._self, this._then);

  final Channel _self;
  final $Res Function(Channel) _then;

/// Create a copy of Channel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? userId = freezed,Object? type = freezed,Object? description = null,Object? isPrivate = null,Object? data = freezed,Object? meta = freezed,Object? accessGrants = null,Object? createdAt = freezed,Object? updatedAt = freezed,Object? updatedBy = freezed,Object? archivedAt = freezed,Object? archivedBy = freezed,Object? deletedAt = freezed,Object? deletedBy = freezed,Object? isManager = null,Object? writeAccess = null,Object? userCount = freezed,Object? lastReadAt = freezed,Object? unreadCount = null,Object? lastMessageAt = freezed,Object? isChannelMuted = null,Object? userIds = freezed,Object? users = freezed,}) {
  return _then(Channel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,userId: freezed == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,isPrivate: null == isPrivate ? _self.isPrivate : isPrivate // ignore: cast_nullable_to_non_nullable
as bool,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,meta: freezed == meta ? _self.meta : meta // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,accessGrants: null == accessGrants ? _self.accessGrants : accessGrants // ignore: cast_nullable_to_non_nullable
as List<Map<String, dynamic>>,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as int?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as int?,updatedBy: freezed == updatedBy ? _self.updatedBy : updatedBy // ignore: cast_nullable_to_non_nullable
as String?,archivedAt: freezed == archivedAt ? _self.archivedAt : archivedAt // ignore: cast_nullable_to_non_nullable
as int?,archivedBy: freezed == archivedBy ? _self.archivedBy : archivedBy // ignore: cast_nullable_to_non_nullable
as String?,deletedAt: freezed == deletedAt ? _self.deletedAt : deletedAt // ignore: cast_nullable_to_non_nullable
as int?,deletedBy: freezed == deletedBy ? _self.deletedBy : deletedBy // ignore: cast_nullable_to_non_nullable
as String?,isManager: null == isManager ? _self.isManager : isManager // ignore: cast_nullable_to_non_nullable
as bool,writeAccess: null == writeAccess ? _self.writeAccess : writeAccess // ignore: cast_nullable_to_non_nullable
as bool,userCount: freezed == userCount ? _self.userCount : userCount // ignore: cast_nullable_to_non_nullable
as int?,lastReadAt: freezed == lastReadAt ? _self.lastReadAt : lastReadAt // ignore: cast_nullable_to_non_nullable
as int?,unreadCount: null == unreadCount ? _self.unreadCount : unreadCount // ignore: cast_nullable_to_non_nullable
as int,lastMessageAt: freezed == lastMessageAt ? _self.lastMessageAt : lastMessageAt // ignore: cast_nullable_to_non_nullable
as int?,isChannelMuted: null == isChannelMuted ? _self.isChannelMuted : isChannelMuted // ignore: cast_nullable_to_non_nullable
as bool,userIds: freezed == userIds ? _self.userIds : userIds // ignore: cast_nullable_to_non_nullable
as List<String>?,users: freezed == users ? _self.users : users // ignore: cast_nullable_to_non_nullable
as List<Map<String, dynamic>>?,
  ));
}

}


/// Adds pattern-matching-related methods to [Channel].
extension ChannelPatterns on Channel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Channel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Channel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Channel value)  $default,){
final _that = this;
switch (_that) {
case _Channel():
return $default(_that);}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Channel value)?  $default,){
final _that = this;
switch (_that) {
case _Channel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name, @JsonKey(name: 'user_id')  String? userId,  String? type,  String description, @JsonKey(name: 'is_private')  bool isPrivate,  Map<String, dynamic>? data,  Map<String, dynamic>? meta, @JsonKey(name: 'access_grants')  List<Map<String, dynamic>> accessGrants, @JsonKey(name: 'created_at')  int? createdAt, @JsonKey(name: 'updated_at')  int? updatedAt, @JsonKey(name: 'updated_by')  String? updatedBy, @JsonKey(name: 'archived_at')  int? archivedAt, @JsonKey(name: 'archived_by')  String? archivedBy, @JsonKey(name: 'deleted_at')  int? deletedAt, @JsonKey(name: 'deleted_by')  String? deletedBy, @JsonKey(name: 'is_manager')  bool isManager, @JsonKey(name: 'write_access')  bool writeAccess, @JsonKey(name: 'user_count')  int? userCount, @JsonKey(name: 'last_read_at')  int? lastReadAt, @JsonKey(name: 'unread_count')  int unreadCount, @JsonKey(name: 'last_message_at')  int? lastMessageAt, @JsonKey(name: 'is_channel_muted')  bool isChannelMuted, @JsonKey(name: 'user_ids')  List<String>? userIds,  List<Map<String, dynamic>>? users)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Channel() when $default != null:
return $default(_that.id,_that.name,_that.userId,_that.type,_that.description,_that.isPrivate,_that.data,_that.meta,_that.accessGrants,_that.createdAt,_that.updatedAt,_that.updatedBy,_that.archivedAt,_that.archivedBy,_that.deletedAt,_that.deletedBy,_that.isManager,_that.writeAccess,_that.userCount,_that.lastReadAt,_that.unreadCount,_that.lastMessageAt,_that.isChannelMuted,_that.userIds,_that.users);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name, @JsonKey(name: 'user_id')  String? userId,  String? type,  String description, @JsonKey(name: 'is_private')  bool isPrivate,  Map<String, dynamic>? data,  Map<String, dynamic>? meta, @JsonKey(name: 'access_grants')  List<Map<String, dynamic>> accessGrants, @JsonKey(name: 'created_at')  int? createdAt, @JsonKey(name: 'updated_at')  int? updatedAt, @JsonKey(name: 'updated_by')  String? updatedBy, @JsonKey(name: 'archived_at')  int? archivedAt, @JsonKey(name: 'archived_by')  String? archivedBy, @JsonKey(name: 'deleted_at')  int? deletedAt, @JsonKey(name: 'deleted_by')  String? deletedBy, @JsonKey(name: 'is_manager')  bool isManager, @JsonKey(name: 'write_access')  bool writeAccess, @JsonKey(name: 'user_count')  int? userCount, @JsonKey(name: 'last_read_at')  int? lastReadAt, @JsonKey(name: 'unread_count')  int unreadCount, @JsonKey(name: 'last_message_at')  int? lastMessageAt, @JsonKey(name: 'is_channel_muted')  bool isChannelMuted, @JsonKey(name: 'user_ids')  List<String>? userIds,  List<Map<String, dynamic>>? users)  $default,) {final _that = this;
switch (_that) {
case _Channel():
return $default(_that.id,_that.name,_that.userId,_that.type,_that.description,_that.isPrivate,_that.data,_that.meta,_that.accessGrants,_that.createdAt,_that.updatedAt,_that.updatedBy,_that.archivedAt,_that.archivedBy,_that.deletedAt,_that.deletedBy,_that.isManager,_that.writeAccess,_that.userCount,_that.lastReadAt,_that.unreadCount,_that.lastMessageAt,_that.isChannelMuted,_that.userIds,_that.users);}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name, @JsonKey(name: 'user_id')  String? userId,  String? type,  String description, @JsonKey(name: 'is_private')  bool isPrivate,  Map<String, dynamic>? data,  Map<String, dynamic>? meta, @JsonKey(name: 'access_grants')  List<Map<String, dynamic>> accessGrants, @JsonKey(name: 'created_at')  int? createdAt, @JsonKey(name: 'updated_at')  int? updatedAt, @JsonKey(name: 'updated_by')  String? updatedBy, @JsonKey(name: 'archived_at')  int? archivedAt, @JsonKey(name: 'archived_by')  String? archivedBy, @JsonKey(name: 'deleted_at')  int? deletedAt, @JsonKey(name: 'deleted_by')  String? deletedBy, @JsonKey(name: 'is_manager')  bool isManager, @JsonKey(name: 'write_access')  bool writeAccess, @JsonKey(name: 'user_count')  int? userCount, @JsonKey(name: 'last_read_at')  int? lastReadAt, @JsonKey(name: 'unread_count')  int unreadCount, @JsonKey(name: 'last_message_at')  int? lastMessageAt, @JsonKey(name: 'is_channel_muted')  bool isChannelMuted, @JsonKey(name: 'user_ids')  List<String>? userIds,  List<Map<String, dynamic>>? users)?  $default,) {final _that = this;
switch (_that) {
case _Channel() when $default != null:
return $default(_that.id,_that.name,_that.userId,_that.type,_that.description,_that.isPrivate,_that.data,_that.meta,_that.accessGrants,_that.createdAt,_that.updatedAt,_that.updatedBy,_that.archivedAt,_that.archivedBy,_that.deletedAt,_that.deletedBy,_that.isManager,_that.writeAccess,_that.userCount,_that.lastReadAt,_that.unreadCount,_that.lastMessageAt,_that.isChannelMuted,_that.userIds,_that.users);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Channel extends Channel {
  const _Channel({required this.id, required this.name, @JsonKey(name: 'user_id') this.userId, this.type, this.description = '', @JsonKey(name: 'is_private') this.isPrivate = false,  Map<String, dynamic>? data,  Map<String, dynamic>? meta, @JsonKey(name: 'access_grants')  List<Map<String, dynamic>> accessGrants = const [], @JsonKey(name: 'created_at') this.createdAt, @JsonKey(name: 'updated_at') this.updatedAt, @JsonKey(name: 'updated_by') this.updatedBy, @JsonKey(name: 'archived_at') this.archivedAt, @JsonKey(name: 'archived_by') this.archivedBy, @JsonKey(name: 'deleted_at') this.deletedAt, @JsonKey(name: 'deleted_by') this.deletedBy, @JsonKey(name: 'is_manager') this.isManager = false, @JsonKey(name: 'write_access') this.writeAccess = false, @JsonKey(name: 'user_count') this.userCount, @JsonKey(name: 'last_read_at') this.lastReadAt, @JsonKey(name: 'unread_count') this.unreadCount = 0, @JsonKey(name: 'last_message_at') this.lastMessageAt, @JsonKey(name: 'is_channel_muted') this.isChannelMuted = false, @JsonKey(name: 'user_ids')  List<String>? userIds,  List<Map<String, dynamic>>? users}): _data = data,_meta = meta,_accessGrants = accessGrants,_userIds = userIds,_users = users,super._();
  factory _Channel.fromJson(Map<String, dynamic> json) => _$ChannelFromJson(json);

@override final  String id;
@override final  String name;
@override@JsonKey(name: 'user_id') final  String? userId;
/// Channel type: 'group', 'dm', or null for standard ACL-based.
@override final  String? type;
@override@JsonKey() final  String description;
@override@JsonKey(name: 'is_private') final  bool isPrivate;
 final  Map<String, dynamic>? _data;
@override Map<String, dynamic>? get data {
  final value = _data;
  if (value == null) return null;
  if (_data is EqualUnmodifiableMapView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

 final  Map<String, dynamic>? _meta;
@override Map<String, dynamic>? get meta {
  final value = _meta;
  if (value == null) return null;
  if (_meta is EqualUnmodifiableMapView) return _meta;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

 final  List<Map<String, dynamic>> _accessGrants;
@override@JsonKey(name: 'access_grants') List<Map<String, dynamic>> get accessGrants {
  if (_accessGrants is EqualUnmodifiableListView) return _accessGrants;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_accessGrants);
}

@override@JsonKey(name: 'created_at') final  int? createdAt;
@override@JsonKey(name: 'updated_at') final  int? updatedAt;
@override@JsonKey(name: 'updated_by') final  String? updatedBy;
@override@JsonKey(name: 'archived_at') final  int? archivedAt;
@override@JsonKey(name: 'archived_by') final  String? archivedBy;
@override@JsonKey(name: 'deleted_at') final  int? deletedAt;
@override@JsonKey(name: 'deleted_by') final  String? deletedBy;
@override@JsonKey(name: 'is_manager') final  bool isManager;
@override@JsonKey(name: 'write_access') final  bool writeAccess;
@override@JsonKey(name: 'user_count') final  int? userCount;
@override@JsonKey(name: 'last_read_at') final  int? lastReadAt;
@override@JsonKey(name: 'unread_count') final  int unreadCount;
@override@JsonKey(name: 'last_message_at') final  int? lastMessageAt;
/// Whether the signed-in user set this channel to notify for mentions
/// only (Open WebUI 0.12.1). Its messages still count as unread.
@override@JsonKey(name: 'is_channel_muted') final  bool isChannelMuted;
/// Member user IDs (group/dm channels only).
 final  List<String>? _userIds;
/// Member user IDs (group/dm channels only).
@override@JsonKey(name: 'user_ids') List<String>? get userIds {
  final value = _userIds;
  if (value == null) return null;
  if (_userIds is EqualUnmodifiableListView) return _userIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

/// Member user objects (group/dm channels only).
 final  List<Map<String, dynamic>>? _users;
/// Member user objects (group/dm channels only).
@override List<Map<String, dynamic>>? get users {
  final value = _users;
  if (value == null) return null;
  if (_users is EqualUnmodifiableListView) return _users;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of Channel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChannelCopyWith<_Channel> get copyWith => __$ChannelCopyWithImpl<_Channel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChannelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Channel&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.type, type) || other.type == type)&&(identical(other.description, description) || other.description == description)&&(identical(other.isPrivate, isPrivate) || other.isPrivate == isPrivate)&&const DeepCollectionEquality().equals(other.data, _data)&&const DeepCollectionEquality().equals(other.meta, _meta)&&const DeepCollectionEquality().equals(other.accessGrants, _accessGrants)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.updatedBy, updatedBy) || other.updatedBy == updatedBy)&&(identical(other.archivedAt, archivedAt) || other.archivedAt == archivedAt)&&(identical(other.archivedBy, archivedBy) || other.archivedBy == archivedBy)&&(identical(other.deletedAt, deletedAt) || other.deletedAt == deletedAt)&&(identical(other.deletedBy, deletedBy) || other.deletedBy == deletedBy)&&(identical(other.isManager, isManager) || other.isManager == isManager)&&(identical(other.writeAccess, writeAccess) || other.writeAccess == writeAccess)&&(identical(other.userCount, userCount) || other.userCount == userCount)&&(identical(other.lastReadAt, lastReadAt) || other.lastReadAt == lastReadAt)&&(identical(other.unreadCount, unreadCount) || other.unreadCount == unreadCount)&&(identical(other.lastMessageAt, lastMessageAt) || other.lastMessageAt == lastMessageAt)&&(identical(other.isChannelMuted, isChannelMuted) || other.isChannelMuted == isChannelMuted)&&const DeepCollectionEquality().equals(other.userIds, _userIds)&&const DeepCollectionEquality().equals(other.users, _users));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,id,name,userId,type,description,isPrivate,const DeepCollectionEquality().hash(_data),const DeepCollectionEquality().hash(_meta),const DeepCollectionEquality().hash(_accessGrants),createdAt,updatedAt,updatedBy,archivedAt,archivedBy,deletedAt,deletedBy,isManager,writeAccess,userCount,lastReadAt,unreadCount,lastMessageAt,isChannelMuted,const DeepCollectionEquality().hash(_userIds),const DeepCollectionEquality().hash(_users)]);
}

@override
String toString() {
    return 'Channel(id: $id, name: $name, userId: $userId, type: $type, description: $description, isPrivate: $isPrivate, data: $data, meta: $meta, accessGrants: $accessGrants, createdAt: $createdAt, updatedAt: $updatedAt, updatedBy: $updatedBy, archivedAt: $archivedAt, archivedBy: $archivedBy, deletedAt: $deletedAt, deletedBy: $deletedBy, isManager: $isManager, writeAccess: $writeAccess, userCount: $userCount, lastReadAt: $lastReadAt, unreadCount: $unreadCount, lastMessageAt: $lastMessageAt, isChannelMuted: $isChannelMuted, userIds: $userIds, users: $users)';
}


}

/// @nodoc
abstract mixin class _$ChannelCopyWith<$Res> implements $ChannelCopyWith<$Res> {
  factory _$ChannelCopyWith(_Channel value, $Res Function(_Channel) _then) = __$ChannelCopyWithImpl;
@override @useResult
$Res call({
 String id, String name,@JsonKey(name: 'user_id') String? userId, String? type, String description,@JsonKey(name: 'is_private') bool isPrivate, Map<String, dynamic>? data, Map<String, dynamic>? meta,@JsonKey(name: 'access_grants') List<Map<String, dynamic>> accessGrants,@JsonKey(name: 'created_at') int? createdAt,@JsonKey(name: 'updated_at') int? updatedAt,@JsonKey(name: 'updated_by') String? updatedBy,@JsonKey(name: 'archived_at') int? archivedAt,@JsonKey(name: 'archived_by') String? archivedBy,@JsonKey(name: 'deleted_at') int? deletedAt,@JsonKey(name: 'deleted_by') String? deletedBy,@JsonKey(name: 'is_manager') bool isManager,@JsonKey(name: 'write_access') bool writeAccess,@JsonKey(name: 'user_count') int? userCount,@JsonKey(name: 'last_read_at') int? lastReadAt,@JsonKey(name: 'unread_count') int unreadCount,@JsonKey(name: 'last_message_at') int? lastMessageAt,@JsonKey(name: 'is_channel_muted') bool isChannelMuted,@JsonKey(name: 'user_ids') List<String>? userIds, List<Map<String, dynamic>>? users
});




}
/// @nodoc
class __$ChannelCopyWithImpl<$Res>
    implements _$ChannelCopyWith<$Res> {
  __$ChannelCopyWithImpl(this._self, this._then);

  final _Channel _self;
  final $Res Function(_Channel) _then;

/// Create a copy of Channel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? userId = freezed,Object? type = freezed,Object? description = null,Object? isPrivate = null,Object? data = freezed,Object? meta = freezed,Object? accessGrants = null,Object? createdAt = freezed,Object? updatedAt = freezed,Object? updatedBy = freezed,Object? archivedAt = freezed,Object? archivedBy = freezed,Object? deletedAt = freezed,Object? deletedBy = freezed,Object? isManager = null,Object? writeAccess = null,Object? userCount = freezed,Object? lastReadAt = freezed,Object? unreadCount = null,Object? lastMessageAt = freezed,Object? isChannelMuted = null,Object? userIds = freezed,Object? users = freezed,}) {
  return _then(_Channel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,userId: freezed == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,isPrivate: null == isPrivate ? _self.isPrivate : isPrivate // ignore: cast_nullable_to_non_nullable
as bool,data: freezed == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,meta: freezed == meta ? _self._meta : meta // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,accessGrants: null == accessGrants ? _self._accessGrants : accessGrants // ignore: cast_nullable_to_non_nullable
as List<Map<String, dynamic>>,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as int?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as int?,updatedBy: freezed == updatedBy ? _self.updatedBy : updatedBy // ignore: cast_nullable_to_non_nullable
as String?,archivedAt: freezed == archivedAt ? _self.archivedAt : archivedAt // ignore: cast_nullable_to_non_nullable
as int?,archivedBy: freezed == archivedBy ? _self.archivedBy : archivedBy // ignore: cast_nullable_to_non_nullable
as String?,deletedAt: freezed == deletedAt ? _self.deletedAt : deletedAt // ignore: cast_nullable_to_non_nullable
as int?,deletedBy: freezed == deletedBy ? _self.deletedBy : deletedBy // ignore: cast_nullable_to_non_nullable
as String?,isManager: null == isManager ? _self.isManager : isManager // ignore: cast_nullable_to_non_nullable
as bool,writeAccess: null == writeAccess ? _self.writeAccess : writeAccess // ignore: cast_nullable_to_non_nullable
as bool,userCount: freezed == userCount ? _self.userCount : userCount // ignore: cast_nullable_to_non_nullable
as int?,lastReadAt: freezed == lastReadAt ? _self.lastReadAt : lastReadAt // ignore: cast_nullable_to_non_nullable
as int?,unreadCount: null == unreadCount ? _self.unreadCount : unreadCount // ignore: cast_nullable_to_non_nullable
as int,lastMessageAt: freezed == lastMessageAt ? _self.lastMessageAt : lastMessageAt // ignore: cast_nullable_to_non_nullable
as int?,isChannelMuted: null == isChannelMuted ? _self.isChannelMuted : isChannelMuted // ignore: cast_nullable_to_non_nullable
as bool,userIds: freezed == userIds ? _self._userIds : userIds // ignore: cast_nullable_to_non_nullable
as List<String>?,users: freezed == users ? _self._users : users // ignore: cast_nullable_to_non_nullable
as List<Map<String, dynamic>>?,
  ));
}


}

// dart format on
