// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'knowledge_base.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$KnowledgeBase {

 String get id; String get name; String? get description; DateTime get createdAt; DateTime get updatedAt; int get itemCount; Map<String, dynamic> get metadata; String? get userId; List<Map<String, dynamic>> get accessGrants; bool get writeAccess;
/// Create a copy of KnowledgeBase
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$KnowledgeBaseCopyWith<KnowledgeBase> get copyWith => _$KnowledgeBaseCopyWithImpl<KnowledgeBase>(this as KnowledgeBase, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as KnowledgeBase;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is KnowledgeBase&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.itemCount, _this.itemCount) || other.itemCount == _this.itemCount)&&const DeepCollectionEquality().equals(other.metadata, _this.metadata)&&(identical(other.userId, _this.userId) || other.userId == _this.userId)&&const DeepCollectionEquality().equals(other.accessGrants, _this.accessGrants)&&(identical(other.writeAccess, _this.writeAccess) || other.writeAccess == _this.writeAccess));
}


@override
int get hashCode {
  final _this = this as KnowledgeBase;
  return Object.hash(runtimeType,_this.id,_this.name,_this.description,_this.createdAt,_this.updatedAt,_this.itemCount,const DeepCollectionEquality().hash(_this.metadata),_this.userId,const DeepCollectionEquality().hash(_this.accessGrants),_this.writeAccess);
}

@override
String toString() {
  final _this = this as KnowledgeBase;
  return 'KnowledgeBase(id: ${_this.id}, name: ${_this.name}, description: ${_this.description}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, itemCount: ${_this.itemCount}, metadata: ${_this.metadata}, userId: ${_this.userId}, accessGrants: ${_this.accessGrants}, writeAccess: ${_this.writeAccess})';
}


}

/// @nodoc
abstract mixin class $KnowledgeBaseCopyWith<$Res>  {
  factory $KnowledgeBaseCopyWith(KnowledgeBase value, $Res Function(KnowledgeBase) _then) = _$KnowledgeBaseCopyWithImpl;
@useResult
$Res call({
 String id, String name, String? description, DateTime createdAt, DateTime updatedAt, int itemCount, Map<String, dynamic> metadata, String? userId, List<Map<String, dynamic>> accessGrants, bool writeAccess
});




}
/// @nodoc
class _$KnowledgeBaseCopyWithImpl<$Res>
    implements $KnowledgeBaseCopyWith<$Res> {
  _$KnowledgeBaseCopyWithImpl(this._self, this._then);

  final KnowledgeBase _self;
  final $Res Function(KnowledgeBase) _then;

/// Create a copy of KnowledgeBase
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = freezed,Object? createdAt = null,Object? updatedAt = null,Object? itemCount = null,Object? metadata = null,Object? userId = freezed,Object? accessGrants = null,Object? writeAccess = null,}) {
  return _then(KnowledgeBase(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,itemCount: null == itemCount ? _self.itemCount : itemCount // ignore: cast_nullable_to_non_nullable
as int,metadata: null == metadata ? _self.metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,userId: freezed == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String?,accessGrants: null == accessGrants ? _self.accessGrants : accessGrants // ignore: cast_nullable_to_non_nullable
as List<Map<String, dynamic>>,writeAccess: null == writeAccess ? _self.writeAccess : writeAccess // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [KnowledgeBase].
extension KnowledgeBasePatterns on KnowledgeBase {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _KnowledgeBase value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _KnowledgeBase() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _KnowledgeBase value)  $default,){
final _that = this;
switch (_that) {
case _KnowledgeBase():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _KnowledgeBase value)?  $default,){
final _that = this;
switch (_that) {
case _KnowledgeBase() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String? description,  DateTime createdAt,  DateTime updatedAt,  int itemCount,  Map<String, dynamic> metadata,  String? userId,  List<Map<String, dynamic>> accessGrants,  bool writeAccess)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _KnowledgeBase() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.createdAt,_that.updatedAt,_that.itemCount,_that.metadata,_that.userId,_that.accessGrants,_that.writeAccess);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String? description,  DateTime createdAt,  DateTime updatedAt,  int itemCount,  Map<String, dynamic> metadata,  String? userId,  List<Map<String, dynamic>> accessGrants,  bool writeAccess)  $default,) {final _that = this;
switch (_that) {
case _KnowledgeBase():
return $default(_that.id,_that.name,_that.description,_that.createdAt,_that.updatedAt,_that.itemCount,_that.metadata,_that.userId,_that.accessGrants,_that.writeAccess);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String? description,  DateTime createdAt,  DateTime updatedAt,  int itemCount,  Map<String, dynamic> metadata,  String? userId,  List<Map<String, dynamic>> accessGrants,  bool writeAccess)?  $default,) {final _that = this;
switch (_that) {
case _KnowledgeBase() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.createdAt,_that.updatedAt,_that.itemCount,_that.metadata,_that.userId,_that.accessGrants,_that.writeAccess);case _:
  return null;

}
}

}

