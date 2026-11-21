// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'chat_message.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChatMessage {

 String get id; String get role; String get content; DateTime get timestamp; String? get model; bool get isStreaming; List<String>? get attachmentIds; List<Map<String, dynamic>>? get files;/// OR-aligned structured output items from the backend middleware.
/// Each item has a `type` (message, reasoning, code_interpreter, etc.).
 List<Map<String, dynamic>>? get output;/// Rich UI embed objects attached to this message.
 List<Map<String, dynamic>>? get embeds; Map<String, dynamic>? get metadata;@JsonKey(toJson: _statusHistoryToJson) List<ChatStatusUpdate> get statusHistory; List<String> get followUps;@JsonKey(toJson: _codeExecutionsToJson) List<ChatCodeExecution> get codeExecutions;@JsonKey(name: 'sources', fromJson: _sourceRefsFromJson, toJson: _sourceRefsToJson) List<ChatSourceReference> get sources; Map<String, dynamic>? get usage;@JsonKey(fromJson: _versionsFromJson, toJson: _versionsToJson) List<ChatMessageVersion> get versions;@JsonKey(fromJson: _chatMessageErrorFromJson, toJson: _chatMessageErrorToJson) ChatMessageError? get error;
/// Create a copy of ChatMessage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChatMessageCopyWith<ChatMessage> get copyWith => _$ChatMessageCopyWithImpl<ChatMessage>(this as ChatMessage, _$identity);

  /// Serializes this ChatMessage to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ChatMessage;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatMessage&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.role, _this.role) || other.role == _this.role)&&(identical(other.content, _this.content) || other.content == _this.content)&&(identical(other.timestamp, _this.timestamp) || other.timestamp == _this.timestamp)&&(identical(other.model, _this.model) || other.model == _this.model)&&(identical(other.isStreaming, _this.isStreaming) || other.isStreaming == _this.isStreaming)&&const DeepCollectionEquality().equals(other.attachmentIds, _this.attachmentIds)&&const DeepCollectionEquality().equals(other.files, _this.files)&&const DeepCollectionEquality().equals(other.output, _this.output)&&const DeepCollectionEquality().equals(other.embeds, _this.embeds)&&const DeepCollectionEquality().equals(other.metadata, _this.metadata)&&const DeepCollectionEquality().equals(other.statusHistory, _this.statusHistory)&&const DeepCollectionEquality().equals(other.followUps, _this.followUps)&&const DeepCollectionEquality().equals(other.codeExecutions, _this.codeExecutions)&&const DeepCollectionEquality().equals(other.sources, _this.sources)&&const DeepCollectionEquality().equals(other.usage, _this.usage)&&const DeepCollectionEquality().equals(other.versions, _this.versions)&&(identical(other.error, _this.error) || other.error == _this.error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ChatMessage;
  return Object.hash(runtimeType,_this.id,_this.role,_this.content,_this.timestamp,_this.model,_this.isStreaming,const DeepCollectionEquality().hash(_this.attachmentIds),const DeepCollectionEquality().hash(_this.files),const DeepCollectionEquality().hash(_this.output),const DeepCollectionEquality().hash(_this.embeds),const DeepCollectionEquality().hash(_this.metadata),const DeepCollectionEquality().hash(_this.statusHistory),const DeepCollectionEquality().hash(_this.followUps),const DeepCollectionEquality().hash(_this.codeExecutions),const DeepCollectionEquality().hash(_this.sources),const DeepCollectionEquality().hash(_this.usage),const DeepCollectionEquality().hash(_this.versions),_this.error);
}

@override
String toString() {
  final _this = this as ChatMessage;
  return 'ChatMessage(id: ${_this.id}, role: ${_this.role}, content: ${_this.content}, timestamp: ${_this.timestamp}, model: ${_this.model}, isStreaming: ${_this.isStreaming}, attachmentIds: ${_this.attachmentIds}, files: ${_this.files}, output: ${_this.output}, embeds: ${_this.embeds}, metadata: ${_this.metadata}, statusHistory: ${_this.statusHistory}, followUps: ${_this.followUps}, codeExecutions: ${_this.codeExecutions}, sources: ${_this.sources}, usage: ${_this.usage}, versions: ${_this.versions}, error: ${_this.error})';
}


}

/// @nodoc
abstract mixin class $ChatMessageCopyWith<$Res>  {
  factory $ChatMessageCopyWith(ChatMessage value, $Res Function(ChatMessage) _then) = _$ChatMessageCopyWithImpl;
@useResult
$Res call({
 String id, String role, String content, DateTime timestamp, String? model, bool isStreaming, List<String>? attachmentIds, List<Map<String, dynamic>>? files, List<Map<String, dynamic>>? output, List<Map<String, dynamic>>? embeds, Map<String, dynamic>? metadata,@JsonKey(toJson: _statusHistoryToJson) List<ChatStatusUpdate> statusHistory, List<String> followUps,@JsonKey(toJson: _codeExecutionsToJson) List<ChatCodeExecution> codeExecutions,@JsonKey(name: 'sources', fromJson: _sourceRefsFromJson, toJson: _sourceRefsToJson) List<ChatSourceReference> sources, Map<String, dynamic>? usage,@JsonKey(fromJson: _versionsFromJson, toJson: _versionsToJson) List<ChatMessageVersion> versions,@JsonKey(fromJson: _chatMessageErrorFromJson, toJson: _chatMessageErrorToJson) ChatMessageError? error
});


$ChatMessageErrorCopyWith<$Res>? get error;

}
/// @nodoc
class _$ChatMessageCopyWithImpl<$Res>
    implements $ChatMessageCopyWith<$Res> {
  _$ChatMessageCopyWithImpl(this._self, this._then);

  final ChatMessage _self;
  final $Res Function(ChatMessage) _then;

/// Create a copy of ChatMessage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? role = null,Object? content = null,Object? timestamp = null,Object? model = freezed,Object? isStreaming = null,Object? attachmentIds = freezed,Object? files = freezed,Object? output = freezed,Object? embeds = freezed,Object? metadata = freezed,Object? statusHistory = null,Object? followUps = null,Object? codeExecutions = null,Object? sources = null,Object? usage = freezed,Object? versions = null,Object? error = freezed,}) {
  return _then(ChatMessage(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as DateTime,model: freezed == model ? _self.model : model // ignore: cast_nullable_to_non_nullable
as String?,isStreaming: null == isStreaming ? _self.isStreaming : isStreaming // ignore: cast_nullable_to_non_nullable
as bool,attachmentIds: freezed == attachmentIds ? _self.attachmentIds : attachmentIds // ignore: cast_nullable_to_non_nullable
as List<String>?,files: freezed == files ? _self.files : files // ignore: cast_nullable_to_non_nullable
as List<Map<String, dynamic>>?,output: freezed == output ? _self.output : output // ignore: cast_nullable_to_non_nullable
as List<Map<String, dynamic>>?,embeds: freezed == embeds ? _self.embeds : embeds // ignore: cast_nullable_to_non_nullable
as List<Map<String, dynamic>>?,metadata: freezed == metadata ? _self.metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,statusHistory: null == statusHistory ? _self.statusHistory : statusHistory // ignore: cast_nullable_to_non_nullable
as List<ChatStatusUpdate>,followUps: null == followUps ? _self.followUps : followUps // ignore: cast_nullable_to_non_nullable
as List<String>,codeExecutions: null == codeExecutions ? _self.codeExecutions : codeExecutions // ignore: cast_nullable_to_non_nullable
as List<ChatCodeExecution>,sources: null == sources ? _self.sources : sources // ignore: cast_nullable_to_non_nullable
as List<ChatSourceReference>,usage: freezed == usage ? _self.usage : usage // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,versions: null == versions ? _self.versions : versions // ignore: cast_nullable_to_non_nullable
as List<ChatMessageVersion>,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as ChatMessageError?,
  ));
}
/// Create a copy of ChatMessage
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChatMessageErrorCopyWith<$Res>? get error {
    if (_self.error == null) {
    return null;
  }

  return $ChatMessageErrorCopyWith<$Res>(_self.error!, (value) {
    return _then(_self.copyWith(error: value));
  });
}
}


