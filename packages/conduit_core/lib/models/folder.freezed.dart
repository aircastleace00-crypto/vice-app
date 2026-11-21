// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'folder.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Folder {

 String get id; String get name; String? get parentId; String? get userId; DateTime? get createdAt; DateTime? get updatedAt; bool get isExpanded; List<String> get conversationIds; Map<String, dynamic>? get meta; Map<String, dynamic>? get data; Map<String, dynamic>? get items;/// True for folders returned by `GET /api/v1/folders/shared` — owned by
/// another user and granted to this account.
 bool get shared;/// Display name of the owner (`owner_name`); shared folders only.
 String? get ownerName;/// `read` or `write` (`permission`); shared folders only.
 String? get permission;/// The server's own verdict on this account's write access
/// (`write_access`), present only on a folder read by id. Null is unknown,
/// as for every folder listed.
 bool? get writeAccess;
/// Create a copy of Folder
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FolderCopyWith<Folder> get copyWith => _$FolderCopyWithImpl<Folder>(this as Folder, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Folder;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Folder&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.parentId, _this.parentId) || other.parentId == _this.parentId)&&(identical(other.userId, _this.userId) || other.userId == _this.userId)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.isExpanded, _this.isExpanded) || other.isExpanded == _this.isExpanded)&&const DeepCollectionEquality().equals(other.conversationIds, _this.conversationIds)&&const DeepCollectionEquality().equals(other.meta, _this.meta)&&const DeepCollectionEquality().equals(other.data, _this.data)&&const DeepCollectionEquality().equals(other.items, _this.items)&&(identical(other.shared, _this.shared) || other.shared == _this.shared)&&(identical(other.ownerName, _this.ownerName) || other.ownerName == _this.ownerName)&&(identical(other.permission, _this.permission) || other.permission == _this.permission)&&(identical(other.writeAccess, _this.writeAccess) || other.writeAccess == _this.writeAccess));
}


@override
int get hashCode {
  final _this = this as Folder;
  return Object.hash(runtimeType,_this.id,_this.name,_this.parentId,_this.userId,_this.createdAt,_this.updatedAt,_this.isExpanded,const DeepCollectionEquality().hash(_this.conversationIds),const DeepCollectionEquality().hash(_this.meta),const DeepCollectionEquality().hash(_this.data),const DeepCollectionEquality().hash(_this.items),_this.shared,_this.ownerName,_this.permission,_this.writeAccess);
}

@override
String toString() {
  final _this = this as Folder;
  return 'Folder(id: ${_this.id}, name: ${_this.name}, parentId: ${_this.parentId}, userId: ${_this.userId}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, isExpanded: ${_this.isExpanded}, conversationIds: ${_this.conversationIds}, meta: ${_this.meta}, data: ${_this.data}, items: ${_this.items}, shared: ${_this.shared}, ownerName: ${_this.ownerName}, permission: ${_this.permission}, writeAccess: ${_this.writeAccess})';
}


}