/// @nodoc


class _KnowledgeBase implements KnowledgeBase {
  const _KnowledgeBase({required this.id, required this.name, this.description, required this.createdAt, required this.updatedAt, this.itemCount = 0,  Map<String, dynamic> metadata = const {}, this.userId,  List<Map<String, dynamic>> accessGrants = const <Map<String, dynamic>>[], this.writeAccess = false}): _metadata = metadata,_accessGrants = accessGrants;
  

@override final  String id;
@override final  String name;
@override final  String? description;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;
@override@JsonKey() final  int itemCount;
 final  Map<String, dynamic> _metadata;
@override@JsonKey() Map<String, dynamic> get metadata {
  if (_metadata is EqualUnmodifiableMapView) return _metadata;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_metadata);
}

@override final  String? userId;
 final  List<Map<String, dynamic>> _accessGrants;
@override@JsonKey() List<Map<String, dynamic>> get accessGrants {
  if (_accessGrants is EqualUnmodifiableListView) return _accessGrants;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_accessGrants);
}

@override@JsonKey() final  bool writeAccess;

/// Create a copy of KnowledgeBase
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$KnowledgeBaseCopyWith<_KnowledgeBase> get copyWith => __$KnowledgeBaseCopyWithImpl<_KnowledgeBase>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _KnowledgeBase&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.itemCount, itemCount) || other.itemCount == itemCount)&&const DeepCollectionEquality().equals(other.metadata, _metadata)&&(identical(other.userId, userId) || other.userId == userId)&&const DeepCollectionEquality().equals(other.accessGrants, _accessGrants)&&(identical(other.writeAccess, writeAccess) || other.writeAccess == writeAccess));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,name,description,createdAt,updatedAt,itemCount,const DeepCollectionEquality().hash(_metadata),userId,const DeepCollectionEquality().hash(_accessGrants),writeAccess);
}

@override
String toString() {
    return 'KnowledgeBase(id: $id, name: $name, description: $description, createdAt: $createdAt, updatedAt: $updatedAt, itemCount: $itemCount, metadata: $metadata, userId: $userId, accessGrants: $accessGrants, writeAccess: $writeAccess)';
}


}

/// @nodoc
abstract mixin class _$KnowledgeBaseCopyWith<$Res> implements $KnowledgeBaseCopyWith<$Res> {
  factory _$KnowledgeBaseCopyWith(_KnowledgeBase value, $Res Function(_KnowledgeBase) _then) = __$KnowledgeBaseCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String? description, DateTime createdAt, DateTime updatedAt, int itemCount, Map<String, dynamic> metadata, String? userId, List<Map<String, dynamic>> accessGrants, bool writeAccess
});




}
/// @nodoc
class __$KnowledgeBaseCopyWithImpl<$Res>
    implements _$KnowledgeBaseCopyWith<$Res> {
  __$KnowledgeBaseCopyWithImpl(this._self, this._then);

  final _KnowledgeBase _self;
  final $Res Function(_KnowledgeBase) _then;

/// Create a copy of KnowledgeBase
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = freezed,Object? createdAt = null,Object? updatedAt = null,Object? itemCount = null,Object? metadata = null,Object? userId = freezed,Object? accessGrants = null,Object? writeAccess = null,}) {
  return _then(_KnowledgeBase(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,itemCount: null == itemCount ? _self.itemCount : itemCount // ignore: cast_nullable_to_non_nullable
as int,metadata: null == metadata ? _self._metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,userId: freezed == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String?,accessGrants: null == accessGrants ? _self._accessGrants : accessGrants // ignore: cast_nullable_to_non_nullable
as List<Map<String, dynamic>>,writeAccess: null == writeAccess ? _self.writeAccess : writeAccess // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$KnowledgeBaseItem {

 String get id; String get content; String? get title; DateTime get createdAt; DateTime get updatedAt; Map<String, dynamic> get metadata;
/// Create a copy of KnowledgeBaseItem
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$KnowledgeBaseItemCopyWith<KnowledgeBaseItem> get copyWith => _$KnowledgeBaseItemCopyWithImpl<KnowledgeBaseItem>(this as KnowledgeBaseItem, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as KnowledgeBaseItem;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is KnowledgeBaseItem&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.content, _this.content) || other.content == _this.content)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&const DeepCollectionEquality().equals(other.metadata, _this.metadata));
}


@override
int get hashCode {
  final _this = this as KnowledgeBaseItem;
  return Object.hash(runtimeType,_this.id,_this.content,_this.title,_this.createdAt,_this.updatedAt,const DeepCollectionEquality().hash(_this.metadata));
}

@override
String toString() {
  final _this = this as KnowledgeBaseItem;
  return 'KnowledgeBaseItem(id: ${_this.id}, content: ${_this.content}, title: ${_this.title}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, metadata: ${_this.metadata})';
}


}