/// Adds pattern-matching-related methods to [ChatMessage].
extension ChatMessagePatterns on ChatMessage {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChatMessage value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChatMessage() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChatMessage value)  $default,){
final _that = this;
switch (_that) {
case _ChatMessage():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChatMessage value)?  $default,){
final _that = this;
switch (_that) {
case _ChatMessage() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String role,  String content,  DateTime timestamp,  String? model,  bool isStreaming,  List<String>? attachmentIds,  List<Map<String, dynamic>>? files,  List<Map<String, dynamic>>? output,  List<Map<String, dynamic>>? embeds,  Map<String, dynamic>? metadata, @JsonKey(toJson: _statusHistoryToJson)  List<ChatStatusUpdate> statusHistory,  List<String> followUps, @JsonKey(toJson: _codeExecutionsToJson)  List<ChatCodeExecution> codeExecutions, @JsonKey(name: 'sources', fromJson: _sourceRefsFromJson, toJson: _sourceRefsToJson)  List<ChatSourceReference> sources,  Map<String, dynamic>? usage, @JsonKey(fromJson: _versionsFromJson, toJson: _versionsToJson)  List<ChatMessageVersion> versions, @JsonKey(fromJson: _chatMessageErrorFromJson, toJson: _chatMessageErrorToJson)  ChatMessageError? error)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChatMessage() when $default != null:
return $default(_that.id,_that.role,_that.content,_that.timestamp,_that.model,_that.isStreaming,_that.attachmentIds,_that.files,_that.output,_that.embeds,_that.metadata,_that.statusHistory,_that.followUps,_that.codeExecutions,_that.sources,_that.usage,_that.versions,_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String role,  String content,  DateTime timestamp,  String? model,  bool isStreaming,  List<String>? attachmentIds,  List<Map<String, dynamic>>? files,  List<Map<String, dynamic>>? output,  List<Map<String, dynamic>>? embeds,  Map<String, dynamic>? metadata, @JsonKey(toJson: _statusHistoryToJson)  List<ChatStatusUpdate> statusHistory,  List<String> followUps, @JsonKey(toJson: _codeExecutionsToJson)  List<ChatCodeExecution> codeExecutions, @JsonKey(name: 'sources', fromJson: _sourceRefsFromJson, toJson: _sourceRefsToJson)  List<ChatSourceReference> sources,  Map<String, dynamic>? usage, @JsonKey(fromJson: _versionsFromJson, toJson: _versionsToJson)  List<ChatMessageVersion> versions, @JsonKey(fromJson: _chatMessageErrorFromJson, toJson: _chatMessageErrorToJson)  ChatMessageError? error)  $default,) {final _that = this;
switch (_that) {
case _ChatMessage():
return $default(_that.id,_that.role,_that.content,_that.timestamp,_that.model,_that.isStreaming,_that.attachmentIds,_that.files,_that.output,_that.embeds,_that.metadata,_that.statusHistory,_that.followUps,_that.codeExecutions,_that.sources,_that.usage,_that.versions,_that.error);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String role,  String content,  DateTime timestamp,  String? model,  bool isStreaming,  List<String>? attachmentIds,  List<Map<String, dynamic>>? files,  List<Map<String, dynamic>>? output,  List<Map<String, dynamic>>? embeds,  Map<String, dynamic>? metadata, @JsonKey(toJson: _statusHistoryToJson)  List<ChatStatusUpdate> statusHistory,  List<String> followUps, @JsonKey(toJson: _codeExecutionsToJson)  List<ChatCodeExecution> codeExecutions, @JsonKey(name: 'sources', fromJson: _sourceRefsFromJson, toJson: _sourceRefsToJson)  List<ChatSourceReference> sources,  Map<String, dynamic>? usage, @JsonKey(fromJson: _versionsFromJson, toJson: _versionsToJson)  List<ChatMessageVersion> versions, @JsonKey(fromJson: _chatMessageErrorFromJson, toJson: _chatMessageErrorToJson)  ChatMessageError? error)?  $default,) {final _that = this;
switch (_that) {
case _ChatMessage() when $default != null:
return $default(_that.id,_that.role,_that.content,_that.timestamp,_that.model,_that.isStreaming,_that.attachmentIds,_that.files,_that.output,_that.embeds,_that.metadata,_that.statusHistory,_that.followUps,_that.codeExecutions,_that.sources,_that.usage,_that.versions,_that.error);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ChatMessage implements ChatMessage {
  const _ChatMessage({required this.id, required this.role, required this.content, required this.timestamp, this.model, this.isStreaming = false,  List<String>? attachmentIds,  List<Map<String, dynamic>>? files,  List<Map<String, dynamic>>? output,  List<Map<String, dynamic>>? embeds,  Map<String, dynamic>? metadata, @JsonKey(toJson: _statusHistoryToJson)  List<ChatStatusUpdate> statusHistory = const <ChatStatusUpdate>[],  List<String> followUps = const <String>[], @JsonKey(toJson: _codeExecutionsToJson)  List<ChatCodeExecution> codeExecutions = const <ChatCodeExecution>[], @JsonKey(name: 'sources', fromJson: _sourceRefsFromJson, toJson: _sourceRefsToJson)  List<ChatSourceReference> sources = const <ChatSourceReference>[],  Map<String, dynamic>? usage, @JsonKey(fromJson: _versionsFromJson, toJson: _versionsToJson)  List<ChatMessageVersion> versions = const <ChatMessageVersion>[], @JsonKey(fromJson: _chatMessageErrorFromJson, toJson: _chatMessageErrorToJson) this.error}): _attachmentIds = attachmentIds,_files = files,_output = output,_embeds = embeds,_metadata = metadata,_statusHistory = statusHistory,_followUps = followUps,_codeExecutions = codeExecutions,_sources = sources,_usage = usage,_versions = versions;
  factory _ChatMessage.fromJson(Map<String, dynamic> json) => _$ChatMessageFromJson(json);

@override final  String id;
@override final  String role;
@override final  String content;
@override final  DateTime timestamp;
@override final  String? model;
@override@JsonKey() final  bool isStreaming;
 final  List<String>? _attachmentIds;
@override List<String>? get attachmentIds {
  final value = _attachmentIds;
  if (value == null) return null;
  if (_attachmentIds is EqualUnmodifiableListView) return _attachmentIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<Map<String, dynamic>>? _files;
@override List<Map<String, dynamic>>? get files {
  final value = _files;
  if (value == null) return null;
  if (_files is EqualUnmodifiableListView) return _files;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

/// OR-aligned structured output items from the backend middleware.
/// Each item has a `type` (message, reasoning, code_interpreter, etc.).
 final  List<Map<String, dynamic>>? _output;
/// OR-aligned structured output items from the backend middleware.
/// Each item has a `type` (message, reasoning, code_interpreter, etc.).
@override List<Map<String, dynamic>>? get output {
  final value = _output;
  if (value == null) return null;
  if (_output is EqualUnmodifiableListView) return _output;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

/// Rich UI embed objects attached to this message.
 final  List<Map<String, dynamic>>? _embeds;
/// Rich UI embed objects attached to this message.
@override List<Map<String, dynamic>>? get embeds {
  final value = _embeds;
  if (value == null) return null;
  if (_embeds is EqualUnmodifiableListView) return _embeds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  Map<String, dynamic>? _metadata;
@override Map<String, dynamic>? get metadata {
  final value = _metadata;
  if (value == null) return null;
  if (_metadata is EqualUnmodifiableMapView) return _metadata;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

 final  List<ChatStatusUpdate> _statusHistory;
@override@JsonKey(toJson: _statusHistoryToJson) List<ChatStatusUpdate> get statusHistory {
  if (_statusHistory is EqualUnmodifiableListView) return _statusHistory;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_statusHistory);
}

 final  List<String> _followUps;
@override@JsonKey() List<String> get followUps {
  if (_followUps is EqualUnmodifiableListView) return _followUps;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_followUps);
}

 final  List<ChatCodeExecution> _codeExecutions;
@override@JsonKey(toJson: _codeExecutionsToJson) List<ChatCodeExecution> get codeExecutions {
  if (_codeExecutions is EqualUnmodifiableListView) return _codeExecutions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_codeExecutions);
}

 final  List<ChatSourceReference> _sources;
@override@JsonKey(name: 'sources', fromJson: _sourceRefsFromJson, toJson: _sourceRefsToJson) List<ChatSourceReference> get sources {
  if (_sources is EqualUnmodifiableListView) return _sources;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sources);
}

 final  Map<String, dynamic>? _usage;
@override Map<String, dynamic>? get usage {
  final value = _usage;
  if (value == null) return null;
  if (_usage is EqualUnmodifiableMapView) return _usage;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

 final  List<ChatMessageVersion> _versions;
@override@JsonKey(fromJson: _versionsFromJson, toJson: _versionsToJson) List<ChatMessageVersion> get versions {
  if (_versions is EqualUnmodifiableListView) return _versions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_versions);
}

@override@JsonKey(fromJson: _chatMessageErrorFromJson, toJson: _chatMessageErrorToJson) final  ChatMessageError? error;

/// Create a copy of ChatMessage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChatMessageCopyWith<_ChatMessage> get copyWith => __$ChatMessageCopyWithImpl<_ChatMessage>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChatMessageToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChatMessage&&(identical(other.id, id) || other.id == id)&&(identical(other.role, role) || other.role == role)&&(identical(other.content, content) || other.content == content)&&(identical(other.timestamp, timestamp) || other.timestamp == timestamp)&&(identical(other.model, model) || other.model == model)&&(identical(other.isStreaming, isStreaming) || other.isStreaming == isStreaming)&&const DeepCollectionEquality().equals(other.attachmentIds, _attachmentIds)&&const DeepCollectionEquality().equals(other.files, _files)&&const DeepCollectionEquality().equals(other.output, _output)&&const DeepCollectionEquality().equals(other.embeds, _embeds)&&const DeepCollectionEquality().equals(other.metadata, _metadata)&&const DeepCollectionEquality().equals(other.statusHistory, _statusHistory)&&const DeepCollectionEquality().equals(other.followUps, _followUps)&&const DeepCollectionEquality().equals(other.codeExecutions, _codeExecutions)&&const DeepCollectionEquality().equals(other.sources, _sources)&&const DeepCollectionEquality().equals(other.usage, _usage)&&const DeepCollectionEquality().equals(other.versions, _versions)&&(identical(other.error, error) || other.error == error));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,role,content,timestamp,model,isStreaming,const DeepCollectionEquality().hash(_attachmentIds),const DeepCollectionEquality().hash(_files),const DeepCollectionEquality().hash(_output),const DeepCollectionEquality().hash(_embeds),const DeepCollectionEquality().hash(_metadata),const DeepCollectionEquality().hash(_statusHistory),const DeepCollectionEquality().hash(_followUps),const DeepCollectionEquality().hash(_codeExecutions),const DeepCollectionEquality().hash(_sources),const DeepCollectionEquality().hash(_usage),const DeepCollectionEquality().hash(_versions),error);
}

@override
String toString() {
    return 'ChatMessage(id: $id, role: $role, content: $content, timestamp: $timestamp, model: $model, isStreaming: $isStreaming, attachmentIds: $attachmentIds, files: $files, output: $output, embeds: $embeds, metadata: $metadata, statusHistory: $statusHistory, followUps: $followUps, codeExecutions: $codeExecutions, sources: $sources, usage: $usage, versions: $versions, error: $error)';
}


}

/// @nodoc
abstract mixin class _$ChatMessageCopyWith<$Res> implements $ChatMessageCopyWith<$Res> {
  factory _$ChatMessageCopyWith(_ChatMessage value, $Res Function(_ChatMessage) _then) = __$ChatMessageCopyWithImpl;
@override @useResult
$Res call({
 String id, String role, String content, DateTime timestamp, String? model, bool isStreaming, List<String>? attachmentIds, List<Map<String, dynamic>>? files, List<Map<String, dynamic>>? output, List<Map<String, dynamic>>? embeds, Map<String, dynamic>? metadata,@JsonKey(toJson: _statusHistoryToJson) List<ChatStatusUpdate> statusHistory, List<String> followUps,@JsonKey(toJson: _codeExecutionsToJson) List<ChatCodeExecution> codeExecutions,@JsonKey(name: 'sources', fromJson: _sourceRefsFromJson, toJson: _sourceRefsToJson) List<ChatSourceReference> sources, Map<String, dynamic>? usage,@JsonKey(fromJson: _versionsFromJson, toJson: _versionsToJson) List<ChatMessageVersion> versions,@JsonKey(fromJson: _chatMessageErrorFromJson, toJson: _chatMessageErrorToJson) ChatMessageError? error
});


@override $ChatMessageErrorCopyWith<$Res>? get error;

}
/// @nodoc
class __$ChatMessageCopyWithImpl<$Res>
    implements _$ChatMessageCopyWith<$Res> {
  __$ChatMessageCopyWithImpl(this._self, this._then);

  final _ChatMessage _self;
  final $Res Function(_ChatMessage) _then;

/// Create a copy of ChatMessage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? role = null,Object? content = null,Object? timestamp = null,Object? model = freezed,Object? isStreaming = null,Object? attachmentIds = freezed,Object? files = freezed,Object? output = freezed,Object? embeds = freezed,Object? metadata = freezed,Object? statusHistory = null,Object? followUps = null,Object? codeExecutions = null,Object? sources = null,Object? usage = freezed,Object? versions = null,Object? error = freezed,}) {
  return _then(_ChatMessage(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as DateTime,model: freezed == model ? _self.model : model // ignore: cast_nullable_to_non_nullable
as String?,isStreaming: null == isStreaming ? _self.isStreaming : isStreaming // ignore: cast_nullable_to_non_nullable
as bool,attachmentIds: freezed == attachmentIds ? _self._attachmentIds : attachmentIds // ignore: cast_nullable_to_non_nullable
as List<String>?,files: freezed == files ? _self._files : files // ignore: cast_nullable_to_non_nullable
as List<Map<String, dynamic>>?,output: freezed == output ? _self._output : output // ignore: cast_nullable_to_non_nullable
as List<Map<String, dynamic>>?,embeds: freezed == embeds ? _self._embeds : embeds // ignore: cast_nullable_to_non_nullable
as List<Map<String, dynamic>>?,metadata: freezed == metadata ? _self._metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,statusHistory: null == statusHistory ? _self._statusHistory : statusHistory // ignore: cast_nullable_to_non_nullable
as List<ChatStatusUpdate>,followUps: null == followUps ? _self._followUps : followUps // ignore: cast_nullable_to_non_nullable
as List<String>,codeExecutions: null == codeExecutions ? _self._codeExecutions : codeExecutions // ignore: cast_nullable_to_non_nullable
as List<ChatCodeExecution>,sources: null == sources ? _self._sources : sources // ignore: cast_nullable_to_non_nullable
as List<ChatSourceReference>,usage: freezed == usage ? _self._usage : usage // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,versions: null == versions ? _self._versions : versions // ignore: cast_nullable_to_non_nullable
as List<ChatMessageVersion>,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as ChatMessageError?,
  ));
}

/// Create a copy of ChatMessage
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChatMessageErrorCopyWith<$Res>? get error {
    if (_self.error == null) {
    return null;
  }

  return $ChatMessageErrorCopyWith<$Res>(_self.error!, (value) {
    return _then(_self.copyWith(error: value));
  });
}
}


/// @nodoc
mixin _$ChatMessageError {

/// The error message content
@JsonKey(fromJson: _nullableString) String? get content;
/// Create a copy of ChatMessageError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChatMessageErrorCopyWith<ChatMessageError> get copyWith => _$ChatMessageErrorCopyWithImpl<ChatMessageError>(this as ChatMessageError, _$identity);

  /// Serializes this ChatMessageError to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ChatMessageError;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatMessageError&&(identical(other.content, _this.content) || other.content == _this.content));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ChatMessageError;
  return Object.hash(runtimeType,_this.content);
}

@override
String toString() {
  final _this = this as ChatMessageError;
  return 'ChatMessageError(content: ${_this.content})';
}


}

