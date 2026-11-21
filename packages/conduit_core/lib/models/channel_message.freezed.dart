// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'channel_message.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChannelMessage {

 String get id;@JsonKey(name: 'channel_id') String? get channelId;@JsonKey(name: 'user_id') String? get userId;/// The external app that posted this message (Open WebUI 0.12.1). App
/// messages have no [userId]; [user] names the app.
@JsonKey(name: 'app_id') String? get appId; String get content;@JsonKey(name: 'user') ChannelMessageUser? get user;/// ID of the message this replies to (inline reply).
@JsonKey(name: 'reply_to_id') String? get replyToId;/// ID of the parent message (thread root).
@JsonKey(name: 'parent_id') String? get parentId;/// Whether the message is pinned.
@JsonKey(name: 'is_pinned') bool get isPinned;@JsonKey(name: 'pinned_by') String? get pinnedBy;@JsonKey(name: 'pinned_at') int? get pinnedAt;/// File attachments and other structured data.
/// In list responses the server returns a bool; in detail
/// responses it is the full dict.
@JsonKey(fromJson: _dataFromJson) Map<String, dynamic>? get data;/// Metadata (webhook info, model_id, etc.).
 Map<String, dynamic>? get meta;/// The message being replied to (populated in list
/// responses).
@JsonKey(name: 'reply_to_message') ChannelMessage? get replyToMessage;/// Grouped reactions from the server.
 List<MessageReaction> get reactions;/// Number of thread replies.
@JsonKey(name: 'reply_count') int get replyCount;/// Timestamp of the latest thread reply.
@JsonKey(name: 'latest_reply_at') int? get latestReplyAt;@JsonKey(name: 'created_at') int? get createdAt;@JsonKey(name: 'updated_at') int? get updatedAt;
/// Create a copy of ChannelMessage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChannelMessageCopyWith<ChannelMessage> get copyWith => _$ChannelMessageCopyWithImpl<ChannelMessage>(this as ChannelMessage, _$identity);

  /// Serializes this ChannelMessage to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ChannelMessage;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChannelMessage&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.channelId, _this.channelId) || other.channelId == _this.channelId)&&(identical(other.userId, _this.userId) || other.userId == _this.userId)&&(identical(other.appId, _this.appId) || other.appId == _this.appId)&&(identical(other.content, _this.content) || other.content == _this.content)&&(identical(other.user, _this.user) || other.user == _this.user)&&(identical(other.replyToId, _this.replyToId) || other.replyToId == _this.replyToId)&&(identical(other.parentId, _this.parentId) || other.parentId == _this.parentId)&&(identical(other.isPinned, _this.isPinned) || other.isPinned == _this.isPinned)&&(identical(other.pinnedBy, _this.pinnedBy) || other.pinnedBy == _this.pinnedBy)&&(identical(other.pinnedAt, _this.pinnedAt) || other.pinnedAt == _this.pinnedAt)&&const DeepCollectionEquality().equals(other.data, _this.data)&&const DeepCollectionEquality().equals(other.meta, _this.meta)&&(identical(other.replyToMessage, _this.replyToMessage) || other.replyToMessage == _this.replyToMessage)&&const DeepCollectionEquality().equals(other.reactions, _this.reactions)&&(identical(other.replyCount, _this.replyCount) || other.replyCount == _this.replyCount)&&(identical(other.latestReplyAt, _this.latestReplyAt) || other.latestReplyAt == _this.latestReplyAt)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ChannelMessage;
  return Object.hashAll([runtimeType,_this.id,_this.channelId,_this.userId,_this.appId,_this.content,_this.user,_this.replyToId,_this.parentId,_this.isPinned,_this.pinnedBy,_this.pinnedAt,const DeepCollectionEquality().hash(_this.data),const DeepCollectionEquality().hash(_this.meta),_this.replyToMessage,const DeepCollectionEquality().hash(_this.reactions),_this.replyCount,_this.latestReplyAt,_this.createdAt,_this.updatedAt]);
}