/// @nodoc
abstract mixin class $KnowledgeBaseItemCopyWith<$Res>  {
  factory $KnowledgeBaseItemCopyWith(KnowledgeBaseItem value, $Res Function(KnowledgeBaseItem) _then) = _$KnowledgeBaseItemCopyWithImpl;
@useResult
$Res call({
 String id, String content, String? title, DateTime createdAt, DateTime updatedAt, Map<String, dynamic> metadata
});




}
/// @nodoc
class _$KnowledgeBaseItemCopyWithImpl<$Res>
    implements $KnowledgeBaseItemCopyWith<$Res> {
  _$KnowledgeBaseItemCopyWithImpl(this._self, this._then);

  final KnowledgeBaseItem _self;
  final $Res Function(KnowledgeBaseItem) _then;

/// Create a copy of KnowledgeBaseItem
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? content = null,Object? title = freezed,Object? createdAt = null,Object? updatedAt = null,Object? metadata = null,}) {
  return _then(KnowledgeBaseItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,metadata: null == metadata ? _self.metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}

}


/// Adds pattern-matching-related methods to [KnowledgeBaseItem].
extension KnowledgeBaseItemPatterns on KnowledgeBaseItem {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _KnowledgeBaseItem value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _KnowledgeBaseItem() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _KnowledgeBaseItem value)  $default,){
final _that = this;
switch (_that) {
case _KnowledgeBaseItem():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _KnowledgeBaseItem value)?  $default,){
final _that = this;
switch (_that) {
case _KnowledgeBaseItem() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String content,  String? title,  DateTime createdAt,  DateTime updatedAt,  Map<String, dynamic> metadata)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _KnowledgeBaseItem() when $default != null:
return $default(_that.id,_that.content,_that.title,_that.createdAt,_that.updatedAt,_that.metadata);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String content,  String? title,  DateTime createdAt,  DateTime updatedAt,  Map<String, dynamic> metadata)  $default,) {final _that = this;
switch (_that) {
case _KnowledgeBaseItem():
return $default(_that.id,_that.content,_that.title,_that.createdAt,_that.updatedAt,_that.metadata);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String content,  String? title,  DateTime createdAt,  DateTime updatedAt,  Map<String, dynamic> metadata)?  $default,) {final _that = this;
switch (_that) {
case _KnowledgeBaseItem() when $default != null:
return $default(_that.id,_that.content,_that.title,_that.createdAt,_that.updatedAt,_that.metadata);case _:
  return null;

}
}

}

/// @nodoc


class _KnowledgeBaseItem implements KnowledgeBaseItem {
  const _KnowledgeBaseItem({required this.id, required this.content, this.title, required this.createdAt, required this.updatedAt,  Map<String, dynamic> metadata = const {}}): _metadata = metadata;
  

@override final  String id;
@override final  String content;
@override final  String? title;
@override final  DateTime createdAt;
@override final  DateTime updatedAt;
 final  Map<String, dynamic> _metadata;
@override@JsonKey() Map<String, dynamic> get metadata {
  if (_metadata is EqualUnmodifiableMapView) return _metadata;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_metadata);
}


/// Create a copy of KnowledgeBaseItem
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$KnowledgeBaseItemCopyWith<_KnowledgeBaseItem> get copyWith => __$KnowledgeBaseItemCopyWithImpl<_KnowledgeBaseItem>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _KnowledgeBaseItem&&(identical(other.id, id) || other.id == id)&&(identical(other.content, content) || other.content == content)&&(identical(other.title, title) || other.title == title)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&const DeepCollectionEquality().equals(other.metadata, _metadata));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,content,title,createdAt,updatedAt,const DeepCollectionEquality().hash(_metadata));
}

@override
String toString() {
    return 'KnowledgeBaseItem(id: $id, content: $content, title: $title, createdAt: $createdAt, updatedAt: $updatedAt, metadata: $metadata)';
}


}

/// @nodoc
abstract mixin class _$KnowledgeBaseItemCopyWith<$Res> implements $KnowledgeBaseItemCopyWith<$Res> {
  factory _$KnowledgeBaseItemCopyWith(_KnowledgeBaseItem value, $Res Function(_KnowledgeBaseItem) _then) = __$KnowledgeBaseItemCopyWithImpl;
@override @useResult
$Res call({
 String id, String content, String? title, DateTime createdAt, DateTime updatedAt, Map<String, dynamic> metadata
});




}
/// @nodoc
class __$KnowledgeBaseItemCopyWithImpl<$Res>
    implements _$KnowledgeBaseItemCopyWith<$Res> {
  __$KnowledgeBaseItemCopyWithImpl(this._self, this._then);

  final _KnowledgeBaseItem _self;
  final $Res Function(_KnowledgeBaseItem) _then;

/// Create a copy of KnowledgeBaseItem
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? content = null,Object? title = freezed,Object? createdAt = null,Object? updatedAt = null,Object? metadata = null,}) {
  return _then(_KnowledgeBaseItem(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,metadata: null == metadata ? _self._metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}


}

// dart format on