/// @nodoc
abstract mixin class $ChatMessageErrorCopyWith<$Res>  {
  factory $ChatMessageErrorCopyWith(ChatMessageError value, $Res Function(ChatMessageError) _then) = _$ChatMessageErrorCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: _nullableString) String? content
});




}
/// @nodoc
class _$ChatMessageErrorCopyWithImpl<$Res>
    implements $ChatMessageErrorCopyWith<$Res> {
  _$ChatMessageErrorCopyWithImpl(this._self, this._then);

  final ChatMessageError _self;
  final $Res Function(ChatMessageError) _then;

/// Create a copy of ChatMessageError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? content = freezed,}) {
  return _then(ChatMessageError(
content: freezed == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ChatMessageError].
extension ChatMessageErrorPatterns on ChatMessageError {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChatMessageError value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChatMessageError() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChatMessageError value)  $default,){
final _that = this;
switch (_that) {
case _ChatMessageError():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChatMessageError value)?  $default,){
final _that = this;
switch (_that) {
case _ChatMessageError() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _nullableString)  String? content)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChatMessageError() when $default != null:
return $default(_that.content);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _nullableString)  String? content)  $default,) {final _that = this;
switch (_that) {
case _ChatMessageError():
return $default(_that.content);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: _nullableString)  String? content)?  $default,) {final _that = this;
switch (_that) {
case _ChatMessageError() when $default != null:
return $default(_that.content);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ChatMessageError implements ChatMessageError {
  const _ChatMessageError({@JsonKey(fromJson: _nullableString) this.content});
  factory _ChatMessageError.fromJson(Map<String, dynamic> json) => _$ChatMessageErrorFromJson(json);

/// The error message content
@override@JsonKey(fromJson: _nullableString) final  String? content;

/// Create a copy of ChatMessageError
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChatMessageErrorCopyWith<_ChatMessageError> get copyWith => __$ChatMessageErrorCopyWithImpl<_ChatMessageError>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChatMessageErrorToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChatMessageError&&(identical(other.content, content) || other.content == content));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,content);
}

@override
String toString() {
    return 'ChatMessageError(content: $content)';
}


}

/// @nodoc
abstract mixin class _$ChatMessageErrorCopyWith<$Res> implements $ChatMessageErrorCopyWith<$Res> {
  factory _$ChatMessageErrorCopyWith(_ChatMessageError value, $Res Function(_ChatMessageError) _then) = __$ChatMessageErrorCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: _nullableString) String? content
});




}
/// @nodoc
class __$ChatMessageErrorCopyWithImpl<$Res>
    implements _$ChatMessageErrorCopyWith<$Res> {
  __$ChatMessageErrorCopyWithImpl(this._self, this._then);

  final _ChatMessageError _self;
  final $Res Function(_ChatMessageError) _then;

/// Create a copy of ChatMessageError
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? content = freezed,}) {
  return _then(_ChatMessageError(
content: freezed == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$ChatMessageVersion {

 String get id; String get content; DateTime get timestamp; String? get model; String? get modelName; List<Map<String, dynamic>>? get files; List<Map<String, dynamic>>? get output; List<Map<String, dynamic>>? get embeds;@JsonKey(name: 'sources', fromJson: _sourceRefsFromJson, toJson: _sourceRefsToJson) List<ChatSourceReference> get sources; List<String> get followUps;@JsonKey(toJson: _codeExecutionsToJson) List<ChatCodeExecution> get codeExecutions; Map<String, dynamic>? get usage;@JsonKey(fromJson: _chatMessageErrorFromJson, toJson: _chatMessageErrorToJson) ChatMessageError? get error;/// Which model slot of a multi-model turn produced this alternative. Null
/// when the stored message carries no `modelIdx`.
@JsonKey(fromJson: _safeInt) int? get modelIdx;/// Open WebUI's merged-response object (`{status, content}`) stored on
/// this alternative, verbatim.
@JsonKey(fromJson: _safeJsonMap) Map<String, dynamic>? get merged;
/// Create a copy of ChatMessageVersion
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChatMessageVersionCopyWith<ChatMessageVersion> get copyWith => _$ChatMessageVersionCopyWithImpl<ChatMessageVersion>(this as ChatMessageVersion, _$identity);

  /// Serializes this ChatMessageVersion to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ChatMessageVersion;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatMessageVersion&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.content, _this.content) || other.content == _this.content)&&(identical(other.timestamp, _this.timestamp) || other.timestamp == _this.timestamp)&&(identical(other.model, _this.model) || other.model == _this.model)&&(identical(other.modelName, _this.modelName) || other.modelName == _this.modelName)&&const DeepCollectionEquality().equals(other.files, _this.files)&&const DeepCollectionEquality().equals(other.output, _this.output)&&const DeepCollectionEquality().equals(other.embeds, _this.embeds)&&const DeepCollectionEquality().equals(other.sources, _this.sources)&&const DeepCollectionEquality().equals(other.followUps, _this.followUps)&&const DeepCollectionEquality().equals(other.codeExecutions, _this.codeExecutions)&&const DeepCollectionEquality().equals(other.usage, _this.usage)&&(identical(other.error, _this.error) || other.error == _this.error)&&(identical(other.modelIdx, _this.modelIdx) || other.modelIdx == _this.modelIdx)&&const DeepCollectionEquality().equals(other.merged, _this.merged));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ChatMessageVersion;
  return Object.hash(runtimeType,_this.id,_this.content,_this.timestamp,_this.model,_this.modelName,const DeepCollectionEquality().hash(_this.files),const DeepCollectionEquality().hash(_this.output),const DeepCollectionEquality().hash(_this.embeds),const DeepCollectionEquality().hash(_this.sources),const DeepCollectionEquality().hash(_this.followUps),const DeepCollectionEquality().hash(_this.codeExecutions),const DeepCollectionEquality().hash(_this.usage),_this.error,_this.modelIdx,const DeepCollectionEquality().hash(_this.merged));
}

@override
String toString() {
  final _this = this as ChatMessageVersion;
  return 'ChatMessageVersion(id: ${_this.id}, content: ${_this.content}, timestamp: ${_this.timestamp}, model: ${_this.model}, modelName: ${_this.modelName}, files: ${_this.files}, output: ${_this.output}, embeds: ${_this.embeds}, sources: ${_this.sources}, followUps: ${_this.followUps}, codeExecutions: ${_this.codeExecutions}, usage: ${_this.usage}, error: ${_this.error}, modelIdx: ${_this.modelIdx}, merged: ${_this.merged})';
}


}

/// @nodoc
abstract mixin class $ChatMessageVersionCopyWith<$Res>  {
  factory $ChatMessageVersionCopyWith(ChatMessageVersion value, $Res Function(ChatMessageVersion) _then) = _$ChatMessageVersionCopyWithImpl;
@useResult
$Res call({
 String id, String content, DateTime timestamp, String? model, String? modelName, List<Map<String, dynamic>>? files, List<Map<String, dynamic>>? output, List<Map<String, dynamic>>? embeds,@JsonKey(name: 'sources', fromJson: _sourceRefsFromJson, toJson: _sourceRefsToJson) List<ChatSourceReference> sources, List<String> followUps,@JsonKey(toJson: _codeExecutionsToJson) List<ChatCodeExecution> codeExecutions, Map<String, dynamic>? usage,@JsonKey(fromJson: _chatMessageErrorFromJson, toJson: _chatMessageErrorToJson) ChatMessageError? error,@JsonKey(fromJson: _safeInt) int? modelIdx,@JsonKey(fromJson: _safeJsonMap) Map<String, dynamic>? merged
});


$ChatMessageErrorCopyWith<$Res>? get error;

}
/// @nodoc
class _$ChatMessageVersionCopyWithImpl<$Res>
    implements $ChatMessageVersionCopyWith<$Res> {
  _$ChatMessageVersionCopyWithImpl(this._self, this._then);

  final ChatMessageVersion _self;
  final $Res Function(ChatMessageVersion) _then;

/// Create a copy of ChatMessageVersion
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? content = null,Object? timestamp = null,Object? model = freezed,Object? modelName = freezed,Object? files = freezed,Object? output = freezed,Object? embeds = freezed,Object? sources = null,Object? followUps = null,Object? codeExecutions = null,Object? usage = freezed,Object? error = freezed,Object? modelIdx = freezed,Object? merged = freezed,}) {
  return _then(ChatMessageVersion(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as DateTime,model: freezed == model ? _self.model : model // ignore: cast_nullable_to_non_nullable
as String?,modelName: freezed == modelName ? _self.modelName : modelName // ignore: cast_nullable_to_non_nullable
as String?,files: freezed == files ? _self.files : files // ignore: cast_nullable_to_non_nullable
as List<Map<String, dynamic>>?,output: freezed == output ? _self.output : output // ignore: cast_nullable_to_non_nullable
as List<Map<String, dynamic>>?,embeds: freezed == embeds ? _self.embeds : embeds // ignore: cast_nullable_to_non_nullable
as List<Map<String, dynamic>>?,sources: null == sources ? _self.sources : sources // ignore: cast_nullable_to_non_nullable
as List<ChatSourceReference>,followUps: null == followUps ? _self.followUps : followUps // ignore: cast_nullable_to_non_nullable
as List<String>,codeExecutions: null == codeExecutions ? _self.codeExecutions : codeExecutions // ignore: cast_nullable_to_non_nullable
as List<ChatCodeExecution>,usage: freezed == usage ? _self.usage : usage // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as ChatMessageError?,modelIdx: freezed == modelIdx ? _self.modelIdx : modelIdx // ignore: cast_nullable_to_non_nullable
as int?,merged: freezed == merged ? _self.merged : merged // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,
  ));
}
/// Create a copy of ChatMessageVersion
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChatMessageErrorCopyWith<$Res>? get error {
    if (_self.error == null) {
    return null;
  }

  return $ChatMessageErrorCopyWith<$Res>(_self.error!, (value) {
    return _then(_self.copyWith(error: value));
  });
}
}