@override
String toString() {
  final _this = this as ChannelMessage;
  return 'ChannelMessage(id: ${_this.id}, channelId: ${_this.channelId}, userId: ${_this.userId}, appId: ${_this.appId}, content: ${_this.content}, user: ${_this.user}, replyToId: ${_this.replyToId}, parentId: ${_this.parentId}, isPinned: ${_this.isPinned}, pinnedBy: ${_this.pinnedBy}, pinnedAt: ${_this.pinnedAt}, data: ${_this.data}, meta: ${_this.meta}, replyToMessage: ${_this.replyToMessage}, reactions: ${_this.reactions}, replyCount: ${_this.replyCount}, latestReplyAt: ${_this.latestReplyAt}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $ChannelMessageCopyWith<$Res>  {
  factory $ChannelMessageCopyWith(ChannelMessage value, $Res Function(ChannelMessage) _then) = _$ChannelMessageCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'channel_id') String? channelId,@JsonKey(name: 'user_id') String? userId,@JsonKey(name: 'app_id') String? appId, String content,@JsonKey(name: 'user') ChannelMessageUser? user,@JsonKey(name: 'reply_to_id') String? replyToId,@JsonKey(name: 'parent_id') String? parentId,@JsonKey(name: 'is_pinned') bool isPinned,@JsonKey(name: 'pinned_by') String? pinnedBy,@JsonKey(name: 'pinned_at') int? pinnedAt,@JsonKey(fromJson: _dataFromJson) Map<String, dynamic>? data, Map<String, dynamic>? meta,@JsonKey(name: 'reply_to_message') ChannelMessage? replyToMessage, List<MessageReaction> reactions,@JsonKey(name: 'reply_count') int replyCount,@JsonKey(name: 'latest_reply_at') int? latestReplyAt,@JsonKey(name: 'created_at') int? createdAt,@JsonKey(name: 'updated_at') int? updatedAt
});


$ChannelMessageUserCopyWith<$Res>? get user;$ChannelMessageCopyWith<$Res>? get replyToMessage;

}
/// @nodoc
class _$ChannelMessageCopyWithImpl<$Res>
    implements $ChannelMessageCopyWith<$Res> {
  _$ChannelMessageCopyWithImpl(this._self, this._then);

  final ChannelMessage _self;
  final $Res Function(ChannelMessage) _then;

/// Create a copy of ChannelMessage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? channelId = freezed,Object? userId = freezed,Object? appId = freezed,Object? content = null,Object? user = freezed,Object? replyToId = freezed,Object? parentId = freezed,Object? isPinned = null,Object? pinnedBy = freezed,Object? pinnedAt = freezed,Object? data = freezed,Object? meta = freezed,Object? replyToMessage = freezed,Object? reactions = null,Object? replyCount = null,Object? latestReplyAt = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(ChannelMessage(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,channelId: freezed == channelId ? _self.channelId : channelId // ignore: cast_nullable_to_non_nullable
as String?,userId: freezed == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String?,appId: freezed == appId ? _self.appId : appId // ignore: cast_nullable_to_non_nullable
as String?,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,user: freezed == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as ChannelMessageUser?,replyToId: freezed == replyToId ? _self.replyToId : replyToId // ignore: cast_nullable_to_non_nullable
as String?,parentId: freezed == parentId ? _self.parentId : parentId // ignore: cast_nullable_to_non_nullable
as String?,isPinned: null == isPinned ? _self.isPinned : isPinned // ignore: cast_nullable_to_non_nullable
as bool,pinnedBy: freezed == pinnedBy ? _self.pinnedBy : pinnedBy // ignore: cast_nullable_to_non_nullable
as String?,pinnedAt: freezed == pinnedAt ? _self.pinnedAt : pinnedAt // ignore: cast_nullable_to_non_nullable
as int?,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,meta: freezed == meta ? _self.meta : meta // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,replyToMessage: freezed == replyToMessage ? _self.replyToMessage : replyToMessage // ignore: cast_nullable_to_non_nullable
as ChannelMessage?,reactions: null == reactions ? _self.reactions : reactions // ignore: cast_nullable_to_non_nullable
as List<MessageReaction>,replyCount: null == replyCount ? _self.replyCount : replyCount // ignore: cast_nullable_to_non_nullable
as int,latestReplyAt: freezed == latestReplyAt ? _self.latestReplyAt : latestReplyAt // ignore: cast_nullable_to_non_nullable
as int?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as int?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}
/// Create a copy of ChannelMessage
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChannelMessageUserCopyWith<$Res>? get user {
    if (_self.user == null) {
    return null;
  }

  return $ChannelMessageUserCopyWith<$Res>(_self.user!, (value) {
    return _then(_self.copyWith(user: value));
  });
}/// Create a copy of ChannelMessage
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChannelMessageCopyWith<$Res>? get replyToMessage {
    if (_self.replyToMessage == null) {
    return null;
  }

  return $ChannelMessageCopyWith<$Res>(_self.replyToMessage!, (value) {
    return _then(_self.copyWith(replyToMessage: value));
  });
}
}