/// @nodoc
abstract mixin class $FolderCopyWith<$Res>  {
  factory $FolderCopyWith(Folder value, $Res Function(Folder) _then) = _$FolderCopyWithImpl;
@useResult
$Res call({
 String id, String name, String? parentId, String? userId, DateTime? createdAt, DateTime? updatedAt, bool isExpanded, List<String> conversationIds, Map<String, dynamic>? meta, Map<String, dynamic>? data, Map<String, dynamic>? items, bool shared, String? ownerName, String? permission, bool? writeAccess
});




}
/// @nodoc
class _$FolderCopyWithImpl<$Res>
    implements $FolderCopyWith<$Res> {
  _$FolderCopyWithImpl(this._self, this._then);

  final Folder _self;
  final $Res Function(Folder) _then;

/// Create a copy of Folder
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? parentId = freezed,Object? userId = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,Object? isExpanded = null,Object? conversationIds = null,Object? meta = freezed,Object? data = freezed,Object? items = freezed,Object? shared = null,Object? ownerName = freezed,Object? permission = freezed,Object? writeAccess = freezed,}) {
  return _then(Folder(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,parentId: freezed == parentId ? _self.parentId : parentId // ignore: cast_nullable_to_non_nullable
as String?,userId: freezed == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,isExpanded: null == isExpanded ? _self.isExpanded : isExpanded // ignore: cast_nullable_to_non_nullable
as bool,conversationIds: null == conversationIds ? _self.conversationIds : conversationIds // ignore: cast_nullable_to_non_nullable
as List<String>,meta: freezed == meta ? _self.meta : meta // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,items: freezed == items ? _self.items : items // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,shared: null == shared ? _self.shared : shared // ignore: cast_nullable_to_non_nullable
as bool,ownerName: freezed == ownerName ? _self.ownerName : ownerName // ignore: cast_nullable_to_non_nullable
as String?,permission: freezed == permission ? _self.permission : permission // ignore: cast_nullable_to_non_nullable
as String?,writeAccess: freezed == writeAccess ? _self.writeAccess : writeAccess // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [Folder].
extension FolderPatterns on Folder {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Folder value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Folder() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Folder value)  $default,){
final _that = this;
switch (_that) {
case _Folder():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Folder value)?  $default,){
final _that = this;
switch (_that) {
case _Folder() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String? parentId,  String? userId,  DateTime? createdAt,  DateTime? updatedAt,  bool isExpanded,  List<String> conversationIds,  Map<String, dynamic>? meta,  Map<String, dynamic>? data,  Map<String, dynamic>? items,  bool shared,  String? ownerName,  String? permission,  bool? writeAccess)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Folder() when $default != null:
return $default(_that.id,_that.name,_that.parentId,_that.userId,_that.createdAt,_that.updatedAt,_that.isExpanded,_that.conversationIds,_that.meta,_that.data,_that.items,_that.shared,_that.ownerName,_that.permission,_that.writeAccess);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String? parentId,  String? userId,  DateTime? createdAt,  DateTime? updatedAt,  bool isExpanded,  List<String> conversationIds,  Map<String, dynamic>? meta,  Map<String, dynamic>? data,  Map<String, dynamic>? items,  bool shared,  String? ownerName,  String? permission,  bool? writeAccess)  $default,) {final _that = this;
switch (_that) {
case _Folder():
return $default(_that.id,_that.name,_that.parentId,_that.userId,_that.createdAt,_that.updatedAt,_that.isExpanded,_that.conversationIds,_that.meta,_that.data,_that.items,_that.shared,_that.ownerName,_that.permission,_that.writeAccess);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String? parentId,  String? userId,  DateTime? createdAt,  DateTime? updatedAt,  bool isExpanded,  List<String> conversationIds,  Map<String, dynamic>? meta,  Map<String, dynamic>? data,  Map<String, dynamic>? items,  bool shared,  String? ownerName,  String? permission,  bool? writeAccess)?  $default,) {final _that = this;
switch (_that) {
case _Folder() when $default != null:
return $default(_that.id,_that.name,_that.parentId,_that.userId,_that.createdAt,_that.updatedAt,_that.isExpanded,_that.conversationIds,_that.meta,_that.data,_that.items,_that.shared,_that.ownerName,_that.permission,_that.writeAccess);case _:
  return null;

}
}

}

/// @nodoc


class _Folder extends Folder {
  const _Folder({required this.id, required this.name, this.parentId, this.userId, this.createdAt, this.updatedAt, this.isExpanded = false,  List<String> conversationIds = const [],  Map<String, dynamic>? meta,  Map<String, dynamic>? data,  Map<String, dynamic>? items, this.shared = false, this.ownerName, this.permission, this.writeAccess}): _conversationIds = conversationIds,_meta = meta,_data = data,_items = items,super._();
  

@override final  String id;
@override final  String name;
@override final  String? parentId;
@override final  String? userId;
@override final  DateTime? createdAt;
@override final  DateTime? updatedAt;
@override@JsonKey() final  bool isExpanded;
 final  List<String> _conversationIds;
@override@JsonKey() List<String> get conversationIds {
  if (_conversationIds is EqualUnmodifiableListView) return _conversationIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_conversationIds);
}

 final  Map<String, dynamic>? _meta;