/// Adds pattern-matching-related methods to [ChatMessageVersion].
extension ChatMessageVersionPatterns on ChatMessageVersion {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChatMessageVersion value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChatMessageVersion() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChatMessageVersion value)  $default,){
final _that = this;
switch (_that) {
case _ChatMessageVersion():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChatMessageVersion value)?  $default,){
final _that = this;
switch (_that) {
case _ChatMessageVersion() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String content,  DateTime timestamp,  String? model,  String? modelName,  List<Map<String, dynamic>>? files,  List<Map<String, dynamic>>? output,  List<Map<String, dynamic>>? embeds, @JsonKey(name: 'sources', fromJson: _sourceRefsFromJson, toJson: _sourceRefsToJson)  List<ChatSourceReference> sources,  List<String> followUps, @JsonKey(toJson: _codeExecutionsToJson)  List<ChatCodeExecution> codeExecutions,  Map<String, dynamic>? usage, @JsonKey(fromJson: _chatMessageErrorFromJson, toJson: _chatMessageErrorToJson)  ChatMessageError? error, @JsonKey(fromJson: _safeInt)  int? modelIdx, @JsonKey(fromJson: _safeJsonMap)  Map<String, dynamic>? merged)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChatMessageVersion() when $default != null:
return $default(_that.id,_that.content,_that.timestamp,_that.model,_that.modelName,_that.files,_that.output,_that.embeds,_that.sources,_that.followUps,_that.codeExecutions,_that.usage,_that.error,_that.modelIdx,_that.merged);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String content,  DateTime timestamp,  String? model,  String? modelName,  List<Map<String, dynamic>>? files,  List<Map<String, dynamic>>? output,  List<Map<String, dynamic>>? embeds, @JsonKey(name: 'sources', fromJson: _sourceRefsFromJson, toJson: _sourceRefsToJson)  List<ChatSourceReference> sources,  List<String> followUps, @JsonKey(toJson: _codeExecutionsToJson)  List<ChatCodeExecution> codeExecutions,  Map<String, dynamic>? usage, @JsonKey(fromJson: _chatMessageErrorFromJson, toJson: _chatMessageErrorToJson)  ChatMessageError? error, @JsonKey(fromJson: _safeInt)  int? modelIdx, @JsonKey(fromJson: _safeJsonMap)  Map<String, dynamic>? merged)  $default,) {final _that = this;
switch (_that) {
case _ChatMessageVersion():
return $default(_that.id,_that.content,_that.timestamp,_that.model,_that.modelName,_that.files,_that.output,_that.embeds,_that.sources,_that.followUps,_that.codeExecutions,_that.usage,_that.error,_that.modelIdx,_that.merged);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String content,  DateTime timestamp,  String? model,  String? modelName,  List<Map<String, dynamic>>? files,  List<Map<String, dynamic>>? output,  List<Map<String, dynamic>>? embeds, @JsonKey(name: 'sources', fromJson: _sourceRefsFromJson, toJson: _sourceRefsToJson)  List<ChatSourceReference> sources,  List<String> followUps, @JsonKey(toJson: _codeExecutionsToJson)  List<ChatCodeExecution> codeExecutions,  Map<String, dynamic>? usage, @JsonKey(fromJson: _chatMessageErrorFromJson, toJson: _chatMessageErrorToJson)  ChatMessageError? error, @JsonKey(fromJson: _safeInt)  int? modelIdx, @JsonKey(fromJson: _safeJsonMap)  Map<String, dynamic>? merged)?  $default,) {final _that = this;
switch (_that) {
case _ChatMessageVersion() when $default != null:
return $default(_that.id,_that.content,_that.timestamp,_that.model,_that.modelName,_that.files,_that.output,_that.embeds,_that.sources,_that.followUps,_that.codeExecutions,_that.usage,_that.error,_that.modelIdx,_that.merged);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ChatMessageVersion implements ChatMessageVersion {
  const _ChatMessageVersion({required this.id, required this.content, required this.timestamp, this.model, this.modelName,  List<Map<String, dynamic>>? files,  List<Map<String, dynamic>>? output,  List<Map<String, dynamic>>? embeds, @JsonKey(name: 'sources', fromJson: _sourceRefsFromJson, toJson: _sourceRefsToJson)  List<ChatSourceReference> sources = const <ChatSourceReference>[],  List<String> followUps = const <String>[], @JsonKey(toJson: _codeExecutionsToJson)  List<ChatCodeExecution> codeExecutions = const <ChatCodeExecution>[],  Map<String, dynamic>? usage, @JsonKey(fromJson: _chatMessageErrorFromJson, toJson: _chatMessageErrorToJson) this.error, @JsonKey(fromJson: _safeInt) this.modelIdx, @JsonKey(fromJson: _safeJsonMap)  Map<String, dynamic>? merged}): _files = files,_output = output,_embeds = embeds,_sources = sources,_followUps = followUps,_codeExecutions = codeExecutions,_usage = usage,_merged = merged;
  factory _ChatMessageVersion.fromJson(Map<String, dynamic> json) => _$ChatMessageVersionFromJson(json);

@override final  String id;
@override final  String content;
@override final  DateTime timestamp;
@override final  String? model;
@override final  String? modelName;
 final  List<Map<String, dynamic>>? _files;
@override List<Map<String, dynamic>>? get files {
  final value = _files;
  if (value == null) return null;
  if (_files is EqualUnmodifiableListView) return _files;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<Map<String, dynamic>>? _output;
@override List<Map<String, dynamic>>? get output {
  final value = _output;
  if (value == null) return null;
  if (_output is EqualUnmodifiableListView) return _output;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<Map<String, dynamic>>? _embeds;
@override List<Map<String, dynamic>>? get embeds {
  final value = _embeds;
  if (value == null) return null;
  if (_embeds is EqualUnmodifiableListView) return _embeds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<ChatSourceReference> _sources;
@override@JsonKey(name: 'sources', fromJson: _sourceRefsFromJson, toJson: _sourceRefsToJson) List<ChatSourceReference> get sources {
  if (_sources is EqualUnmodifiableListView) return _sources;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_sources);
}

 final  List<String> _followUps;
@override@JsonKey() List<String> get followUps {
  if (_followUps is EqualUnmodifiableListView) return _followUps;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_followUps);
}

 final  List<ChatCodeExecution> _codeExecutions;
@override@JsonKey(toJson: _codeExecutionsToJson) List<ChatCodeExecution> get codeExecutions {
  if (_codeExecutions is EqualUnmodifiableListView) return _codeExecutions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_codeExecutions);
}

 final  Map<String, dynamic>? _usage;
@override Map<String, dynamic>? get usage {
  final value = _usage;
  if (value == null) return null;
  if (_usage is EqualUnmodifiableMapView) return _usage;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

@override@JsonKey(fromJson: _chatMessageErrorFromJson, toJson: _chatMessageErrorToJson) final  ChatMessageError? error;
/// Which model slot of a multi-model turn produced this alternative. Null
/// when the stored message carries no `modelIdx`.
@override@JsonKey(fromJson: _safeInt) final  int? modelIdx;
/// Open WebUI's merged-response object (`{status, content}`) stored on
/// this alternative, verbatim.
 final  Map<String, dynamic>? _merged;
/// Open WebUI's merged-response object (`{status, content}`) stored on
/// this alternative, verbatim.
@override@JsonKey(fromJson: _safeJsonMap) Map<String, dynamic>? get merged {
  final value = _merged;
  if (value == null) return null;
  if (_merged is EqualUnmodifiableMapView) return _merged;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}


/// Create a copy of ChatMessageVersion
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChatMessageVersionCopyWith<_ChatMessageVersion> get copyWith => __$ChatMessageVersionCopyWithImpl<_ChatMessageVersion>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChatMessageVersionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChatMessageVersion&&(identical(other.id, id) || other.id == id)&&(identical(other.content, content) || other.content == content)&&(identical(other.timestamp, timestamp) || other.timestamp == timestamp)&&(identical(other.model, model) || other.model == model)&&(identical(other.modelName, modelName) || other.modelName == modelName)&&const DeepCollectionEquality().equals(other.files, _files)&&const DeepCollectionEquality().equals(other.output, _output)&&const DeepCollectionEquality().equals(other.embeds, _embeds)&&const DeepCollectionEquality().equals(other.sources, _sources)&&const DeepCollectionEquality().equals(other.followUps, _followUps)&&const DeepCollectionEquality().equals(other.codeExecutions, _codeExecutions)&&const DeepCollectionEquality().equals(other.usage, _usage)&&(identical(other.error, error) || other.error == error)&&(identical(other.modelIdx, modelIdx) || other.modelIdx == modelIdx)&&const DeepCollectionEquality().equals(other.merged, _merged));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,content,timestamp,model,modelName,const DeepCollectionEquality().hash(_files),const DeepCollectionEquality().hash(_output),const DeepCollectionEquality().hash(_embeds),const DeepCollectionEquality().hash(_sources),const DeepCollectionEquality().hash(_followUps),const DeepCollectionEquality().hash(_codeExecutions),const DeepCollectionEquality().hash(_usage),error,modelIdx,const DeepCollectionEquality().hash(_merged));
}

@override
String toString() {
    return 'ChatMessageVersion(id: $id, content: $content, timestamp: $timestamp, model: $model, modelName: $modelName, files: $files, output: $output, embeds: $embeds, sources: $sources, followUps: $followUps, codeExecutions: $codeExecutions, usage: $usage, error: $error, modelIdx: $modelIdx, merged: $merged)';
}


}

/// @nodoc
abstract mixin class _$ChatMessageVersionCopyWith<$Res> implements $ChatMessageVersionCopyWith<$Res> {
  factory _$ChatMessageVersionCopyWith(_ChatMessageVersion value, $Res Function(_ChatMessageVersion) _then) = __$ChatMessageVersionCopyWithImpl;
@override @useResult
$Res call({
 String id, String content, DateTime timestamp, String? model, String? modelName, List<Map<String, dynamic>>? files, List<Map<String, dynamic>>? output, List<Map<String, dynamic>>? embeds,@JsonKey(name: 'sources', fromJson: _sourceRefsFromJson, toJson: _sourceRefsToJson) List<ChatSourceReference> sources, List<String> followUps,@JsonKey(toJson: _codeExecutionsToJson) List<ChatCodeExecution> codeExecutions, Map<String, dynamic>? usage,@JsonKey(fromJson: _chatMessageErrorFromJson, toJson: _chatMessageErrorToJson) ChatMessageError? error,@JsonKey(fromJson: _safeInt) int? modelIdx,@JsonKey(fromJson: _safeJsonMap) Map<String, dynamic>? merged
});


@override $ChatMessageErrorCopyWith<$Res>? get error;

}
/// @nodoc
class __$ChatMessageVersionCopyWithImpl<$Res>
    implements _$ChatMessageVersionCopyWith<$Res> {
  __$ChatMessageVersionCopyWithImpl(this._self, this._then);

  final _ChatMessageVersion _self;
  final $Res Function(_ChatMessageVersion) _then;

/// Create a copy of ChatMessageVersion
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? content = null,Object? timestamp = null,Object? model = freezed,Object? modelName = freezed,Object? files = freezed,Object? output = freezed,Object? embeds = freezed,Object? sources = null,Object? followUps = null,Object? codeExecutions = null,Object? usage = freezed,Object? error = freezed,Object? modelIdx = freezed,Object? merged = freezed,}) {
  return _then(_ChatMessageVersion(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as DateTime,model: freezed == model ? _self.model : model // ignore: cast_nullable_to_non_nullable
as String?,modelName: freezed == modelName ? _self.modelName : modelName // ignore: cast_nullable_to_non_nullable
as String?,files: freezed == files ? _self._files : files // ignore: cast_nullable_to_non_nullable
as List<Map<String, dynamic>>?,output: freezed == output ? _self._output : output // ignore: cast_nullable_to_non_nullable
as List<Map<String, dynamic>>?,embeds: freezed == embeds ? _self._embeds : embeds // ignore: cast_nullable_to_non_nullable
as List<Map<String, dynamic>>?,sources: null == sources ? _self._sources : sources // ignore: cast_nullable_to_non_nullable
as List<ChatSourceReference>,followUps: null == followUps ? _self._followUps : followUps // ignore: cast_nullable_to_non_nullable
as List<String>,codeExecutions: null == codeExecutions ? _self._codeExecutions : codeExecutions // ignore: cast_nullable_to_non_nullable
as List<ChatCodeExecution>,usage: freezed == usage ? _self._usage : usage // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as ChatMessageError?,modelIdx: freezed == modelIdx ? _self.modelIdx : modelIdx // ignore: cast_nullable_to_non_nullable
as int?,merged: freezed == merged ? _self._merged : merged // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,
  ));
}

/// Create a copy of ChatMessageVersion
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChatMessageErrorCopyWith<$Res>? get error {
    if (_self.error == null) {
    return null;
  }

  return $ChatMessageErrorCopyWith<$Res>(_self.error!, (value) {
    return _then(_self.copyWith(error: value));
  });
}
}


/// @nodoc
mixin _$ChatStatusUpdate {

 String? get action; String? get description;@JsonKey(fromJson: _safeBool) bool? get done;@JsonKey(fromJson: _safeBool) bool? get hidden;@JsonKey(fromJson: _safeInt) int? get count; String? get query;@JsonKey(fromJson: _safeStringList, toJson: _stringListToJson) List<String> get queries;@JsonKey(fromJson: _safeStringList, toJson: _stringListToJson) List<String> get urls;@JsonKey(fromJson: _statusItemsFromJson, toJson: _statusItemsToJson) List<ChatStatusItem> get items;@JsonKey(name: 'timestamp', fromJson: _timestampFromJson, toJson: _timestampToJson) DateTime? get occurredAt;
/// Create a copy of ChatStatusUpdate
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChatStatusUpdateCopyWith<ChatStatusUpdate> get copyWith => _$ChatStatusUpdateCopyWithImpl<ChatStatusUpdate>(this as ChatStatusUpdate, _$identity);

  /// Serializes this ChatStatusUpdate to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ChatStatusUpdate;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatStatusUpdate&&(identical(other.action, _this.action) || other.action == _this.action)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.done, _this.done) || other.done == _this.done)&&(identical(other.hidden, _this.hidden) || other.hidden == _this.hidden)&&(identical(other.count, _this.count) || other.count == _this.count)&&(identical(other.query, _this.query) || other.query == _this.query)&&const DeepCollectionEquality().equals(other.queries, _this.queries)&&const DeepCollectionEquality().equals(other.urls, _this.urls)&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.occurredAt, _this.occurredAt) || other.occurredAt == _this.occurredAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ChatStatusUpdate;
  return Object.hash(runtimeType,_this.action,_this.description,_this.done,_this.hidden,_this.count,_this.query,const DeepCollectionEquality().hash(_this.queries),const DeepCollectionEquality().hash(_this.urls),const DeepCollectionEquality().hash(_this.items),_this.occurredAt);
}

@override
String toString() {
  final _this = this as ChatStatusUpdate;
  return 'ChatStatusUpdate(action: ${_this.action}, description: ${_this.description}, done: ${_this.done}, hidden: ${_this.hidden}, count: ${_this.count}, query: ${_this.query}, queries: ${_this.queries}, urls: ${_this.urls}, items: ${_this.items}, occurredAt: ${_this.occurredAt})';
}


}

