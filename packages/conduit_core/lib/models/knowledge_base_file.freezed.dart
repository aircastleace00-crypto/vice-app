// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'knowledge_base_file.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$KnowledgeBaseFile {

 String get id; String get filename; Map<String, dynamic>? get meta; DateTime get createdAt; DateTime? get updatedAt;/// Content hash used for server-side deduplication.
 String? get contentHash;
/// Create a copy of KnowledgeBaseFile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$KnowledgeBaseFileCopyWith<KnowledgeBaseFile> get copyWith => _$KnowledgeBaseFileCopyWithImpl<KnowledgeBaseFile>(this as KnowledgeBaseFile, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as KnowledgeBaseFile;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is KnowledgeBaseFile&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.filename, _this.filename) || other.filename == _this.filename)&&const DeepCollectionEquality().equals(other.meta, _this.meta)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.contentHash, _this.contentHash) || other.contentHash == _this.contentHash));
}


@override
int get hashCode {
  final _this = this as KnowledgeBaseFile;
  return Object.hash(runtimeType,_this.id,_this.filename,const DeepCollectionEquality().hash(_this.meta),_this.createdAt,_this.updatedAt,_this.contentHash);
}

@override
String toString() {
  final _this = this as KnowledgeBaseFile;
  return 'KnowledgeBaseFile(id: ${_this.id}, filename: ${_this.filename}, meta: ${_this.meta}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, contentHash: ${_this.contentHash})';
}


}

/// @nodoc
abstract mixin class $KnowledgeBaseFileCopyWith<$Res>  {
  factory $KnowledgeBaseFileCopyWith(KnowledgeBaseFile value, $Res Function(KnowledgeBaseFile) _then) = _$KnowledgeBaseFileCopyWithImpl;
@useResult
$Res call({
 String id, String filename, Map<String, dynamic>? meta, DateTime createdAt, DateTime? updatedAt, String? contentHash
});




}
/// @nodoc
class _$KnowledgeBaseFileCopyWithImpl<$Res>
    implements $KnowledgeBaseFileCopyWith<$Res> {
  _$KnowledgeBaseFileCopyWithImpl(this._self, this._then);

  final KnowledgeBaseFile _self;
  final $Res Function(KnowledgeBaseFile) _then;

/// Create a copy of KnowledgeBaseFile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? filename = null,Object? meta = freezed,Object? createdAt = null,Object? updatedAt = freezed,Object? contentHash = freezed,}) {
  return _then(KnowledgeBaseFile(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,filename: null == filename ? _self.filename : filename // ignore: cast_nullable_to_non_nullable
as String,meta: freezed == meta ? _self.meta : meta // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,contentHash: freezed == contentHash ? _self.contentHash : contentHash // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [KnowledgeBaseFile].
extension KnowledgeBaseFilePatterns on KnowledgeBaseFile {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _KnowledgeBaseFile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _KnowledgeBaseFile() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _KnowledgeBaseFile value)  $default,){
final _that = this;
switch (_that) {
case _KnowledgeBaseFile():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _KnowledgeBaseFile value)?  $default,){
final _that = this;
switch (_that) {
case _KnowledgeBaseFile() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String filename,  Map<String, dynamic>? meta,  DateTime createdAt,  DateTime? updatedAt,  String? contentHash)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _KnowledgeBaseFile() when $default != null:
return $default(_that.id,_that.filename,_that.meta,_that.createdAt,_that.updatedAt,_that.contentHash);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String filename,  Map<String, dynamic>? meta,  DateTime createdAt,  DateTime? updatedAt,  String? contentHash)  $default,) {final _that = this;
switch (_that) {
case _KnowledgeBaseFile():
return $default(_that.id,_that.filename,_that.meta,_that.createdAt,_that.updatedAt,_that.contentHash);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String filename,  Map<String, dynamic>? meta,  DateTime createdAt,  DateTime? updatedAt,  String? contentHash)?  $default,) {final _that = this;
switch (_that) {
case _KnowledgeBaseFile() when $default != null:
return $default(_that.id,_that.filename,_that.meta,_that.createdAt,_that.updatedAt,_that.contentHash);case _:
  return null;

}
}

}

/// @nodoc


class _KnowledgeBaseFile implements KnowledgeBaseFile {
  const _KnowledgeBaseFile({required this.id, required this.filename,  Map<String, dynamic>? meta, required this.createdAt, this.updatedAt, this.contentHash}): _meta = meta;
  

@override final  String id;
@override final  String filename;
 final  Map<String, dynamic>? _meta;
@override Map<String, dynamic>? get meta {
  final value = _meta;
  if (value == null) return null;
  if (_meta is EqualUnmodifiableMapView) return _meta;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

@override final  DateTime createdAt;
@override final  DateTime? updatedAt;
/// Content hash used for server-side deduplication.
@override final  String? contentHash;

/// Create a copy of KnowledgeBaseFile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$KnowledgeBaseFileCopyWith<_KnowledgeBaseFile> get copyWith => __$KnowledgeBaseFileCopyWithImpl<_KnowledgeBaseFile>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _KnowledgeBaseFile&&(identical(other.id, id) || other.id == id)&&(identical(other.filename, filename) || other.filename == filename)&&const DeepCollectionEquality().equals(other.meta, _meta)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.contentHash, contentHash) || other.contentHash == contentHash));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,filename,const DeepCollectionEquality().hash(_meta),createdAt,updatedAt,contentHash);
}

@override
String toString() {
    return 'KnowledgeBaseFile(id: $id, filename: $filename, meta: $meta, createdAt: $createdAt, updatedAt: $updatedAt, contentHash: $contentHash)';
}


}

/// @nodoc
abstract mixin class _$KnowledgeBaseFileCopyWith<$Res> implements $KnowledgeBaseFileCopyWith<$Res> {
  factory _$KnowledgeBaseFileCopyWith(_KnowledgeBaseFile value, $Res Function(_KnowledgeBaseFile) _then) = __$KnowledgeBaseFileCopyWithImpl;
@override @useResult
$Res call({
 String id, String filename, Map<String, dynamic>? meta, DateTime createdAt, DateTime? updatedAt, String? contentHash
});




}
/// @nodoc
class __$KnowledgeBaseFileCopyWithImpl<$Res>
    implements _$KnowledgeBaseFileCopyWith<$Res> {
  __$KnowledgeBaseFileCopyWithImpl(this._self, this._then);

  final _KnowledgeBaseFile _self;
  final $Res Function(_KnowledgeBaseFile) _then;

/// Create a copy of KnowledgeBaseFile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? filename = null,Object? meta = freezed,Object? createdAt = null,Object? updatedAt = freezed,Object? contentHash = freezed,}) {
  return _then(_KnowledgeBaseFile(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,filename: null == filename ? _self.filename : filename // ignore: cast_nullable_to_non_nullable
as String,meta: freezed == meta ? _self._meta : meta // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,contentHash: freezed == contentHash ? _self.contentHash : contentHash // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
