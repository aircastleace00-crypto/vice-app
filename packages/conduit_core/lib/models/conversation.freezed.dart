// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'conversation.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Conversation {

 String get id; String get title; DateTime get createdAt; DateTime get updatedAt; DateTime? get lastReadAt; String? get model; String? get systemPrompt;@JsonKey(toJson: _messagesToJson) List<ChatMessage> get messages;@_MetadataConverter() Map<String, dynamic> get metadata; bool get pinned; bool get archived; String? get shareId; String? get folderId; List<String> get tags;/// Server `user_id` of the chat owner. Null for local-only chats and
/// rows that predate the field. A non-null value that differs from the
/// signed-in user marks a chat reached through a shared folder.
 String? get userId;/// The chat's own Open WebUI `chat.params` (generation parameters and a
/// `system` prompt), verbatim. Empty when the chat has none. Only Open WebUI
/// requests read it; the raw blob in the database stays the source of truth
/// for round trips, so unknown keys survive an edit of one.
@_MetadataConverter() Map<String, dynamic> get chatParams;
/// Create a copy of Conversation
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConversationCopyWith<Conversation> get copyWith => _$ConversationCopyWithImpl<Conversation>(this as Conversation, _$identity);

  /// Serializes this Conversation to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Conversation;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Conversation&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.lastReadAt, _this.lastReadAt) || other.lastReadAt == _this.lastReadAt)&&(identical(other.model, _this.model) || other.model == _this.model)&&(identical(other.systemPrompt, _this.systemPrompt) || other.systemPrompt == _this.systemPrompt)&&const DeepCollectionEquality().equals(other.messages, _this.messages)&&const DeepCollectionEquality().equals(other.metadata, _this.metadata)&&(identical(other.pinned, _this.pinned) || other.pinned == _this.pinned)&&(identical(other.archived, _this.archived) || other.archived == _this.archived)&&(identical(other.shareId, _this.shareId) || other.shareId == _this.shareId)&&(identical(other.folderId, _this.folderId) || other.folderId == _this.folderId)&&const DeepCollectionEquality().equals(other.tags, _this.tags)&&(identical(other.userId, _this.userId) || other.userId == _this.userId)&&const DeepCollectionEquality().equals(other.chatParams, _this.chatParams));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Conversation;
  return Object.hash(runtimeType,_this.id,_this.title,_this.createdAt,_this.updatedAt,_this.lastReadAt,_this.model,_this.systemPrompt,const DeepCollectionEquality().hash(_this.messages),const DeepCollectionEquality().hash(_this.metadata),_this.pinned,_this.archived,_this.shareId,_this.folderId,const DeepCollectionEquality().hash(_this.tags),_this.userId,const DeepCollectionEquality().hash(_this.chatParams));
}

@override
String toString() {
  final _this = this as Conversation;
  return 'Conversation(id: ${_this.id}, title: ${_this.title}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, lastReadAt: ${_this.lastReadAt}, model: ${_this.model}, systemPrompt: ${_this.systemPrompt}, messages: ${_this.messages}, metadata: ${_this.metadata}, pinned: ${_this.pinned}, archived: ${_this.archived}, shareId: ${_this.shareId}, folderId: ${_this.folderId}, tags: ${_this.tags}, userId: ${_this.userId}, chatParams: ${_this.chatParams})';
}


}