/// @nodoc
abstract mixin class $ChatStatusUpdateCopyWith<$Res>  {
  factory $ChatStatusUpdateCopyWith(ChatStatusUpdate value, $Res Function(ChatStatusUpdate) _then) = _$ChatStatusUpdateCopyWithImpl;
@useResult
$Res call({
 String? action, String? description,@JsonKey(fromJson: _safeBool) bool? done,@JsonKey(fromJson: _safeBool) bool? hidden,@JsonKey(fromJson: _safeInt) int? count, String? query,@JsonKey(fromJson: _safeStringList, toJson: _stringListToJson) List<String> queries,@JsonKey(fromJson: _safeStringList, toJson: _stringListToJson) List<String> urls,@JsonKey(fromJson: _statusItemsFromJson, toJson: _statusItemsToJson) List<ChatStatusItem> items,@JsonKey(name: 'timestamp', fromJson: _timestampFromJson, toJson: _timestampToJson) DateTime? occurredAt
});




}
/// @nodoc
class _$ChatStatusUpdateCopyWithImpl<$Res>
    implements $ChatStatusUpdateCopyWith<$Res> {
  _$ChatStatusUpdateCopyWithImpl(this._self, this._then);

  final ChatStatusUpdate _self;
  final $Res Function(ChatStatusUpdate) _then;

/// Create a copy of ChatStatusUpdate
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? action = freezed,Object? description = freezed,Object? done = freezed,Object? hidden = freezed,Object? count = freezed,Object? query = freezed,Object? queries = null,Object? urls = null,Object? items = null,Object? occurredAt = freezed,}) {
  return _then(ChatStatusUpdate(
action: freezed == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,done: freezed == done ? _self.done : done // ignore: cast_nullable_to_non_nullable
as bool?,hidden: freezed == hidden ? _self.hidden : hidden // ignore: cast_nullable_to_non_nullable
as bool?,count: freezed == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int?,query: freezed == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String?,queries: null == queries ? _self.queries : queries // ignore: cast_nullable_to_non_nullable
as List<String>,urls: null == urls ? _self.urls : urls // ignore: cast_nullable_to_non_nullable
as List<String>,items: null == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as List<ChatStatusItem>,occurredAt: freezed == occurredAt ? _self.occurredAt : occurredAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [ChatStatusUpdate].
extension ChatStatusUpdatePatterns on ChatStatusUpdate {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChatStatusUpdate value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChatStatusUpdate() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChatStatusUpdate value)  $default,){
final _that = this;
switch (_that) {
case _ChatStatusUpdate():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChatStatusUpdate value)?  $default,){
final _that = this;
switch (_that) {
case _ChatStatusUpdate() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? action,  String? description, @JsonKey(fromJson: _safeBool)  bool? done, @JsonKey(fromJson: _safeBool)  bool? hidden, @JsonKey(fromJson: _safeInt)  int? count,  String? query, @JsonKey(fromJson: _safeStringList, toJson: _stringListToJson)  List<String> queries, @JsonKey(fromJson: _safeStringList, toJson: _stringListToJson)  List<String> urls, @JsonKey(fromJson: _statusItemsFromJson, toJson: _statusItemsToJson)  List<ChatStatusItem> items, @JsonKey(name: 'timestamp', fromJson: _timestampFromJson, toJson: _timestampToJson)  DateTime? occurredAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChatStatusUpdate() when $default != null:
return $default(_that.action,_that.description,_that.done,_that.hidden,_that.count,_that.query,_that.queries,_that.urls,_that.items,_that.occurredAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? action,  String? description, @JsonKey(fromJson: _safeBool)  bool? done, @JsonKey(fromJson: _safeBool)  bool? hidden, @JsonKey(fromJson: _safeInt)  int? count,  String? query, @JsonKey(fromJson: _safeStringList, toJson: _stringListToJson)  List<String> queries, @JsonKey(fromJson: _safeStringList, toJson: _stringListToJson)  List<String> urls, @JsonKey(fromJson: _statusItemsFromJson, toJson: _statusItemsToJson)  List<ChatStatusItem> items, @JsonKey(name: 'timestamp', fromJson: _timestampFromJson, toJson: _timestampToJson)  DateTime? occurredAt)  $default,) {final _that = this;
switch (_that) {
case _ChatStatusUpdate():
return $default(_that.action,_that.description,_that.done,_that.hidden,_that.count,_that.query,_that.queries,_that.urls,_that.items,_that.occurredAt);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? action,  String? description, @JsonKey(fromJson: _safeBool)  bool? done, @JsonKey(fromJson: _safeBool)  bool? hidden, @JsonKey(fromJson: _safeInt)  int? count,  String? query, @JsonKey(fromJson: _safeStringList, toJson: _stringListToJson)  List<String> queries, @JsonKey(fromJson: _safeStringList, toJson: _stringListToJson)  List<String> urls, @JsonKey(fromJson: _statusItemsFromJson, toJson: _statusItemsToJson)  List<ChatStatusItem> items, @JsonKey(name: 'timestamp', fromJson: _timestampFromJson, toJson: _timestampToJson)  DateTime? occurredAt)?  $default,) {final _that = this;
switch (_that) {
case _ChatStatusUpdate() when $default != null:
return $default(_that.action,_that.description,_that.done,_that.hidden,_that.count,_that.query,_that.queries,_that.urls,_that.items,_that.occurredAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ChatStatusUpdate implements ChatStatusUpdate {
  const _ChatStatusUpdate({this.action, this.description, @JsonKey(fromJson: _safeBool) this.done, @JsonKey(fromJson: _safeBool) this.hidden, @JsonKey(fromJson: _safeInt) this.count, this.query, @JsonKey(fromJson: _safeStringList, toJson: _stringListToJson)  List<String> queries = const <String>[], @JsonKey(fromJson: _safeStringList, toJson: _stringListToJson)  List<String> urls = const <String>[], @JsonKey(fromJson: _statusItemsFromJson, toJson: _statusItemsToJson)  List<ChatStatusItem> items = const <ChatStatusItem>[], @JsonKey(name: 'timestamp', fromJson: _timestampFromJson, toJson: _timestampToJson) this.occurredAt}): _queries = queries,_urls = urls,_items = items;
  factory _ChatStatusUpdate.fromJson(Map<String, dynamic> json) => _$ChatStatusUpdateFromJson(json);

@override final  String? action;
@override final  String? description;
@override@JsonKey(fromJson: _safeBool) final  bool? done;
@override@JsonKey(fromJson: _safeBool) final  bool? hidden;
@override@JsonKey(fromJson: _safeInt) final  int? count;
@override final  String? query;
 final  List<String> _queries;
@override@JsonKey(fromJson: _safeStringList, toJson: _stringListToJson) List<String> get queries {
  if (_queries is EqualUnmodifiableListView) return _queries;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_queries);
}

 final  List<String> _urls;
@override@JsonKey(fromJson: _safeStringList, toJson: _stringListToJson) List<String> get urls {
  if (_urls is EqualUnmodifiableListView) return _urls;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_urls);
}

 final  List<ChatStatusItem> _items;
@override@JsonKey(fromJson: _statusItemsFromJson, toJson: _statusItemsToJson) List<ChatStatusItem> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}

@override@JsonKey(name: 'timestamp', fromJson: _timestampFromJson, toJson: _timestampToJson) final  DateTime? occurredAt;

/// Create a copy of ChatStatusUpdate
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChatStatusUpdateCopyWith<_ChatStatusUpdate> get copyWith => __$ChatStatusUpdateCopyWithImpl<_ChatStatusUpdate>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChatStatusUpdateToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChatStatusUpdate&&(identical(other.action, action) || other.action == action)&&(identical(other.description, description) || other.description == description)&&(identical(other.done, done) || other.done == done)&&(identical(other.hidden, hidden) || other.hidden == hidden)&&(identical(other.count, count) || other.count == count)&&(identical(other.query, query) || other.query == query)&&const DeepCollectionEquality().equals(other.queries, _queries)&&const DeepCollectionEquality().equals(other.urls, _urls)&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.occurredAt, occurredAt) || other.occurredAt == occurredAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,action,description,done,hidden,count,query,const DeepCollectionEquality().hash(_queries),const DeepCollectionEquality().hash(_urls),const DeepCollectionEquality().hash(_items),occurredAt);
}

@override
String toString() {
    return 'ChatStatusUpdate(action: $action, description: $description, done: $done, hidden: $hidden, count: $count, query: $query, queries: $queries, urls: $urls, items: $items, occurredAt: $occurredAt)';
}


}

/// @nodoc
abstract mixin class _$ChatStatusUpdateCopyWith<$Res> implements $ChatStatusUpdateCopyWith<$Res> {
  factory _$ChatStatusUpdateCopyWith(_ChatStatusUpdate value, $Res Function(_ChatStatusUpdate) _then) = __$ChatStatusUpdateCopyWithImpl;
@override @useResult
$Res call({
 String? action, String? description,@JsonKey(fromJson: _safeBool) bool? done,@JsonKey(fromJson: _safeBool) bool? hidden,@JsonKey(fromJson: _safeInt) int? count, String? query,@JsonKey(fromJson: _safeStringList, toJson: _stringListToJson) List<String> queries,@JsonKey(fromJson: _safeStringList, toJson: _stringListToJson) List<String> urls,@JsonKey(fromJson: _statusItemsFromJson, toJson: _statusItemsToJson) List<ChatStatusItem> items,@JsonKey(name: 'timestamp', fromJson: _timestampFromJson, toJson: _timestampToJson) DateTime? occurredAt
});




}
/// @nodoc
class __$ChatStatusUpdateCopyWithImpl<$Res>
    implements _$ChatStatusUpdateCopyWith<$Res> {
  __$ChatStatusUpdateCopyWithImpl(this._self, this._then);

  final _ChatStatusUpdate _self;
  final $Res Function(_ChatStatusUpdate) _then;

/// Create a copy of ChatStatusUpdate
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? action = freezed,Object? description = freezed,Object? done = freezed,Object? hidden = freezed,Object? count = freezed,Object? query = freezed,Object? queries = null,Object? urls = null,Object? items = null,Object? occurredAt = freezed,}) {
  return _then(_ChatStatusUpdate(
action: freezed == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,done: freezed == done ? _self.done : done // ignore: cast_nullable_to_non_nullable
as bool?,hidden: freezed == hidden ? _self.hidden : hidden // ignore: cast_nullable_to_non_nullable
as bool?,count: freezed == count ? _self.count : count // ignore: cast_nullable_to_non_nullable
as int?,query: freezed == query ? _self.query : query // ignore: cast_nullable_to_non_nullable
as String?,queries: null == queries ? _self._queries : queries // ignore: cast_nullable_to_non_nullable
as List<String>,urls: null == urls ? _self._urls : urls // ignore: cast_nullable_to_non_nullable
as List<String>,items: null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<ChatStatusItem>,occurredAt: freezed == occurredAt ? _self.occurredAt : occurredAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}


/// @nodoc
mixin _$ChatStatusItem {

 String? get title; String? get link; String? get snippet;@JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) ChatStatusItemPresentation? get presentation; Map<String, dynamic>? get metadata;
/// Create a copy of ChatStatusItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChatStatusItemCopyWith<ChatStatusItem> get copyWith => _$ChatStatusItemCopyWithImpl<ChatStatusItem>(this as ChatStatusItem, _$identity);

  /// Serializes this ChatStatusItem to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ChatStatusItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatStatusItem&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.link, _this.link) || other.link == _this.link)&&(identical(other.snippet, _this.snippet) || other.snippet == _this.snippet)&&(identical(other.presentation, _this.presentation) || other.presentation == _this.presentation)&&const DeepCollectionEquality().equals(other.metadata, _this.metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ChatStatusItem;
  return Object.hash(runtimeType,_this.title,_this.link,_this.snippet,_this.presentation,const DeepCollectionEquality().hash(_this.metadata));
}

@override
String toString() {
  final _this = this as ChatStatusItem;
  return 'ChatStatusItem(title: ${_this.title}, link: ${_this.link}, snippet: ${_this.snippet}, presentation: ${_this.presentation}, metadata: ${_this.metadata})';
}


}