@override Map<String, dynamic>? get meta {
  final value = _meta;
  if (value == null) return null;
  if (_meta is EqualUnmodifiableMapView) return _meta;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

 final  Map<String, dynamic>? _data;
@override Map<String, dynamic>? get data {
  final value = _data;
  if (value == null) return null;
  if (_data is EqualUnmodifiableMapView) return _data;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

 final  Map<String, dynamic>? _items;
@override Map<String, dynamic>? get items {
  final value = _items;
  if (value == null) return null;
  if (_items is EqualUnmodifiableMapView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

/// True for folders returned by `GET /api/v1/folders/shared` — owned by
/// another user and granted to this account.
@override@JsonKey() final  bool shared;
/// Display name of the owner (`owner_name`); shared folders only.
@override final  String? ownerName;
/// `read` or `write` (`permission`); shared folders only.
@override final  String? permission;
/// The server's own verdict on this account's write access
/// (`write_access`), present only on a folder read by id. Null is unknown,
/// as for every folder listed.
@override final  bool? writeAccess;

/// Create a copy of Folder
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FolderCopyWith<_Folder> get copyWith => __$FolderCopyWithImpl<_Folder>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Folder&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.parentId, parentId) || other.parentId == parentId)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.isExpanded, isExpanded) || other.isExpanded == isExpanded)&&const DeepCollectionEquality().equals(other.conversationIds, _conversationIds)&&const DeepCollectionEquality().equals(other.meta, _meta)&&const DeepCollectionEquality().equals(other.data, _data)&&const DeepCollectionEquality().equals(other.items, _items)&&(identical(other.shared, shared) || other.shared == shared)&&(identical(other.ownerName, ownerName) || other.ownerName == ownerName)&&(identical(other.permission, permission) || other.permission == permission)&&(identical(other.writeAccess, writeAccess) || other.writeAccess == writeAccess));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,name,parentId,userId,createdAt,updatedAt,isExpanded,const DeepCollectionEquality().hash(_conversationIds),const DeepCollectionEquality().hash(_meta),const DeepCollectionEquality().hash(_data),const DeepCollectionEquality().hash(_items),shared,ownerName,permission,writeAccess);
}

@override
String toString() {
    return 'Folder(id: $id, name: $name, parentId: $parentId, userId: $userId, createdAt: $createdAt, updatedAt: $updatedAt, isExpanded: $isExpanded, conversationIds: $conversationIds, meta: $meta, data: $data, items: $items, shared: $shared, ownerName: $ownerName, permission: $permission, writeAccess: $writeAccess)';
}


}

/// @nodoc
abstract mixin class _$FolderCopyWith<$Res> implements $FolderCopyWith<$Res> {
  factory _$FolderCopyWith(_Folder value, $Res Function(_Folder) _then) = __$FolderCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String? parentId, String? userId, DateTime? createdAt, DateTime? updatedAt, bool isExpanded, List<String> conversationIds, Map<String, dynamic>? meta, Map<String, dynamic>? data, Map<String, dynamic>? items, bool shared, String? ownerName, String? permission, bool? writeAccess
});




}
/// @nodoc
class __$FolderCopyWithImpl<$Res>
    implements _$FolderCopyWith<$Res> {
  __$FolderCopyWithImpl(this._self, this._then);

  final _Folder _self;
  final $Res Function(_Folder) _then;

/// Create a copy of Folder
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? parentId = freezed,Object? userId = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,Object? isExpanded = null,Object? conversationIds = null,Object? meta = freezed,Object? data = freezed,Object? items = freezed,Object? shared = null,Object? ownerName = freezed,Object? permission = freezed,Object? writeAccess = freezed,}) {
  return _then(_Folder(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,parentId: freezed == parentId ? _self.parentId : parentId // ignore: cast_nullable_to_non_nullable
as String?,userId: freezed == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,isExpanded: null == isExpanded ? _self.isExpanded : isExpanded // ignore: cast_nullable_to_non_nullable
as bool,conversationIds: null == conversationIds ? _self._conversationIds : conversationIds // ignore: cast_nullable_to_non_nullable
as List<String>,meta: freezed == meta ? _self._meta : meta // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,data: freezed == data ? _self._data : data // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,items: freezed == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,shared: null == shared ? _self.shared : shared // ignore: cast_nullable_to_non_nullable
as bool,ownerName: freezed == ownerName ? _self.ownerName : ownerName // ignore: cast_nullable_to_non_nullable
as String?,permission: freezed == permission ? _self.permission : permission // ignore: cast_nullable_to_non_nullable
as String?,writeAccess: freezed == writeAccess ? _self.writeAccess : writeAccess // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}

// dart format on