/// Adds pattern-matching-related methods to [ChannelMessage].
extension ChannelMessagePatterns on ChannelMessage {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChannelMessage value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChannelMessage() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChannelMessage value)  $default,){
final _that = this;
switch (_that) {
case _ChannelMessage():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChannelMessage value)?  $default,){
final _that = this;
switch (_that) {
case _ChannelMessage() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'channel_id')  String? channelId, @JsonKey(name: 'user_id')  String? userId, @JsonKey(name: 'app_id')  String? appId,  String content, @JsonKey(name: 'user')  ChannelMessageUser? user, @JsonKey(name: 'reply_to_id')  String? replyToId, @JsonKey(name: 'parent_id')  String? parentId, @JsonKey(name: 'is_pinned')  bool isPinned, @JsonKey(name: 'pinned_by')  String? pinnedBy, @JsonKey(name: 'pinned_at')  int? pinnedAt, @JsonKey(fromJson: _dataFromJson)  Map<String, dynamic>? data,  Map<String, dynamic>? meta, @JsonKey(name: 'reply_to_message')  ChannelMessage? replyToMessage,  List<MessageReaction> reactions, @JsonKey(name: 'reply_count')  int replyCount, @JsonKey(name: 'latest_reply_at')  int? latestReplyAt, @JsonKey(name: 'created_at')  int? createdAt, @JsonKey(name: 'updated_at')  int? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChannelMessage() when $default != null:
return $default(_that.id,_that.channelId,_that.userId,_that.appId,_that.content,_that.user,_that.replyToId,_that.parentId,_that.isPinned,_that.pinnedBy,_that.pinnedAt,_that.data,_that.meta,_that.replyToMessage,_that.reactions,_that.replyCount,_that.latestReplyAt,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'channel_id')  String? channelId, @JsonKey(name: 'user_id')  String? userId, @JsonKey(name: 'app_id')  String? appId,  String content, @JsonKey(name: 'user')  ChannelMessageUser? user, @JsonKey(name: 'reply_to_id')  String? replyToId, @JsonKey(name: 'parent_id')  String? parentId, @JsonKey(name: 'is_pinned')  bool isPinned, @JsonKey(name: 'pinned_by')  String? pinnedBy, @JsonKey(name: 'pinned_at')  int? pinnedAt, @JsonKey(fromJson: _dataFromJson)  Map<String, dynamic>? data,  Map<String, dynamic>? meta, @JsonKey(name: 'reply_to_message')  ChannelMessage? replyToMessage,  List<MessageReaction> reactions, @JsonKey(name: 'reply_count')  int replyCount, @JsonKey(name: 'latest_reply_at')  int? latestReplyAt, @JsonKey(name: 'created_at')  int? createdAt, @JsonKey(name: 'updated_at')  int? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _ChannelMessage():
return $default(_that.id,_that.channelId,_that.userId,_that.appId,_that.content,_that.user,_that.replyToId,_that.parentId,_that.isPinned,_that.pinnedBy,_that.pinnedAt,_that.data,_that.meta,_that.replyToMessage,_that.reactions,_that.replyCount,_that.latestReplyAt,_that.createdAt,_that.updatedAt);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'channel_id')  String? channelId, @JsonKey(name: 'user_id')  String? userId, @JsonKey(name: 'app_id')  String? appId,  String content, @JsonKey(name: 'user')  ChannelMessageUser? user, @JsonKey(name: 'reply_to_id')  String? replyToId, @JsonKey(name: 'parent_id')  String? parentId, @JsonKey(name: 'is_pinned')  bool isPinned, @JsonKey(name: 'pinned_by')  String? pinnedBy, @JsonKey(name: 'pinned_at')  int? pinnedAt, @JsonKey(fromJson: _dataFromJson)  Map<String, dynamic>? data,  Map<String, dynamic>? meta, @JsonKey(name: 'reply_to_message')  ChannelMessage? replyToMessage,  List<MessageReaction> reactions, @JsonKey(name: 'reply_count')  int replyCount, @JsonKey(name: 'latest_reply_at')  int? latestReplyAt, @JsonKey(name: 'created_at')  int? createdAt, @JsonKey(name: 'updated_at')  int? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _ChannelMessage() when $default != null:
return $default(_that.id,_that.channelId,_that.userId,_that.appId,_that.content,_that.user,_that.replyToId,_that.parentId,_that.isPinned,_that.pinnedBy,_that.pinnedAt,_that.data,_that.meta,_that.replyToMessage,_that.reactions,_that.replyCount,_that.latestReplyAt,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ChannelMessage extends ChannelMessage {
  const _ChannelMessage({required this.id, @JsonKey(name: 'channel_id') this.channelId, @JsonKey(name: 'user_id') this.userId, @JsonKey(name: 'app_id') this.appId, this.content = '', @JsonKey(name: 'user') this.user, @JsonKey(name: 'reply_to_id') this.replyToId, @JsonKey(name: 'parent_id') this.parentId, @JsonKey(name: 'is_pinned') this.isPinned = false, @JsonKey(name: 'pinned_by') this.pinnedBy, @JsonKey(name: 'pinned_at') this.pinnedAt, @JsonKey(fromJson: _dataFromJson)  Map<String, dynamic>? data,  Map<String, dynamic>? meta, @JsonKey(name: 'reply_to_message') this.replyToMessage,  List<MessageReaction> reactions = const [], @JsonKey(name: 'reply_count') this.replyCount = 0, @JsonKey(name: 'latest_reply_at') this.latestReplyAt, @JsonKey(name: 'created_at') this.createdAt, @JsonKey(name: 'updated_at') this.updatedAt}): _data = data,_meta = meta,_reactions = reactions,super._();
  factory _ChannelMessage.fromJson(Map<String, dynamic> json) => _$ChannelMessageFromJson(json);

@override final  String id;
@override@JsonKey(name: 'channel_id') final  String? channelId;
@override@JsonKey(name: 'user_id') final  String? userId;
/// The external app that posted this message (Open WebUI 0.12.1). App
/// messages have no [userId]; [user] names the app.
@override@JsonKey(name: 'app_id') final  String? appId;
@override@JsonKey() final  String content;
@override@JsonKey(name: 'user') final  ChannelMessageUser? user;
/// ID of the message this replies to (inline reply).
@override@JsonKey(name: 'reply_to_id') final  String? replyToId;
/// ID of the parent message (thread root).
@override@JsonKey(name: 'parent_id') final  String? parentId;
/// Whether the message is pinned.
@override@JsonKey(name: 'is_pinned') final  bool isPinned;
@override@JsonKey(name: 'pinned_by') final  String? pinnedBy;
@override@JsonKey(name: 'pinned_at') final  int? pinnedAt;
/// File attachments and other structured data.
/// In list responses the server returns a bool; in detail
/// responses it is the full dict.
 final  Map<String, dynamic>? _data;
/// File attachments and other structured data.
/// In list responses the server returns a bool; in detail
/// responses it is the full dict.
@override@JsonKey(fromJson: _dataFromJson) Map<String, dynamic>? get data {
  final value = _data;
  if (value == null) return null;
  if (_data is EqualUnmodifiableMapView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

/// Metadata (webhook info, model_id, etc.).
 final  Map<String, dynamic>? _meta;
/// Metadata (webhook info, model_id, etc.).
@override Map<String, dynamic>? get meta {
  final value = _meta;
  if (value == null) return null;
  if (_meta is EqualUnmodifiableMapView) return _meta;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

/// The message being replied to (populated in list
/// responses).
@override@JsonKey(name: 'reply_to_message') final  ChannelMessage? replyToMessage;
/// Grouped reactions from the server.
 final  List<MessageReaction> _reactions;
/// Grouped reactions from the server.
@override@JsonKey() List<MessageReaction> get reactions {
  if (_reactions is EqualUnmodifiableListView) return _reactions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_reactions);
}

/// Number of thread replies.
@override@JsonKey(name: 'reply_count') final  int replyCount;
/// Timestamp of the latest thread reply.
@override@JsonKey(name: 'latest_reply_at') final  int? latestReplyAt;
@override@JsonKey(name: 'created_at') final  int? createdAt;
@override@JsonKey(name: 'updated_at') final  int? updatedAt;

/// Create a copy of ChannelMessage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChannelMessageCopyWith<_ChannelMessage> get copyWith => __$ChannelMessageCopyWithImpl<_ChannelMessage>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChannelMessageToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChannelMessage&&(identical(other.id, id) || other.id == id)&&(identical(other.channelId, channelId) || other.channelId == channelId)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.appId, appId) || other.appId == appId)&&(identical(other.content, content) || other.content == content)&&(identical(other.user, user) || other.user == user)&&(identical(other.replyToId, replyToId) || other.replyToId == replyToId)&&(identical(other.parentId, parentId) || other.parentId == parentId)&&(identical(other.isPinned, isPinned) || other.isPinned == isPinned)&&(identical(other.pinnedBy, pinnedBy) || other.pinnedBy == pinnedBy)&&(identical(other.pinnedAt, pinnedAt) || other.pinnedAt == pinnedAt)&&const DeepCollectionEquality().equals(other.data, _data)&&const DeepCollectionEquality().equals(other.meta, _meta)&&(identical(other.replyToMessage, replyToMessage) || other.replyToMessage == replyToMessage)&&const DeepCollectionEquality().equals(other.reactions, _reactions)&&(identical(other.replyCount, replyCount) || other.replyCount == replyCount)&&(identical(other.latestReplyAt, latestReplyAt) || other.latestReplyAt == latestReplyAt)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,id,channelId,userId,appId,content,user,replyToId,parentId,isPinned,pinnedBy,pinnedAt,const DeepCollectionEquality().hash(_data),const DeepCollectionEquality().hash(_meta),replyToMessage,const DeepCollectionEquality().hash(_reactions),replyCount,latestReplyAt,createdAt,updatedAt]);
}

@override
String toString() {
    return 'ChannelMessage(id: $id, channelId: $channelId, userId: $userId, appId: $appId, content: $content, user: $user, replyToId: $replyToId, parentId: $parentId, isPinned: $isPinned, pinnedBy: $pinnedBy, pinnedAt: $pinnedAt, data: $data, meta: $meta, replyToMessage: $replyToMessage, reactions: $reactions, replyCount: $replyCount, latestReplyAt: $latestReplyAt, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$ChannelMessageCopyWith<$Res> implements $ChannelMessageCopyWith<$Res> {
  factory _$ChannelMessageCopyWith(_ChannelMessage value, $Res Function(_ChannelMessage) _then) = __$ChannelMessageCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'channel_id') String? channelId,@JsonKey(name: 'user_id') String? userId,@JsonKey(name: 'app_id') String? appId, String content,@JsonKey(name: 'user') ChannelMessageUser? user,@JsonKey(name: 'reply_to_id') String? replyToId,@JsonKey(name: 'parent_id') String? parentId,@JsonKey(name: 'is_pinned') bool isPinned,@JsonKey(name: 'pinned_by') String? pinnedBy,@JsonKey(name: 'pinned_at') int? pinnedAt,@JsonKey(fromJson: _dataFromJson) Map<String, dynamic>? data, Map<String, dynamic>? meta,@JsonKey(name: 'reply_to_message') ChannelMessage? replyToMessage, List<MessageReaction> reactions,@JsonKey(name: 'reply_count') int replyCount,@JsonKey(name: 'latest_reply_at') int? latestReplyAt,@JsonKey(name: 'created_at') int? createdAt,@JsonKey(name: 'updated_at') int? updatedAt
});


@override $ChannelMessageUserCopyWith<$Res>? get user;@override $ChannelMessageCopyWith<$Res>? get replyToMessage;

}
/// @nodoc
class __$ChannelMessageCopyWithImpl<$Res>
    implements _$ChannelMessageCopyWith<$Res> {
  __$ChannelMessageCopyWithImpl(this._self, this._then);

  final _ChannelMessage _self;
  final $Res Function(_ChannelMessage) _then;

/// Create a copy of ChannelMessage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? channelId = freezed,Object? userId = freezed,Object? appId = freezed,Object? content = null,Object? user = freezed,Object? replyToId = freezed,Object? parentId = freezed,Object? isPinned = null,Object? pinnedBy = freezed,Object? pinnedAt = freezed,Object? data = freezed,Object? meta = freezed,Object? replyToMessage = freezed,Object? reactions = null,Object? replyCount = null,Object? latestReplyAt = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_ChannelMessage(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,channelId: freezed == channelId ? _self.channelId : channelId // ignore: cast_nullable_to_non_nullable
as String?,userId: freezed == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String?,appId: freezed == appId ? _self.appId : appId // ignore: cast_nullable_to_non_nullable
as String?,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,user: freezed == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as ChannelMessageUser?,replyToId: freezed == replyToId ? _self.replyToId : replyToId // ignore: cast_nullable_to_non_nullable
as String?,parentId: freezed == parentId ? _self.parentId : parentId // ignore: cast_nullable_to_non_nullable
as String?,isPinned: null == isPinned ? _self.isPinned : isPinned // ignore: cast_nullable_to_non_nullable
as bool,pinnedBy: freezed == pinnedBy ? _self.pinnedBy : pinnedBy // ignore: cast_nullable_to_non_nullable
as String?,pinnedAt: freezed == pinnedAt ? _self.pinnedAt : pinnedAt // ignore: cast_nullable_to_non_nullable
as int?,data: freezed == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,meta: freezed == meta ? _self._meta : meta // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,replyToMessage: freezed == replyToMessage ? _self.replyToMessage : replyToMessage // ignore: cast_nullable_to_non_nullable
as ChannelMessage?,reactions: null == reactions ? _self._reactions : reactions // ignore: cast_nullable_to_non_nullable
as List<MessageReaction>,replyCount: null == replyCount ? _self.replyCount : replyCount // ignore: cast_nullable_to_non_nullable
as int,latestReplyAt: freezed == latestReplyAt ? _self.latestReplyAt : latestReplyAt // ignore: cast_nullable_to_non_nullable
as int?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as int?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

/// Create a copy of ChannelMessage
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChannelMessageUserCopyWith<$Res>? get user {
    if (_self.user == null) {
    return null;
  }

  return $ChannelMessageUserCopyWith<$Res>(_self.user!, (value) {
    return _then(_self.copyWith(user: value));
  });
}/// Create a copy of ChannelMessage
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChannelMessageCopyWith<$Res>? get replyToMessage {
    if (_self.replyToMessage == null) {
    return null;
  }

  return $ChannelMessageCopyWith<$Res>(_self.replyToMessage!, (value) {
    return _then(_self.copyWith(replyToMessage: value));
  });
}
}