/// @nodoc
abstract mixin class $ChatStatusItemCopyWith<$Res>  {
  factory $ChatStatusItemCopyWith(ChatStatusItem value, $Res Function(ChatStatusItem) _then) = _$ChatStatusItemCopyWithImpl;
@useResult
$Res call({
 String? title, String? link, String? snippet,@JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) ChatStatusItemPresentation? presentation, Map<String, dynamic>? metadata
});




}
/// @nodoc
class _$ChatStatusItemCopyWithImpl<$Res>
    implements $ChatStatusItemCopyWith<$Res> {
  _$ChatStatusItemCopyWithImpl(this._self, this._then);

  final ChatStatusItem _self;
  final $Res Function(ChatStatusItem) _then;

/// Create a copy of ChatStatusItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = freezed,Object? link = freezed,Object? snippet = freezed,Object? presentation = freezed,Object? metadata = freezed,}) {
  return _then(ChatStatusItem(
title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,link: freezed == link ? _self.link : link // ignore: cast_nullable_to_non_nullable
as String?,snippet: freezed == snippet ? _self.snippet : snippet // ignore: cast_nullable_to_non_nullable
as String?,presentation: freezed == presentation ? _self.presentation : presentation // ignore: cast_nullable_to_non_nullable
as ChatStatusItemPresentation?,metadata: freezed == metadata ? _self.metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,
  ));
}

}


/// Adds pattern-matching-related methods to [ChatStatusItem].
extension ChatStatusItemPatterns on ChatStatusItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChatStatusItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChatStatusItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChatStatusItem value)  $default,){
final _that = this;
switch (_that) {
case _ChatStatusItem():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChatStatusItem value)?  $default,){
final _that = this;
switch (_that) {
case _ChatStatusItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? title,  String? link,  String? snippet, @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)  ChatStatusItemPresentation? presentation,  Map<String, dynamic>? metadata)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChatStatusItem() when $default != null:
return $default(_that.title,_that.link,_that.snippet,_that.presentation,_that.metadata);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? title,  String? link,  String? snippet, @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)  ChatStatusItemPresentation? presentation,  Map<String, dynamic>? metadata)  $default,) {final _that = this;
switch (_that) {
case _ChatStatusItem():
return $default(_that.title,_that.link,_that.snippet,_that.presentation,_that.metadata);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? title,  String? link,  String? snippet, @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue)  ChatStatusItemPresentation? presentation,  Map<String, dynamic>? metadata)?  $default,) {final _that = this;
switch (_that) {
case _ChatStatusItem() when $default != null:
return $default(_that.title,_that.link,_that.snippet,_that.presentation,_that.metadata);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ChatStatusItem implements ChatStatusItem {
  const _ChatStatusItem({this.title, this.link, this.snippet, @JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) this.presentation,  Map<String, dynamic>? metadata}): _metadata = metadata;
  factory _ChatStatusItem.fromJson(Map<String, dynamic> json) => _$ChatStatusItemFromJson(json);

@override final  String? title;
@override final  String? link;
@override final  String? snippet;
@override@JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) final  ChatStatusItemPresentation? presentation;
 final  Map<String, dynamic>? _metadata;
@override Map<String, dynamic>? get metadata {
  final value = _metadata;
  if (value == null) return null;
  if (_metadata is EqualUnmodifiableMapView) return _metadata;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}


/// Create a copy of ChatStatusItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChatStatusItemCopyWith<_ChatStatusItem> get copyWith => __$ChatStatusItemCopyWithImpl<_ChatStatusItem>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChatStatusItemToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChatStatusItem&&(identical(other.title, title) || other.title == title)&&(identical(other.link, link) || other.link == link)&&(identical(other.snippet, snippet) || other.snippet == snippet)&&(identical(other.presentation, presentation) || other.presentation == presentation)&&const DeepCollectionEquality().equals(other.metadata, _metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,title,link,snippet,presentation,const DeepCollectionEquality().hash(_metadata));
}

@override
String toString() {
    return 'ChatStatusItem(title: $title, link: $link, snippet: $snippet, presentation: $presentation, metadata: $metadata)';
}


}

/// @nodoc
abstract mixin class _$ChatStatusItemCopyWith<$Res> implements $ChatStatusItemCopyWith<$Res> {
  factory _$ChatStatusItemCopyWith(_ChatStatusItem value, $Res Function(_ChatStatusItem) _then) = __$ChatStatusItemCopyWithImpl;
@override @useResult
$Res call({
 String? title, String? link, String? snippet,@JsonKey(unknownEnumValue: JsonKey.nullForUndefinedEnumValue) ChatStatusItemPresentation? presentation, Map<String, dynamic>? metadata
});




}
/// @nodoc
class __$ChatStatusItemCopyWithImpl<$Res>
    implements _$ChatStatusItemCopyWith<$Res> {
  __$ChatStatusItemCopyWithImpl(this._self, this._then);

  final _ChatStatusItem _self;
  final $Res Function(_ChatStatusItem) _then;

/// Create a copy of ChatStatusItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = freezed,Object? link = freezed,Object? snippet = freezed,Object? presentation = freezed,Object? metadata = freezed,}) {
  return _then(_ChatStatusItem(
title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,link: freezed == link ? _self.link : link // ignore: cast_nullable_to_non_nullable
as String?,snippet: freezed == snippet ? _self.snippet : snippet // ignore: cast_nullable_to_non_nullable
as String?,presentation: freezed == presentation ? _self.presentation : presentation // ignore: cast_nullable_to_non_nullable
as ChatStatusItemPresentation?,metadata: freezed == metadata ? _self._metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,
  ));
}


}


/// @nodoc
mixin _$ChatCodeExecution {

@JsonKey(fromJson: _requiredString) String get id;@JsonKey(fromJson: _nullableString) String? get name;@JsonKey(fromJson: _nullableString) String? get language;@JsonKey(fromJson: _nullableString) String? get code;@JsonKey(fromJson: _safeCodeExecutionResult, toJson: _codeExecutionResultToJson) ChatCodeExecutionResult? get result;@JsonKey(fromJson: _safeJsonMap) Map<String, dynamic>? get metadata;
/// Create a copy of ChatCodeExecution
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChatCodeExecutionCopyWith<ChatCodeExecution> get copyWith => _$ChatCodeExecutionCopyWithImpl<ChatCodeExecution>(this as ChatCodeExecution, _$identity);

  /// Serializes this ChatCodeExecution to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ChatCodeExecution;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatCodeExecution&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.language, _this.language) || other.language == _this.language)&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.result, _this.result) || other.result == _this.result)&&const DeepCollectionEquality().equals(other.metadata, _this.metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ChatCodeExecution;
  return Object.hash(runtimeType,_this.id,_this.name,_this.language,_this.code,_this.result,const DeepCollectionEquality().hash(_this.metadata));
}

@override
String toString() {
  final _this = this as ChatCodeExecution;
  return 'ChatCodeExecution(id: ${_this.id}, name: ${_this.name}, language: ${_this.language}, code: ${_this.code}, result: ${_this.result}, metadata: ${_this.metadata})';
}


}

/// @nodoc
abstract mixin class $ChatCodeExecutionCopyWith<$Res>  {
  factory $ChatCodeExecutionCopyWith(ChatCodeExecution value, $Res Function(ChatCodeExecution) _then) = _$ChatCodeExecutionCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: _requiredString) String id,@JsonKey(fromJson: _nullableString) String? name,@JsonKey(fromJson: _nullableString) String? language,@JsonKey(fromJson: _nullableString) String? code,@JsonKey(fromJson: _safeCodeExecutionResult, toJson: _codeExecutionResultToJson) ChatCodeExecutionResult? result,@JsonKey(fromJson: _safeJsonMap) Map<String, dynamic>? metadata
});


$ChatCodeExecutionResultCopyWith<$Res>? get result;

}
/// @nodoc
class _$ChatCodeExecutionCopyWithImpl<$Res>
    implements $ChatCodeExecutionCopyWith<$Res> {
  _$ChatCodeExecutionCopyWithImpl(this._self, this._then);

  final ChatCodeExecution _self;
  final $Res Function(ChatCodeExecution) _then;

/// Create a copy of ChatCodeExecution
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = freezed,Object? language = freezed,Object? code = freezed,Object? result = freezed,Object? metadata = freezed,}) {
  return _then(ChatCodeExecution(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,language: freezed == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as String?,code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as ChatCodeExecutionResult?,metadata: freezed == metadata ? _self.metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,
  ));
}
/// Create a copy of ChatCodeExecution
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChatCodeExecutionResultCopyWith<$Res>? get result {
    if (_self.result == null) {
    return null;
  }

  return $ChatCodeExecutionResultCopyWith<$Res>(_self.result!, (value) {
    return _then(_self.copyWith(result: value));
  });
}
}


/// Adds pattern-matching-related methods to [ChatCodeExecution].
extension ChatCodeExecutionPatterns on ChatCodeExecution {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChatCodeExecution value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChatCodeExecution() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChatCodeExecution value)  $default,){
final _that = this;
switch (_that) {
case _ChatCodeExecution():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChatCodeExecution value)?  $default,){
final _that = this;
switch (_that) {
case _ChatCodeExecution() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _requiredString)  String id, @JsonKey(fromJson: _nullableString)  String? name, @JsonKey(fromJson: _nullableString)  String? language, @JsonKey(fromJson: _nullableString)  String? code, @JsonKey(fromJson: _safeCodeExecutionResult, toJson: _codeExecutionResultToJson)  ChatCodeExecutionResult? result, @JsonKey(fromJson: _safeJsonMap)  Map<String, dynamic>? metadata)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChatCodeExecution() when $default != null:
return $default(_that.id,_that.name,_that.language,_that.code,_that.result,_that.metadata);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _requiredString)  String id, @JsonKey(fromJson: _nullableString)  String? name, @JsonKey(fromJson: _nullableString)  String? language, @JsonKey(fromJson: _nullableString)  String? code, @JsonKey(fromJson: _safeCodeExecutionResult, toJson: _codeExecutionResultToJson)  ChatCodeExecutionResult? result, @JsonKey(fromJson: _safeJsonMap)  Map<String, dynamic>? metadata)  $default,) {final _that = this;
switch (_that) {
case _ChatCodeExecution():
return $default(_that.id,_that.name,_that.language,_that.code,_that.result,_that.metadata);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: _requiredString)  String id, @JsonKey(fromJson: _nullableString)  String? name, @JsonKey(fromJson: _nullableString)  String? language, @JsonKey(fromJson: _nullableString)  String? code, @JsonKey(fromJson: _safeCodeExecutionResult, toJson: _codeExecutionResultToJson)  ChatCodeExecutionResult? result, @JsonKey(fromJson: _safeJsonMap)  Map<String, dynamic>? metadata)?  $default,) {final _that = this;
switch (_that) {
case _ChatCodeExecution() when $default != null:
return $default(_that.id,_that.name,_that.language,_that.code,_that.result,_that.metadata);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ChatCodeExecution implements ChatCodeExecution {
  const _ChatCodeExecution({@JsonKey(fromJson: _requiredString) required this.id, @JsonKey(fromJson: _nullableString) this.name, @JsonKey(fromJson: _nullableString) this.language, @JsonKey(fromJson: _nullableString) this.code, @JsonKey(fromJson: _safeCodeExecutionResult, toJson: _codeExecutionResultToJson) this.result, @JsonKey(fromJson: _safeJsonMap)  Map<String, dynamic>? metadata}): _metadata = metadata;
  factory _ChatCodeExecution.fromJson(Map<String, dynamic> json) => _$ChatCodeExecutionFromJson(json);

@override@JsonKey(fromJson: _requiredString) final  String id;
@override@JsonKey(fromJson: _nullableString) final  String? name;
@override@JsonKey(fromJson: _nullableString) final  String? language;
@override@JsonKey(fromJson: _nullableString) final  String? code;
@override@JsonKey(fromJson: _safeCodeExecutionResult, toJson: _codeExecutionResultToJson) final  ChatCodeExecutionResult? result;
 final  Map<String, dynamic>? _metadata;
@override@JsonKey(fromJson: _safeJsonMap) Map<String, dynamic>? get metadata {
  final value = _metadata;
  if (value == null) return null;
  if (_metadata is EqualUnmodifiableMapView) return _metadata;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}


/// Create a copy of ChatCodeExecution
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChatCodeExecutionCopyWith<_ChatCodeExecution> get copyWith => __$ChatCodeExecutionCopyWithImpl<_ChatCodeExecution>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChatCodeExecutionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChatCodeExecution&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.language, language) || other.language == language)&&(identical(other.code, code) || other.code == code)&&(identical(other.result, result) || other.result == result)&&const DeepCollectionEquality().equals(other.metadata, _metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,language,code,result,const DeepCollectionEquality().hash(_metadata));
}

