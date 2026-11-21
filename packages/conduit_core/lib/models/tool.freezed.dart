// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'tool.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Tool {

 String get id; String get name; String? get description; String? get userId; String? get content; List<Map<String, dynamic>> get specs; Map<String, dynamic>? get meta; List<Map<String, dynamic>> get accessGrants; bool get writeAccess;/// The server's authoritative `has_user_valves` projection. Null means the
/// source (an older cache row or a server that omits it) never said, so a
/// refresh may still answer it; it is not a denial.
 bool? get hasUserValves; int? get createdAt; int? get updatedAt;
/// Create a copy of Tool
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ToolCopyWith<Tool> get copyWith => _$ToolCopyWithImpl<Tool>(this as Tool, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Tool;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Tool&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.userId, _this.userId) || other.userId == _this.userId)&&(identical(other.content, _this.content) || other.content == _this.content)&&const DeepCollectionEquality().equals(other.specs, _this.specs)&&const DeepCollectionEquality().equals(other.meta, _this.meta)&&const DeepCollectionEquality().equals(other.accessGrants, _this.accessGrants)&&(identical(other.writeAccess, _this.writeAccess) || other.writeAccess == _this.writeAccess)&&(identical(other.hasUserValves, _this.hasUserValves) || other.hasUserValves == _this.hasUserValves)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}


@override
int get hashCode {
  final _this = this as Tool;
  return Object.hash(runtimeType,_this.id,_this.name,_this.description,_this.userId,_this.content,const DeepCollectionEquality().hash(_this.specs),const DeepCollectionEquality().hash(_this.meta),const DeepCollectionEquality().hash(_this.accessGrants),_this.writeAccess,_this.hasUserValves,_this.createdAt,_this.updatedAt);
}

@override
String toString() {
  final _this = this as Tool;
  return 'Tool(id: ${_this.id}, name: ${_this.name}, description: ${_this.description}, userId: ${_this.userId}, content: ${_this.content}, specs: ${_this.specs}, meta: ${_this.meta}, accessGrants: ${_this.accessGrants}, writeAccess: ${_this.writeAccess}, hasUserValves: ${_this.hasUserValves}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $ToolCopyWith<$Res>  {
  factory $ToolCopyWith(Tool value, $Res Function(Tool) _then) = _$ToolCopyWithImpl;
@useResult
$Res call({
 String id, String name, String? description, String? userId, String? content, List<Map<String, dynamic>> specs, Map<String, dynamic>? meta, List<Map<String, dynamic>> accessGrants, bool writeAccess, bool? hasUserValves, int? createdAt, int? updatedAt
});




}
/// @nodoc
class _$ToolCopyWithImpl<$Res>
    implements $ToolCopyWith<$Res> {
  _$ToolCopyWithImpl(this._self, this._then);

  final Tool _self;
  final $Res Function(Tool) _then;

/// Create a copy of Tool
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = freezed,Object? userId = freezed,Object? content = freezed,Object? specs = null,Object? meta = freezed,Object? accessGrants = null,Object? writeAccess = null,Object? hasUserValves = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(Tool(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,userId: freezed == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String?,content: freezed == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String?,specs: null == specs ? _self.specs : specs // ignore: cast_nullable_to_non_nullable
as List<Map<String, dynamic>>,meta: freezed == meta ? _self.meta : meta // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,accessGrants: null == accessGrants ? _self.accessGrants : accessGrants // ignore: cast_nullable_to_non_nullable
as List<Map<String, dynamic>>,writeAccess: null == writeAccess ? _self.writeAccess : writeAccess // ignore: cast_nullable_to_non_nullable
as bool,hasUserValves: freezed == hasUserValves ? _self.hasUserValves : hasUserValves // ignore: cast_nullable_to_non_nullable
as bool?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as int?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [Tool].
extension ToolPatterns on Tool {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Tool value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Tool() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Tool value)  $default,){
final _that = this;
switch (_that) {
case _Tool():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Tool value)?  $default,){
final _that = this;
switch (_that) {
case _Tool() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String? description,  String? userId,  String? content,  List<Map<String, dynamic>> specs,  Map<String, dynamic>? meta,  List<Map<String, dynamic>> accessGrants,  bool writeAccess,  bool? hasUserValves,  int? createdAt,  int? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Tool() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.userId,_that.content,_that.specs,_that.meta,_that.accessGrants,_that.writeAccess,_that.hasUserValves,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String? description,  String? userId,  String? content,  List<Map<String, dynamic>> specs,  Map<String, dynamic>? meta,  List<Map<String, dynamic>> accessGrants,  bool writeAccess,  bool? hasUserValves,  int? createdAt,  int? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _Tool():
return $default(_that.id,_that.name,_that.description,_that.userId,_that.content,_that.specs,_that.meta,_that.accessGrants,_that.writeAccess,_that.hasUserValves,_that.createdAt,_that.updatedAt);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String? description,  String? userId,  String? content,  List<Map<String, dynamic>> specs,  Map<String, dynamic>? meta,  List<Map<String, dynamic>> accessGrants,  bool writeAccess,  bool? hasUserValves,  int? createdAt,  int? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _Tool() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.userId,_that.content,_that.specs,_that.meta,_that.accessGrants,_that.writeAccess,_that.hasUserValves,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc


class _Tool extends Tool {
  const _Tool({required this.id, required this.name, this.description, this.userId, this.content,  List<Map<String, dynamic>> specs = const <Map<String, dynamic>>[],  Map<String, dynamic>? meta,  List<Map<String, dynamic>> accessGrants = const <Map<String, dynamic>>[], this.writeAccess = false, this.hasUserValves, this.createdAt, this.updatedAt}): _specs = specs,_meta = meta,_accessGrants = accessGrants,super._();
  

@override final  String id;
@override final  String name;
@override final  String? description;
@override final  String? userId;
@override final  String? content;
 final  List<Map<String, dynamic>> _specs;
@override@JsonKey() List<Map<String, dynamic>> get specs {
  if (_specs is EqualUnmodifiableListView) return _specs;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_specs);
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
@override@JsonKey() List<Map<String, dynamic>> get accessGrants {
  if (_accessGrants is EqualUnmodifiableListView) return _accessGrants;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_accessGrants);
}

@override@JsonKey() final  bool writeAccess;
/// The server's authoritative `has_user_valves` projection. Null means the
/// source (an older cache row or a server that omits it) never said, so a
/// refresh may still answer it; it is not a denial.
@override final  bool? hasUserValves;
@override final  int? createdAt;
@override final  int? updatedAt;

/// Create a copy of Tool
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ToolCopyWith<_Tool> get copyWith => __$ToolCopyWithImpl<_Tool>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Tool&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.content, content) || other.content == content)&&const DeepCollectionEquality().equals(other.specs, _specs)&&const DeepCollectionEquality().equals(other.meta, _meta)&&const DeepCollectionEquality().equals(other.accessGrants, _accessGrants)&&(identical(other.writeAccess, writeAccess) || other.writeAccess == writeAccess)&&(identical(other.hasUserValves, hasUserValves) || other.hasUserValves == hasUserValves)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,name,description,userId,content,const DeepCollectionEquality().hash(_specs),const DeepCollectionEquality().hash(_meta),const DeepCollectionEquality().hash(_accessGrants),writeAccess,hasUserValves,createdAt,updatedAt);
}