/// @nodoc
abstract mixin class $ConversationCopyWith<$Res>  {
  factory $ConversationCopyWith(Conversation value, $Res Function(Conversation) _then) = _$ConversationCopyWithImpl;
@useResult
$Res call({
 String id, String title, DateTime createdAt, DateTime updatedAt, DateTime? lastReadAt, String? model, String? systemPrompt,@JsonKey(toJson: _messagesToJson) List<ChatMessage> messages,@_MetadataConverter() Map<String, dynamic> metadata, bool pinned, bool archived, String? shareId, String? folderId, List<String> tags, String? userId,@_MetadataConverter() Map<String, dynamic> chatParams
});




}
/// @nodoc
class _$ConversationCopyWithImpl<$Res>
    implements $ConversationCopyWith<$Res> {
  _$ConversationCopyWithImpl(this._self, this._then);

  final Conversation _self;
  final $Res Function(Conversation) _then;

/// Create a copy of Conversation
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? createdAt = null,Object? updatedAt = null,Object? lastReadAt = freezed,Object? model = freezed,Object? systemPrompt = freezed,Object? messages = null,Object? metadata = null,Object? pinned = null,Object? archived = null,Object? shareId = freezed,Object? folderId = freezed,Object? tags = null,Object? userId = freezed,Object? chatParams = null,}) {
  return _then(Conversation(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,lastReadAt: freezed == lastReadAt ? _self.lastReadAt : lastReadAt // ignore: cast_nullable_to_non_nullable
as DateTime?,model: freezed == model ? _self.model : model // ignore: cast_nullable_to_non_nullable
as String?,systemPrompt: freezed == systemPrompt ? _self.systemPrompt : systemPrompt // ignore: cast_nullable_to_non_nullable
as String?,messages: null == messages ? _self.messages : messages // ignore: cast_nullable_to_non_nullable
as List<ChatMessage>,metadata: null == metadata ? _self.metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,pinned: null == pinned ? _self.pinned : pinned // ignore: cast_nullable_to_non_nullable
as bool,archived: null == archived ? _self.archived : archived // ignore: cast_nullable_to_non_nullable
as bool,shareId: freezed == shareId ? _self.shareId : shareId // ignore: cast_nullable_to_non_nullable
as String?,folderId: freezed == folderId ? _self.folderId : folderId // ignore: cast_nullable_to_non_nullable
as String?,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,userId: freezed == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String?,chatParams: null == chatParams ? _self.chatParams : chatParams // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}

}


/// Adds pattern-matching-related methods to [Conversation].
extension ConversationPatterns on Conversation {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Conversation value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Conversation() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Conversation value)  $default,){
final _that = this;
switch (_that) {
case _Conversation():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Conversation value)?  $default,){
final _that = this;
switch (_that) {
case _Conversation() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  DateTime createdAt,  DateTime updatedAt,  DateTime? lastReadAt,  String? model,  String? systemPrompt, @JsonKey(toJson: _messagesToJson)  List<ChatMessage> messages, @_MetadataConverter()  Map<String, dynamic> metadata,  bool pinned,  bool archived,  String? shareId,  String? folderId,  List<String> tags,  String? userId, @_MetadataConverter()  Map<String, dynamic> chatParams)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Conversation() when $default != null:
return $default(_that.id,_that.title,_that.createdAt,_that.updatedAt,_that.lastReadAt,_that.model,_that.systemPrompt,_that.messages,_that.metadata,_that.pinned,_that.archived,_that.shareId,_that.folderId,_that.tags,_that.userId,_that.chatParams);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  DateTime createdAt,  DateTime updatedAt,  DateTime? lastReadAt,  String? model,  String? systemPrompt, @JsonKey(toJson: _messagesToJson)  List<ChatMessage> messages, @_MetadataConverter()  Map<String, dynamic> metadata,  bool pinned,  bool archived,  String? shareId,  String? folderId,  List<String> tags,  String? userId, @_MetadataConverter()  Map<String, dynamic> chatParams)  $default,) {final _that = this;
switch (_that) {
case _Conversation():
return $default(_that.id,_that.title,_that.createdAt,_that.updatedAt,_that.lastReadAt,_that.model,_that.systemPrompt,_that.messages,_that.metadata,_that.pinned,_that.archived,_that.shareId,_that.folderId,_that.tags,_that.userId,_that.chatParams);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  DateTime createdAt,  DateTime updatedAt,  DateTime? lastReadAt,  String? model,  String? systemPrompt, @JsonKey(toJson: _messagesToJson)  List<ChatMessage> messages, @_MetadataConverter()  Map<String, dynamic> metadata,  bool pinned,  bool archived,  String? shareId,  String? folderId,  List<String> tags,  String? userId, @_MetadataConverter()  Map<String, dynamic> chatParams)?  $default,) {final _that = this;
switch (_that) {
case _Conversation() when $default != null:
return $default(_that.id,_that.title,_that.createdAt,_that.updatedAt,_that.lastReadAt,_that.model,_that.systemPrompt,_that.messages,_that.metadata,_that.pinned,_that.archived,_that.shareId,_that.folderId,_that.tags,_that.userId,_that.chatParams);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Conversation implements Conversation {
  const _Conversation({required this.id, required this.title, required this.createdAt, required this.updatedAt, this.lastReadAt, this.model, this.systemPrompt, @JsonKey(toJson: _messagesToJson)  List<ChatMessage> messages = const [], @_MetadataConverter()  Map<String, dynamic> metadata = const {}, this.pinned = false, this.archived = false, this.shareId, this.folderId,  List<String> tags = const [], this.userId, @_MetadataConverter()  Map<String, dynamic> chatParams = const {}}): _messages = messages,_metadata = metadata,_tags = tags,_chatParams = chatParams;
  factory _Conversation.fromJson(Map<String, dynamic> json) => _$ConversationFromJson(json);

@override final  String id;
@override final  String title;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;
@override final  DateTime? lastReadAt;
@override final  String? model;
@override final  String? systemPrompt;
 final  List<ChatMessage> _messages;
@override@JsonKey(toJson: _messagesToJson) List<ChatMessage> get messages {
  if (_messages is EqualUnmodifiableListView) return _messages;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_messages);
}

 final  Map<String, dynamic> _metadata;
@override@JsonKey()@_MetadataConverter() Map<String, dynamic> get metadata {
  if (_metadata is EqualUnmodifiableMapView) return _metadata;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_metadata);
}

@override@JsonKey() final  bool pinned;
@override@JsonKey() final  bool archived;
@override final  String? shareId;
@override final  String? folderId;
 final  List<String> _tags;
@override@JsonKey() List<String> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}