@override
String toString() {
    return 'ChatCodeExecution(id: $id, name: $name, language: $language, code: $code, result: $result, metadata: $metadata)';
}


}

/// @nodoc
abstract mixin class _$ChatCodeExecutionCopyWith<$Res> implements $ChatCodeExecutionCopyWith<$Res> {
  factory _$ChatCodeExecutionCopyWith(_ChatCodeExecution value, $Res Function(_ChatCodeExecution) _then) = __$ChatCodeExecutionCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: _requiredString) String id,@JsonKey(fromJson: _nullableString) String? name,@JsonKey(fromJson: _nullableString) String? language,@JsonKey(fromJson: _nullableString) String? code,@JsonKey(fromJson: _safeCodeExecutionResult, toJson: _codeExecutionResultToJson) ChatCodeExecutionResult? result,@JsonKey(fromJson: _safeJsonMap) Map<String, dynamic>? metadata
});


@override $ChatCodeExecutionResultCopyWith<$Res>? get result;

}
/// @nodoc
class __$ChatCodeExecutionCopyWithImpl<$Res>
    implements _$ChatCodeExecutionCopyWith<$Res> {
  __$ChatCodeExecutionCopyWithImpl(this._self, this._then);

  final _ChatCodeExecution _self;
  final $Res Function(_ChatCodeExecution) _then;

/// Create a copy of ChatCodeExecution
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = freezed,Object? language = freezed,Object? code = freezed,Object? result = freezed,Object? metadata = freezed,}) {
  return _then(_ChatCodeExecution(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,language: freezed == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as String?,code: freezed == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as ChatCodeExecutionResult?,metadata: freezed == metadata ? _self._metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,
  ));
}

/// Create a copy of ChatCodeExecution
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ChatCodeExecutionResultCopyWith<$Res>? get result {
    if (_self.result == null) {
    return null;
  }

  return $ChatCodeExecutionResultCopyWith<$Res>(_self.result!, (value) {
    return _then(_self.copyWith(result: value));
  });
}
}


/// @nodoc
mixin _$ChatCodeExecutionResult {

@JsonKey(fromJson: _nullableString) String? get output;@JsonKey(fromJson: _nullableString) String? get error;@JsonKey(fromJson: _executionFilesFromJson, toJson: _executionFilesToJson) List<ChatExecutionFile> get files;@JsonKey(fromJson: _safeJsonMap) Map<String, dynamic>? get metadata;
/// Create a copy of ChatCodeExecutionResult
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChatCodeExecutionResultCopyWith<ChatCodeExecutionResult> get copyWith => _$ChatCodeExecutionResultCopyWithImpl<ChatCodeExecutionResult>(this as ChatCodeExecutionResult, _$identity);

  /// Serializes this ChatCodeExecutionResult to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ChatCodeExecutionResult;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatCodeExecutionResult&&(identical(other.output, _this.output) || other.output == _this.output)&&(identical(other.error, _this.error) || other.error == _this.error)&&const DeepCollectionEquality().equals(other.files, _this.files)&&const DeepCollectionEquality().equals(other.metadata, _this.metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ChatCodeExecutionResult;
  return Object.hash(runtimeType,_this.output,_this.error,const DeepCollectionEquality().hash(_this.files),const DeepCollectionEquality().hash(_this.metadata));
}

@override
String toString() {
  final _this = this as ChatCodeExecutionResult;
  return 'ChatCodeExecutionResult(output: ${_this.output}, error: ${_this.error}, files: ${_this.files}, metadata: ${_this.metadata})';
}


}

/// @nodoc
abstract mixin class $ChatCodeExecutionResultCopyWith<$Res>  {
  factory $ChatCodeExecutionResultCopyWith(ChatCodeExecutionResult value, $Res Function(ChatCodeExecutionResult) _then) = _$ChatCodeExecutionResultCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: _nullableString) String? output,@JsonKey(fromJson: _nullableString) String? error,@JsonKey(fromJson: _executionFilesFromJson, toJson: _executionFilesToJson) List<ChatExecutionFile> files,@JsonKey(fromJson: _safeJsonMap) Map<String, dynamic>? metadata
});




}
/// @nodoc
class _$ChatCodeExecutionResultCopyWithImpl<$Res>
    implements $ChatCodeExecutionResultCopyWith<$Res> {
  _$ChatCodeExecutionResultCopyWithImpl(this._self, this._then);

  final ChatCodeExecutionResult _self;
  final $Res Function(ChatCodeExecutionResult) _then;

/// Create a copy of ChatCodeExecutionResult
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? output = freezed,Object? error = freezed,Object? files = null,Object? metadata = freezed,}) {
  return _then(ChatCodeExecutionResult(
output: freezed == output ? _self.output : output // ignore: cast_nullable_to_non_nullable
as String?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,files: null == files ? _self.files : files // ignore: cast_nullable_to_non_nullable
as List<ChatExecutionFile>,metadata: freezed == metadata ? _self.metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,
  ));
}

}


/// Adds pattern-matching-related methods to [ChatCodeExecutionResult].
extension ChatCodeExecutionResultPatterns on ChatCodeExecutionResult {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChatCodeExecutionResult value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChatCodeExecutionResult() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChatCodeExecutionResult value)  $default,){
final _that = this;
switch (_that) {
case _ChatCodeExecutionResult():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChatCodeExecutionResult value)?  $default,){
final _that = this;
switch (_that) {
case _ChatCodeExecutionResult() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _nullableString)  String? output, @JsonKey(fromJson: _nullableString)  String? error, @JsonKey(fromJson: _executionFilesFromJson, toJson: _executionFilesToJson)  List<ChatExecutionFile> files, @JsonKey(fromJson: _safeJsonMap)  Map<String, dynamic>? metadata)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChatCodeExecutionResult() when $default != null:
return $default(_that.output,_that.error,_that.files,_that.metadata);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _nullableString)  String? output, @JsonKey(fromJson: _nullableString)  String? error, @JsonKey(fromJson: _executionFilesFromJson, toJson: _executionFilesToJson)  List<ChatExecutionFile> files, @JsonKey(fromJson: _safeJsonMap)  Map<String, dynamic>? metadata)  $default,) {final _that = this;
switch (_that) {
case _ChatCodeExecutionResult():
return $default(_that.output,_that.error,_that.files,_that.metadata);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: _nullableString)  String? output, @JsonKey(fromJson: _nullableString)  String? error, @JsonKey(fromJson: _executionFilesFromJson, toJson: _executionFilesToJson)  List<ChatExecutionFile> files, @JsonKey(fromJson: _safeJsonMap)  Map<String, dynamic>? metadata)?  $default,) {final _that = this;
switch (_that) {
case _ChatCodeExecutionResult() when $default != null:
return $default(_that.output,_that.error,_that.files,_that.metadata);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ChatCodeExecutionResult implements ChatCodeExecutionResult {
  const _ChatCodeExecutionResult({@JsonKey(fromJson: _nullableString) this.output, @JsonKey(fromJson: _nullableString) this.error, @JsonKey(fromJson: _executionFilesFromJson, toJson: _executionFilesToJson)  List<ChatExecutionFile> files = const <ChatExecutionFile>[], @JsonKey(fromJson: _safeJsonMap)  Map<String, dynamic>? metadata}): _files = files,_metadata = metadata;
  factory _ChatCodeExecutionResult.fromJson(Map<String, dynamic> json) => _$ChatCodeExecutionResultFromJson(json);

@override@JsonKey(fromJson: _nullableString) final  String? output;
@override@JsonKey(fromJson: _nullableString) final  String? error;
 final  List<ChatExecutionFile> _files;
@override@JsonKey(fromJson: _executionFilesFromJson, toJson: _executionFilesToJson) List<ChatExecutionFile> get files {
  if (_files is EqualUnmodifiableListView) return _files;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_files);
}

 final  Map<String, dynamic>? _metadata;
@override@JsonKey(fromJson: _safeJsonMap) Map<String, dynamic>? get metadata {
  final value = _metadata;
  if (value == null) return null;
  if (_metadata is EqualUnmodifiableMapView) return _metadata;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}


/// Create a copy of ChatCodeExecutionResult
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChatCodeExecutionResultCopyWith<_ChatCodeExecutionResult> get copyWith => __$ChatCodeExecutionResultCopyWithImpl<_ChatCodeExecutionResult>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChatCodeExecutionResultToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChatCodeExecutionResult&&(identical(other.output, output) || other.output == output)&&(identical(other.error, error) || other.error == error)&&const DeepCollectionEquality().equals(other.files, _files)&&const DeepCollectionEquality().equals(other.metadata, _metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,output,error,const DeepCollectionEquality().hash(_files),const DeepCollectionEquality().hash(_metadata));
}

@override
String toString() {
    return 'ChatCodeExecutionResult(output: $output, error: $error, files: $files, metadata: $metadata)';
}


}

/// @nodoc
abstract mixin class _$ChatCodeExecutionResultCopyWith<$Res> implements $ChatCodeExecutionResultCopyWith<$Res> {
  factory _$ChatCodeExecutionResultCopyWith(_ChatCodeExecutionResult value, $Res Function(_ChatCodeExecutionResult) _then) = __$ChatCodeExecutionResultCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: _nullableString) String? output,@JsonKey(fromJson: _nullableString) String? error,@JsonKey(fromJson: _executionFilesFromJson, toJson: _executionFilesToJson) List<ChatExecutionFile> files,@JsonKey(fromJson: _safeJsonMap) Map<String, dynamic>? metadata
});




}
/// @nodoc
class __$ChatCodeExecutionResultCopyWithImpl<$Res>
    implements _$ChatCodeExecutionResultCopyWith<$Res> {
  __$ChatCodeExecutionResultCopyWithImpl(this._self, this._then);

  final _ChatCodeExecutionResult _self;
  final $Res Function(_ChatCodeExecutionResult) _then;

/// Create a copy of ChatCodeExecutionResult
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? output = freezed,Object? error = freezed,Object? files = null,Object? metadata = freezed,}) {
  return _then(_ChatCodeExecutionResult(
output: freezed == output ? _self.output : output // ignore: cast_nullable_to_non_nullable
as String?,error: freezed == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String?,files: null == files ? _self._files : files // ignore: cast_nullable_to_non_nullable
as List<ChatExecutionFile>,metadata: freezed == metadata ? _self._metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,
  ));
}


}


/// @nodoc
mixin _$ChatExecutionFile {

@JsonKey(fromJson: _nullableString) String? get name;@JsonKey(fromJson: _nullableString) String? get url;@JsonKey(fromJson: _safeJsonMap) Map<String, dynamic>? get metadata;
/// Create a copy of ChatExecutionFile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChatExecutionFileCopyWith<ChatExecutionFile> get copyWith => _$ChatExecutionFileCopyWithImpl<ChatExecutionFile>(this as ChatExecutionFile, _$identity);

  /// Serializes this ChatExecutionFile to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ChatExecutionFile;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatExecutionFile&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.url, _this.url) || other.url == _this.url)&&const DeepCollectionEquality().equals(other.metadata, _this.metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ChatExecutionFile;
  return Object.hash(runtimeType,_this.name,_this.url,const DeepCollectionEquality().hash(_this.metadata));
}

@override
String toString() {
  final _this = this as ChatExecutionFile;
  return 'ChatExecutionFile(name: ${_this.name}, url: ${_this.url}, metadata: ${_this.metadata})';
}


}

/// @nodoc
abstract mixin class $ChatExecutionFileCopyWith<$Res>  {
  factory $ChatExecutionFileCopyWith(ChatExecutionFile value, $Res Function(ChatExecutionFile) _then) = _$ChatExecutionFileCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: _nullableString) String? name,@JsonKey(fromJson: _nullableString) String? url,@JsonKey(fromJson: _safeJsonMap) Map<String, dynamic>? metadata
});




}
/// @nodoc
class _$ChatExecutionFileCopyWithImpl<$Res>
    implements $ChatExecutionFileCopyWith<$Res> {
  _$ChatExecutionFileCopyWithImpl(this._self, this._then);

  final ChatExecutionFile _self;
  final $Res Function(ChatExecutionFile) _then;

/// Create a copy of ChatExecutionFile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? name = freezed,Object? url = freezed,Object? metadata = freezed,}) {
  return _then(ChatExecutionFile(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,url: freezed == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String?,metadata: freezed == metadata ? _self.metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,
  ));
}

}