@override
String toString() {
    return 'Tool(id: $id, name: $name, description: $description, userId: $userId, content: $content, specs: $specs, meta: $meta, accessGrants: $accessGrants, writeAccess: $writeAccess, hasUserValves: $hasUserValves, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$ToolCopyWith<$Res> implements $ToolCopyWith<$Res> {
  factory _$ToolCopyWith(_Tool value, $Res Function(_Tool) _then) = __$ToolCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String? description, String? userId, String? content, List<Map<String, dynamic>> specs, Map<String, dynamic>? meta, List<Map<String, dynamic>> accessGrants, bool writeAccess, bool? hasUserValves, int? createdAt, int? updatedAt
});




}
/// @nodoc
class __$ToolCopyWithImpl<$Res>
    implements _$ToolCopyWith<$Res> {
  __$ToolCopyWithImpl(this._self, this._then);

  final _Tool _self;
  final $Res Function(_Tool) _then;

/// Create a copy of Tool
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = freezed,Object? userId = freezed,Object? content = freezed,Object? specs = null,Object? meta = freezed,Object? accessGrants = null,Object? writeAccess = null,Object? hasUserValves = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,}) {
  return _then(_Tool(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,userId: freezed == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String?,content: freezed == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String?,specs: null == specs ? _self._specs : specs // ignore: cast_nullable_to_non_nullable
as List<Map<String, dynamic>>,meta: freezed == meta ? _self._meta : meta // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,accessGrants: null == accessGrants ? _self._accessGrants : accessGrants // ignore: cast_nullable_to_non_nullable
as List<Map<String, dynamic>>,writeAccess: null == writeAccess ? _self.writeAccess : writeAccess // ignore: cast_nullable_to_non_nullable
as bool,hasUserValves: freezed == hasUserValves ? _self.hasUserValves : hasUserValves // ignore: cast_nullable_to_non_nullable
as bool?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as int?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