/// Server `user_id` of the chat owner. Null for local-only chats and
/// rows that predate the field. A non-null value that differs from the
/// signed-in user marks a chat reached through a shared folder.
@override final  String? userId;
/// The chat's own Open WebUI `chat.params` (generation parameters and a
/// `system` prompt), verbatim. Empty when the chat has none. Only Open WebUI
/// requests read it; the raw blob in the database stays the source of truth
/// for round trips, so unknown keys survive an edit of one.
 final  Map<String, dynamic> _chatParams;
/// The chat's own Open WebUI `chat.params` (generation parameters and a
/// `system` prompt), verbatim. Empty when the chat has none. Only Open WebUI
/// requests read it; the raw blob in the database stays the source of truth
/// for round trips, so unknown keys survive an edit of one.
@override@JsonKey()@_MetadataConverter() Map<String, dynamic> get chatParams {
  if (_chatParams is EqualUnmodifiableMapView) return _chatParams;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_chatParams);
}


/// Create a copy of Conversation
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConversationCopyWith<_Conversation> get copyWith => __$ConversationCopyWithImpl<_Conversation>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ConversationToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Conversation&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.lastReadAt, lastReadAt) || other.lastReadAt == lastReadAt)&&(identical(other.model, model) || other.model == model)&&(identical(other.systemPrompt, systemPrompt) || other.systemPrompt == systemPrompt)&&const DeepCollectionEquality().equals(other.messages, _messages)&&const DeepCollectionEquality().equals(other.metadata, _metadata)&&(identical(other.pinned, pinned) || other.pinned == pinned)&&(identical(other.archived, archived) || other.archived == archived)&&(identical(other.shareId, shareId) || other.shareId == shareId)&&(identical(other.folderId, folderId) || other.folderId == folderId)&&const DeepCollectionEquality().equals(other.tags, _tags)&&(identical(other.userId, userId) || other.userId == userId)&&const DeepCollectionEquality().equals(other.chatParams, _chatParams));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,createdAt,updatedAt,lastReadAt,model,systemPrompt,const DeepCollectionEquality().hash(_messages),const DeepCollectionEquality().hash(_metadata),pinned,archived,shareId,folderId,const DeepCollectionEquality().hash(_tags),userId,const DeepCollectionEquality().hash(_chatParams));
}

@override
String toString() {
    return 'Conversation(id: $id, title: $title, createdAt: $createdAt, updatedAt: $updatedAt, lastReadAt: $lastReadAt, model: $model, systemPrompt: $systemPrompt, messages: $messages, metadata: $metadata, pinned: $pinned, archived: $archived, shareId: $shareId, folderId: $folderId, tags: $tags, userId: $userId, chatParams: $chatParams)';
}


}

/// @nodoc
abstract mixin class _$ConversationCopyWith<$Res> implements $ConversationCopyWith<$Res> {
  factory _$ConversationCopyWith(_Conversation value, $Res Function(_Conversation) _then) = __$ConversationCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, DateTime createdAt, DateTime updatedAt, DateTime? lastReadAt, String? model, String? systemPrompt,@JsonKey(toJson: _messagesToJson) List<ChatMessage> messages,@_MetadataConverter() Map<String, dynamic> metadata, bool pinned, bool archived, String? shareId, String? folderId, List<String> tags, String? userId,@_MetadataConverter() Map<String, dynamic> chatParams
});




}
/// @nodoc
class __$ConversationCopyWithImpl<$Res>
    implements _$ConversationCopyWith<$Res> {
  __$ConversationCopyWithImpl(this._self, this._then);

  final _Conversation _self;
  final $Res Function(_Conversation) _then;

/// Create a copy of Conversation
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? createdAt = null,Object? updatedAt = null,Object? lastReadAt = freezed,Object? model = freezed,Object? systemPrompt = freezed,Object? messages = null,Object? metadata = null,Object? pinned = null,Object? archived = null,Object? shareId = freezed,Object? folderId = freezed,Object? tags = null,Object? userId = freezed,Object? chatParams = null,}) {
  return _then(_Conversation(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,lastReadAt: freezed == lastReadAt ? _self.lastReadAt : lastReadAt // ignore: cast_nullable_to_non_nullable
as DateTime?,model: freezed == model ? _self.model : model // ignore: cast_nullable_to_non_nullable
as String?,systemPrompt: freezed == systemPrompt ? _self.systemPrompt : systemPrompt // ignore: cast_nullable_to_non_nullable
as String?,messages: null == messages ? _self._messages : messages // ignore: cast_nullable_to_non_nullable
as List<ChatMessage>,metadata: null == metadata ? _self._metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,pinned: null == pinned ? _self.pinned : pinned // ignore: cast_nullable_to_non_nullable
as bool,archived: null == archived ? _self.archived : archived // ignore: cast_nullable_to_non_nullable
as bool,shareId: freezed == shareId ? _self.shareId : shareId // ignore: cast_nullable_to_non_nullable
as String?,folderId: freezed == folderId ? _self.folderId : folderId // ignore: cast_nullable_to_non_nullable
as String?,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,userId: freezed == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String?,chatParams: null == chatParams ? _self._chatParams : chatParams // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}


}

// dart format on