/// Adds pattern-matching-related methods to [ChatExecutionFile].
extension ChatExecutionFilePatterns on ChatExecutionFile {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChatExecutionFile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChatExecutionFile() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChatExecutionFile value)  $default,){
final _that = this;
switch (_that) {
case _ChatExecutionFile():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChatExecutionFile value)?  $default,){
final _that = this;
switch (_that) {
case _ChatExecutionFile() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _nullableString)  String? name, @JsonKey(fromJson: _nullableString)  String? url, @JsonKey(fromJson: _safeJsonMap)  Map<String, dynamic>? metadata)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChatExecutionFile() when $default != null:
return $default(_that.name,_that.url,_that.metadata);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _nullableString)  String? name, @JsonKey(fromJson: _nullableString)  String? url, @JsonKey(fromJson: _safeJsonMap)  Map<String, dynamic>? metadata)  $default,) {final _that = this;
switch (_that) {
case _ChatExecutionFile():
return $default(_that.name,_that.url,_that.metadata);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: _nullableString)  String? name, @JsonKey(fromJson: _nullableString)  String? url, @JsonKey(fromJson: _safeJsonMap)  Map<String, dynamic>? metadata)?  $default,) {final _that = this;
switch (_that) {
case _ChatExecutionFile() when $default != null:
return $default(_that.name,_that.url,_that.metadata);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ChatExecutionFile implements ChatExecutionFile {
  const _ChatExecutionFile({@JsonKey(fromJson: _nullableString) this.name, @JsonKey(fromJson: _nullableString) this.url, @JsonKey(fromJson: _safeJsonMap)  Map<String, dynamic>? metadata}): _metadata = metadata;
  factory _ChatExecutionFile.fromJson(Map<String, dynamic> json) => _$ChatExecutionFileFromJson(json);

@override@JsonKey(fromJson: _nullableString) final  String? name;
@override@JsonKey(fromJson: _nullableString) final  String? url;
 final  Map<String, dynamic>? _metadata;
@override@JsonKey(fromJson: _safeJsonMap) Map<String, dynamic>? get metadata {
  final value = _metadata;
  if (value == null) return null;
  if (_metadata is EqualUnmodifiableMapView) return _metadata;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}


/// Create a copy of ChatExecutionFile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChatExecutionFileCopyWith<_ChatExecutionFile> get copyWith => __$ChatExecutionFileCopyWithImpl<_ChatExecutionFile>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChatExecutionFileToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChatExecutionFile&&(identical(other.name, name) || other.name == name)&&(identical(other.url, url) || other.url == url)&&const DeepCollectionEquality().equals(other.metadata, _metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,name,url,const DeepCollectionEquality().hash(_metadata));
}

@override
String toString() {
    return 'ChatExecutionFile(name: $name, url: $url, metadata: $metadata)';
}


}

/// @nodoc
abstract mixin class _$ChatExecutionFileCopyWith<$Res> implements $ChatExecutionFileCopyWith<$Res> {
  factory _$ChatExecutionFileCopyWith(_ChatExecutionFile value, $Res Function(_ChatExecutionFile) _then) = __$ChatExecutionFileCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: _nullableString) String? name,@JsonKey(fromJson: _nullableString) String? url,@JsonKey(fromJson: _safeJsonMap) Map<String, dynamic>? metadata
});




}
/// @nodoc
class __$ChatExecutionFileCopyWithImpl<$Res>
    implements _$ChatExecutionFileCopyWith<$Res> {
  __$ChatExecutionFileCopyWithImpl(this._self, this._then);

  final _ChatExecutionFile _self;
  final $Res Function(_ChatExecutionFile) _then;

/// Create a copy of ChatExecutionFile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? name = freezed,Object? url = freezed,Object? metadata = freezed,}) {
  return _then(_ChatExecutionFile(
name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,url: freezed == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String?,metadata: freezed == metadata ? _self._metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,
  ));
}


}


/// @nodoc
mixin _$ChatSourceReference {

@JsonKey(fromJson: _nullableString) String? get id;@JsonKey(fromJson: _nullableString) String? get title;@JsonKey(fromJson: _nullableString) String? get url;@JsonKey(fromJson: _nullableString) String? get snippet;@JsonKey(fromJson: _nullableString) String? get type;@JsonKey(fromJson: _safeJsonMap) Map<String, dynamic>? get metadata;
/// Create a copy of ChatSourceReference
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ChatSourceReferenceCopyWith<ChatSourceReference> get copyWith => _$ChatSourceReferenceCopyWithImpl<ChatSourceReference>(this as ChatSourceReference, _$identity);

  /// Serializes this ChatSourceReference to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ChatSourceReference;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ChatSourceReference&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.url, _this.url) || other.url == _this.url)&&(identical(other.snippet, _this.snippet) || other.snippet == _this.snippet)&&(identical(other.type, _this.type) || other.type == _this.type)&&const DeepCollectionEquality().equals(other.metadata, _this.metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ChatSourceReference;
  return Object.hash(runtimeType,_this.id,_this.title,_this.url,_this.snippet,_this.type,const DeepCollectionEquality().hash(_this.metadata));
}

@override
String toString() {
  final _this = this as ChatSourceReference;
  return 'ChatSourceReference(id: ${_this.id}, title: ${_this.title}, url: ${_this.url}, snippet: ${_this.snippet}, type: ${_this.type}, metadata: ${_this.metadata})';
}


}

/// @nodoc
abstract mixin class $ChatSourceReferenceCopyWith<$Res>  {
  factory $ChatSourceReferenceCopyWith(ChatSourceReference value, $Res Function(ChatSourceReference) _then) = _$ChatSourceReferenceCopyWithImpl;
@useResult
$Res call({
@JsonKey(fromJson: _nullableString) String? id,@JsonKey(fromJson: _nullableString) String? title,@JsonKey(fromJson: _nullableString) String? url,@JsonKey(fromJson: _nullableString) String? snippet,@JsonKey(fromJson: _nullableString) String? type,@JsonKey(fromJson: _safeJsonMap) Map<String, dynamic>? metadata
});




}
/// @nodoc
class _$ChatSourceReferenceCopyWithImpl<$Res>
    implements $ChatSourceReferenceCopyWith<$Res> {
  _$ChatSourceReferenceCopyWithImpl(this._self, this._then);

  final ChatSourceReference _self;
  final $Res Function(ChatSourceReference) _then;

/// Create a copy of ChatSourceReference
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = freezed,Object? title = freezed,Object? url = freezed,Object? snippet = freezed,Object? type = freezed,Object? metadata = freezed,}) {
  return _then(ChatSourceReference(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,url: freezed == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String?,snippet: freezed == snippet ? _self.snippet : snippet // ignore: cast_nullable_to_non_nullable
as String?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,metadata: freezed == metadata ? _self.metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,
  ));
}

}


/// Adds pattern-matching-related methods to [ChatSourceReference].
extension ChatSourceReferencePatterns on ChatSourceReference {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ChatSourceReference value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ChatSourceReference() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ChatSourceReference value)  $default,){
final _that = this;
switch (_that) {
case _ChatSourceReference():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ChatSourceReference value)?  $default,){
final _that = this;
switch (_that) {
case _ChatSourceReference() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _nullableString)  String? id, @JsonKey(fromJson: _nullableString)  String? title, @JsonKey(fromJson: _nullableString)  String? url, @JsonKey(fromJson: _nullableString)  String? snippet, @JsonKey(fromJson: _nullableString)  String? type, @JsonKey(fromJson: _safeJsonMap)  Map<String, dynamic>? metadata)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ChatSourceReference() when $default != null:
return $default(_that.id,_that.title,_that.url,_that.snippet,_that.type,_that.metadata);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(fromJson: _nullableString)  String? id, @JsonKey(fromJson: _nullableString)  String? title, @JsonKey(fromJson: _nullableString)  String? url, @JsonKey(fromJson: _nullableString)  String? snippet, @JsonKey(fromJson: _nullableString)  String? type, @JsonKey(fromJson: _safeJsonMap)  Map<String, dynamic>? metadata)  $default,) {final _that = this;
switch (_that) {
case _ChatSourceReference():
return $default(_that.id,_that.title,_that.url,_that.snippet,_that.type,_that.metadata);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(fromJson: _nullableString)  String? id, @JsonKey(fromJson: _nullableString)  String? title, @JsonKey(fromJson: _nullableString)  String? url, @JsonKey(fromJson: _nullableString)  String? snippet, @JsonKey(fromJson: _nullableString)  String? type, @JsonKey(fromJson: _safeJsonMap)  Map<String, dynamic>? metadata)?  $default,) {final _that = this;
switch (_that) {
case _ChatSourceReference() when $default != null:
return $default(_that.id,_that.title,_that.url,_that.snippet,_that.type,_that.metadata);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ChatSourceReference implements ChatSourceReference {
  const _ChatSourceReference({@JsonKey(fromJson: _nullableString) this.id, @JsonKey(fromJson: _nullableString) this.title, @JsonKey(fromJson: _nullableString) this.url, @JsonKey(fromJson: _nullableString) this.snippet, @JsonKey(fromJson: _nullableString) this.type, @JsonKey(fromJson: _safeJsonMap)  Map<String, dynamic>? metadata}): _metadata = metadata;
  factory _ChatSourceReference.fromJson(Map<String, dynamic> json) => _$ChatSourceReferenceFromJson(json);

@override@JsonKey(fromJson: _nullableString) final  String? id;
@override@JsonKey(fromJson: _nullableString) final  String? title;
@override@JsonKey(fromJson: _nullableString) final  String? url;
@override@JsonKey(fromJson: _nullableString) final  String? snippet;
@override@JsonKey(fromJson: _nullableString) final  String? type;
 final  Map<String, dynamic>? _metadata;
@override@JsonKey(fromJson: _safeJsonMap) Map<String, dynamic>? get metadata {
  final value = _metadata;
  if (value == null) return null;
  if (_metadata is EqualUnmodifiableMapView) return _metadata;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}


/// Create a copy of ChatSourceReference
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ChatSourceReferenceCopyWith<_ChatSourceReference> get copyWith => __$ChatSourceReferenceCopyWithImpl<_ChatSourceReference>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ChatSourceReferenceToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ChatSourceReference&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.url, url) || other.url == url)&&(identical(other.snippet, snippet) || other.snippet == snippet)&&(identical(other.type, type) || other.type == type)&&const DeepCollectionEquality().equals(other.metadata, _metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,title,url,snippet,type,const DeepCollectionEquality().hash(_metadata));
}

@override
String toString() {
    return 'ChatSourceReference(id: $id, title: $title, url: $url, snippet: $snippet, type: $type, metadata: $metadata)';
}


}

/// @nodoc
abstract mixin class _$ChatSourceReferenceCopyWith<$Res> implements $ChatSourceReferenceCopyWith<$Res> {
  factory _$ChatSourceReferenceCopyWith(_ChatSourceReference value, $Res Function(_ChatSourceReference) _then) = __$ChatSourceReferenceCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(fromJson: _nullableString) String? id,@JsonKey(fromJson: _nullableString) String? title,@JsonKey(fromJson: _nullableString) String? url,@JsonKey(fromJson: _nullableString) String? snippet,@JsonKey(fromJson: _nullableString) String? type,@JsonKey(fromJson: _safeJsonMap) Map<String, dynamic>? metadata
});




}
/// @nodoc
class __$ChatSourceReferenceCopyWithImpl<$Res>
    implements _$ChatSourceReferenceCopyWith<$Res> {
  __$ChatSourceReferenceCopyWithImpl(this._self, this._then);

  final _ChatSourceReference _self;
  final $Res Function(_ChatSourceReference) _then;

/// Create a copy of ChatSourceReference
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = freezed,Object? title = freezed,Object? url = freezed,Object? snippet = freezed,Object? type = freezed,Object? metadata = freezed,}) {
  return _then(_ChatSourceReference(
id: freezed == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String?,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,url: freezed == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String?,snippet: freezed == snippet ? _self.snippet : snippet // ignore: cast_nullable_to_non_nullable
as String?,type: freezed == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as String?,metadata: freezed == metadata ? _self._metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,
  ));
}


}

// dart format on