/// @nodoc
mixin _$ChannelMessageUser {

 String get id; String? get name; String? get email;@JsonKey(name: 'profile_image_url') String? get profileImageUrl;
/// Create a copy of ChannelMessageUser
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChannelMessageUserCopyWith<ChannelMessageUser> get copyWith => _$ChannelMessageUserCopyWithImpl<ChannelMessageUser>(this as ChannelMessageUser, _$identity);

  /// Serializes this ChannelMessageUser to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ChannelMessageUser;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChannelMessageUser&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.profileImageUrl, _this.profileImageUrl) || other.profileImageUrl == _this.profileImageUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ChannelMessageUser;
  return Object.hash(runtimeType,_this.id,_this.name,_this.email,_this.profileImageUrl);
}

@override
String toString() {
  final _this = this as ChannelMessageUser;
  return 'ChannelMessageUser(id: ${_this.id}, name: ${_this.name}, email: ${_this.email}, profileImageUrl: ${_this.profileImageUrl})';
}


}

/// @nodoc
abstract mixin class $ChannelMessageUserCopyWith<$Res>  {
  factory $ChannelMessageUserCopyWith(ChannelMessageUser value, $Res Function(ChannelMessageUser) _then) = _$ChannelMessageUserCopyWithImpl;
@useResult
$Res call({
 String id, String? name, String? email,@JsonKey(name: 'profile_image_url') String? profileImageUrl
});




}
/// @nodoc
class _$ChannelMessageUserCopyWithImpl<$Res>
    implements $ChannelMessageUserCopyWith<$Res> {
  _$ChannelMessageUserCopyWithImpl(this._self, this._then);

  final ChannelMessageUser _self;
  final $Res Function(ChannelMessageUser) _then;

/// Create a copy of ChannelMessageUser
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = freezed,Object? email = freezed,Object? profileImageUrl = freezed,}) {
  return _then(ChannelMessageUser(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,profileImageUrl: freezed == profileImageUrl ? _self.profileImageUrl : profileImageUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ChannelMessageUser].
extension ChannelMessageUserPatterns on ChannelMessageUser {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChannelMessageUser value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChannelMessageUser() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChannelMessageUser value)  $default,){
final _that = this;
switch (_that) {
case _ChannelMessageUser():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChannelMessageUser value)?  $default,){
final _that = this;
switch (_that) {
case _ChannelMessageUser() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String? name,  String? email, @JsonKey(name: 'profile_image_url')  String? profileImageUrl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChannelMessageUser() when $default != null:
return $default(_that.id,_that.name,_that.email,_that.profileImageUrl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String? name,  String? email, @JsonKey(name: 'profile_image_url')  String? profileImageUrl)  $default,) {final _that = this;
switch (_that) {
case _ChannelMessageUser():
return $default(_that.id,_that.name,_that.email,_that.profileImageUrl);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String? name,  String? email, @JsonKey(name: 'profile_image_url')  String? profileImageUrl)?  $default,) {final _that = this;
switch (_that) {
case _ChannelMessageUser() when $default != null:
return $default(_that.id,_that.name,_that.email,_that.profileImageUrl);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ChannelMessageUser implements ChannelMessageUser {
  const _ChannelMessageUser({required this.id, this.name, this.email, @JsonKey(name: 'profile_image_url') this.profileImageUrl});
  factory _ChannelMessageUser.fromJson(Map<String, dynamic> json) => _$ChannelMessageUserFromJson(json);

@override final  String id;
@override final  String? name;
@override final  String? email;
@override@JsonKey(name: 'profile_image_url') final  String? profileImageUrl;

/// Create a copy of ChannelMessageUser
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChannelMessageUserCopyWith<_ChannelMessageUser> get copyWith => __$ChannelMessageUserCopyWithImpl<_ChannelMessageUser>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChannelMessageUserToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChannelMessageUser&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.email, email) || other.email == email)&&(identical(other.profileImageUrl, profileImageUrl) || other.profileImageUrl == profileImageUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,email,profileImageUrl);
}

@override
String toString() {
    return 'ChannelMessageUser(id: $id, name: $name, email: $email, profileImageUrl: $profileImageUrl)';
}


}

/// @nodoc
abstract mixin class _$ChannelMessageUserCopyWith<$Res> implements $ChannelMessageUserCopyWith<$Res> {
  factory _$ChannelMessageUserCopyWith(_ChannelMessageUser value, $Res Function(_ChannelMessageUser) _then) = __$ChannelMessageUserCopyWithImpl;
@override @useResult
$Res call({
 String id, String? name, String? email,@JsonKey(name: 'profile_image_url') String? profileImageUrl
});




}
/// @nodoc
class __$ChannelMessageUserCopyWithImpl<$Res>
    implements _$ChannelMessageUserCopyWith<$Res> {
  __$ChannelMessageUserCopyWithImpl(this._self, this._then);

  final _ChannelMessageUser _self;
  final $Res Function(_ChannelMessageUser) _then;

/// Create a copy of ChannelMessageUser
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = freezed,Object? email = freezed,Object? profileImageUrl = freezed,}) {
  return _then(_ChannelMessageUser(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,profileImageUrl: freezed == profileImageUrl ? _self.profileImageUrl : profileImageUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$MessageReaction {

/// The emoji/reaction name.
 String get name;/// Users who reacted with this emoji.
 List<Map<String, dynamic>> get users;/// Total count of this reaction.
 int get count;
/// Create a copy of MessageReaction
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MessageReactionCopyWith<MessageReaction> get copyWith => _$MessageReactionCopyWithImpl<MessageReaction>(this as MessageReaction, _$identity);

  /// Serializes this MessageReaction to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as MessageReaction;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MessageReaction&&(identical(other.name, _this.name) || other.name == _this.name)&&const DeepCollectionEquality().equals(other.users, _this.users)&&(identical(other.count, _this.count) || other.count == _this.count));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as MessageReaction;
  return Object.hash(runtimeType,_this.name,const DeepCollectionEquality().hash(_this.users),_this.count);
}

@override
String toString() {
  final _this = this as MessageReaction;
  return 'MessageReaction(name: ${_this.name}, users: ${_this.users}, count: ${_this.count})';
}


}

/// @nodoc
abstract mixin class $MessageReactionCopyWith<$Res>  {
  factory $MessageReactionCopyWith(MessageReaction value, $Res Function(MessageReaction) _then) = _$MessageReactionCopyWithImpl;
@useResult
$Res call({
 String name, List<Map<String, dynamic>> users, int count
});




}
/// @nodoc
class _$MessageReactionCopyWithImpl<$Res>
    implements $MessageReactionCopyWith<$Res> {
  _$MessageReactionCopyWithImpl(this._self, this._then);

  final MessageReaction _self;
  final $Res Function(MessageReaction) _then;

/// Create a copy of MessageReaction
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = null,Object? users = null,Object? count = null,}) {
  return _then(MessageReaction(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,users: null == users ? _self.users : users // ignore: cast_nullable_to_non_nullable
as List<Map<String, dynamic>>,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [MessageReaction].
extension MessageReactionPatterns on MessageReaction {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MessageReaction value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MessageReaction() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MessageReaction value)  $default,){
final _that = this;
switch (_that) {
case _MessageReaction():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MessageReaction value)?  $default,){
final _that = this;
switch (_that) {
case _MessageReaction() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String name,  List<Map<String, dynamic>> users,  int count)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MessageReaction() when $default != null:
return $default(_that.name,_that.users,_that.count);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String name,  List<Map<String, dynamic>> users,  int count)  $default,) {final _that = this;
switch (_that) {
case _MessageReaction():
return $default(_that.name,_that.users,_that.count);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String name,  List<Map<String, dynamic>> users,  int count)?  $default,) {final _that = this;
switch (_that) {
case _MessageReaction() when $default != null:
return $default(_that.name,_that.users,_that.count);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _MessageReaction implements MessageReaction {
  const _MessageReaction({required this.name,  List<Map<String, dynamic>> users = const [], this.count = 0}): _users = users;
  factory _MessageReaction.fromJson(Map<String, dynamic> json) => _$MessageReactionFromJson(json);

/// The emoji/reaction name.
@override final  String name;
/// Users who reacted with this emoji.
 final  List<Map<String, dynamic>> _users;
/// Users who reacted with this emoji.
@override@JsonKey() List<Map<String, dynamic>> get users {
  if (_users is EqualUnmodifiableListView) return _users;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_users);
}

/// Total count of this reaction.
@override@JsonKey() final  int count;

/// Create a copy of MessageReaction
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MessageReactionCopyWith<_MessageReaction> get copyWith => __$MessageReactionCopyWithImpl<_MessageReaction>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MessageReactionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MessageReaction&&(identical(other.name, name) || other.name == name)&&const DeepCollectionEquality().equals(other.users, _users)&&(identical(other.count, count) || other.count == count));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,const DeepCollectionEquality().hash(_users),count);
}

@override
String toString() {
    return 'MessageReaction(name: $name, users: $users, count: $count)';
}


}

/// @nodoc
abstract mixin class _$MessageReactionCopyWith<$Res> implements $MessageReactionCopyWith<$Res> {
  factory _$MessageReactionCopyWith(_MessageReaction value, $Res Function(_MessageReaction) _then) = __$MessageReactionCopyWithImpl;
@override @useResult
$Res call({
 String name, List<Map<String, dynamic>> users, int count
});




}
/// @nodoc
class __$MessageReactionCopyWithImpl<$Res>
    implements _$MessageReactionCopyWith<$Res> {
  __$MessageReactionCopyWithImpl(this._self, this._then);

  final _MessageReaction _self;
  final $Res Function(_MessageReaction) _then;

/// Create a copy of MessageReaction
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = null,Object? users = null,Object? count = null,}) {
  return _then(_MessageReaction(
name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,users: null == users ? _self._users : users // ignore: cast_nullable_to_non_nullable
as List<Map<String, dynamic>>,count: null == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
