// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'file_info.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FileInfo {

 String get id; String get filename;@JsonKey(readValue: _readOriginalFilename, fromJson: _safeString) String get originalFilename;@JsonKey(readValue: _readFileSize, fromJson: _safeInt) int get size;@JsonKey(readValue: _readMimeType, fromJson: _safeString) String get mimeType;@JsonKey(readValue: _readCreatedAt, fromJson: _dateTimeFromOpenWebUiTimestamp) DateTime get createdAt;@JsonKey(readValue: _readUpdatedAt, fromJson: _dateTimeFromOpenWebUiTimestamp) DateTime get updatedAt;@JsonKey(name: 'user_id') String? get userId; String? get hash;@JsonKey(readValue: _readFileMeta, fromJson: _safeMetadataMap) Map<String, dynamic>? get metadata;
/// Create a copy of FileInfo
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FileInfoCopyWith<FileInfo> get copyWith => _$FileInfoCopyWithImpl<FileInfo>(this as FileInfo, _$identity);

  /// Serializes this FileInfo to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FileInfo;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FileInfo&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.filename, _this.filename) || other.filename == _this.filename)&&(identical(other.originalFilename, _this.originalFilename) || other.originalFilename == _this.originalFilename)&&(identical(other.size, _this.size) || other.size == _this.size)&&(identical(other.mimeType, _this.mimeType) || other.mimeType == _this.mimeType)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.userId, _this.userId) || other.userId == _this.userId)&&(identical(other.hash, _this.hash) || other.hash == _this.hash)&&const DeepCollectionEquality().equals(other.metadata, _this.metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FileInfo;
  return Object.hash(runtimeType,_this.id,_this.filename,_this.originalFilename,_this.size,_this.mimeType,_this.createdAt,_this.updatedAt,_this.userId,_this.hash,const DeepCollectionEquality().hash(_this.metadata));
}

@override
String toString() {
  final _this = this as FileInfo;
  return 'FileInfo(id: ${_this.id}, filename: ${_this.filename}, originalFilename: ${_this.originalFilename}, size: ${_this.size}, mimeType: ${_this.mimeType}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, userId: ${_this.userId}, hash: ${_this.hash}, metadata: ${_this.metadata})';
}


}

/// @nodoc
abstract mixin class $FileInfoCopyWith<$Res>  {
  factory $FileInfoCopyWith(FileInfo value, $Res Function(FileInfo) _then) = _$FileInfoCopyWithImpl;
@useResult
$Res call({
 String id, String filename,@JsonKey(readValue: _readOriginalFilename, fromJson: _safeString) String originalFilename,@JsonKey(readValue: _readFileSize, fromJson: _safeInt) int size,@JsonKey(readValue: _readMimeType, fromJson: _safeString) String mimeType,@JsonKey(readValue: _readCreatedAt, fromJson: _dateTimeFromOpenWebUiTimestamp) DateTime createdAt,@JsonKey(readValue: _readUpdatedAt, fromJson: _dateTimeFromOpenWebUiTimestamp) DateTime updatedAt,@JsonKey(name: 'user_id') String? userId, String? hash,@JsonKey(readValue: _readFileMeta, fromJson: _safeMetadataMap) Map<String, dynamic>? metadata
});




}
/// @nodoc
class _$FileInfoCopyWithImpl<$Res>
    implements $FileInfoCopyWith<$Res> {
  _$FileInfoCopyWithImpl(this._self, this._then);

  final FileInfo _self;
  final $Res Function(FileInfo) _then;

/// Create a copy of FileInfo
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? filename = null,Object? originalFilename = null,Object? size = null,Object? mimeType = null,Object? createdAt = null,Object? updatedAt = null,Object? userId = freezed,Object? hash = freezed,Object? metadata = freezed,}) {
  return _then(FileInfo(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,filename: null == filename ? _self.filename : filename // ignore: cast_nullable_to_non_nullable
as String,originalFilename: null == originalFilename ? _self.originalFilename : originalFilename // ignore: cast_nullable_to_non_nullable
as String,size: null == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as int,mimeType: null == mimeType ? _self.mimeType : mimeType // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,userId: freezed == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String?,hash: freezed == hash ? _self.hash : hash // ignore: cast_nullable_to_non_nullable
as String?,metadata: freezed == metadata ? _self.metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,
  ));
}

}


/// Adds pattern-matching-related methods to [FileInfo].
extension FileInfoPatterns on FileInfo {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FileInfo value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FileInfo() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FileInfo value)  $default,){
final _that = this;
switch (_that) {
case _FileInfo():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FileInfo value)?  $default,){
final _that = this;
switch (_that) {
case _FileInfo() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String filename, @JsonKey(readValue: _readOriginalFilename, fromJson: _safeString)  String originalFilename, @JsonKey(readValue: _readFileSize, fromJson: _safeInt)  int size, @JsonKey(readValue: _readMimeType, fromJson: _safeString)  String mimeType, @JsonKey(readValue: _readCreatedAt, fromJson: _dateTimeFromOpenWebUiTimestamp)  DateTime createdAt, @JsonKey(readValue: _readUpdatedAt, fromJson: _dateTimeFromOpenWebUiTimestamp)  DateTime updatedAt, @JsonKey(name: 'user_id')  String? userId,  String? hash, @JsonKey(readValue: _readFileMeta, fromJson: _safeMetadataMap)  Map<String, dynamic>? metadata)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FileInfo() when $default != null:
return $default(_that.id,_that.filename,_that.originalFilename,_that.size,_that.mimeType,_that.createdAt,_that.updatedAt,_that.userId,_that.hash,_that.metadata);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String filename, @JsonKey(readValue: _readOriginalFilename, fromJson: _safeString)  String originalFilename, @JsonKey(readValue: _readFileSize, fromJson: _safeInt)  int size, @JsonKey(readValue: _readMimeType, fromJson: _safeString)  String mimeType, @JsonKey(readValue: _readCreatedAt, fromJson: _dateTimeFromOpenWebUiTimestamp)  DateTime createdAt, @JsonKey(readValue: _readUpdatedAt, fromJson: _dateTimeFromOpenWebUiTimestamp)  DateTime updatedAt, @JsonKey(name: 'user_id')  String? userId,  String? hash, @JsonKey(readValue: _readFileMeta, fromJson: _safeMetadataMap)  Map<String, dynamic>? metadata)  $default,) {final _that = this;
switch (_that) {
case _FileInfo():
return $default(_that.id,_that.filename,_that.originalFilename,_that.size,_that.mimeType,_that.createdAt,_that.updatedAt,_that.userId,_that.hash,_that.metadata);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String filename, @JsonKey(readValue: _readOriginalFilename, fromJson: _safeString)  String originalFilename, @JsonKey(readValue: _readFileSize, fromJson: _safeInt)  int size, @JsonKey(readValue: _readMimeType, fromJson: _safeString)  String mimeType, @JsonKey(readValue: _readCreatedAt, fromJson: _dateTimeFromOpenWebUiTimestamp)  DateTime createdAt, @JsonKey(readValue: _readUpdatedAt, fromJson: _dateTimeFromOpenWebUiTimestamp)  DateTime updatedAt, @JsonKey(name: 'user_id')  String? userId,  String? hash, @JsonKey(readValue: _readFileMeta, fromJson: _safeMetadataMap)  Map<String, dynamic>? metadata)?  $default,) {final _that = this;
switch (_that) {
case _FileInfo() when $default != null:
return $default(_that.id,_that.filename,_that.originalFilename,_that.size,_that.mimeType,_that.createdAt,_that.updatedAt,_that.userId,_that.hash,_that.metadata);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FileInfo extends FileInfo {
  const _FileInfo({required this.id, required this.filename, @JsonKey(readValue: _readOriginalFilename, fromJson: _safeString) required this.originalFilename, @JsonKey(readValue: _readFileSize, fromJson: _safeInt) required this.size, @JsonKey(readValue: _readMimeType, fromJson: _safeString) required this.mimeType, @JsonKey(readValue: _readCreatedAt, fromJson: _dateTimeFromOpenWebUiTimestamp) required this.createdAt, @JsonKey(readValue: _readUpdatedAt, fromJson: _dateTimeFromOpenWebUiTimestamp) required this.updatedAt, @JsonKey(name: 'user_id') this.userId, this.hash, @JsonKey(readValue: _readFileMeta, fromJson: _safeMetadataMap)  Map<String, dynamic>? metadata}): _metadata = metadata,super._();
  factory _FileInfo.fromJson(Map<String, dynamic> json) => _$FileInfoFromJson(json);

@override final  String id;
@override final  String filename;
@override@JsonKey(readValue: _readOriginalFilename, fromJson: _safeString) final  String originalFilename;
@override@JsonKey(readValue: _readFileSize, fromJson: _safeInt) final  int size;
@override@JsonKey(readValue: _readMimeType, fromJson: _safeString) final  String mimeType;
@override@JsonKey(readValue: _readCreatedAt, fromJson: _dateTimeFromOpenWebUiTimestamp) final  DateTime createdAt;
@override@JsonKey(readValue: _readUpdatedAt, fromJson: _dateTimeFromOpenWebUiTimestamp) final  DateTime updatedAt;
@override@JsonKey(name: 'user_id') final  String? userId;
@override final  String? hash;
 final  Map<String, dynamic>? _metadata;
@override@JsonKey(readValue: _readFileMeta, fromJson: _safeMetadataMap) Map<String, dynamic>? get metadata {
  final value = _metadata;
  if (value == null) return null;
  if (_metadata is EqualUnmodifiableMapView) return _metadata;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}


/// Create a copy of FileInfo
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FileInfoCopyWith<_FileInfo> get copyWith => __$FileInfoCopyWithImpl<_FileInfo>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FileInfoToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FileInfo&&(identical(other.id, id) || other.id == id)&&(identical(other.filename, filename) || other.filename == filename)&&(identical(other.originalFilename, originalFilename) || other.originalFilename == originalFilename)&&(identical(other.size, size) || other.size == size)&&(identical(other.mimeType, mimeType) || other.mimeType == mimeType)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.hash, hash) || other.hash == hash)&&const DeepCollectionEquality().equals(other.metadata, _metadata));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,filename,originalFilename,size,mimeType,createdAt,updatedAt,userId,hash,const DeepCollectionEquality().hash(_metadata));
}

@override
String toString() {
    return 'FileInfo(id: $id, filename: $filename, originalFilename: $originalFilename, size: $size, mimeType: $mimeType, createdAt: $createdAt, updatedAt: $updatedAt, userId: $userId, hash: $hash, metadata: $metadata)';
}


}

/// @nodoc
abstract mixin class _$FileInfoCopyWith<$Res> implements $FileInfoCopyWith<$Res> {
  factory _$FileInfoCopyWith(_FileInfo value, $Res Function(_FileInfo) _then) = __$FileInfoCopyWithImpl;
@override @useResult
$Res call({
 String id, String filename,@JsonKey(readValue: _readOriginalFilename, fromJson: _safeString) String originalFilename,@JsonKey(readValue: _readFileSize, fromJson: _safeInt) int size,@JsonKey(readValue: _readMimeType, fromJson: _safeString) String mimeType,@JsonKey(readValue: _readCreatedAt, fromJson: _dateTimeFromOpenWebUiTimestamp) DateTime createdAt,@JsonKey(readValue: _readUpdatedAt, fromJson: _dateTimeFromOpenWebUiTimestamp) DateTime updatedAt,@JsonKey(name: 'user_id') String? userId, String? hash,@JsonKey(readValue: _readFileMeta, fromJson: _safeMetadataMap) Map<String, dynamic>? metadata
});




}
/// @nodoc
class __$FileInfoCopyWithImpl<$Res>
    implements _$FileInfoCopyWith<$Res> {
  __$FileInfoCopyWithImpl(this._self, this._then);

  final _FileInfo _self;
  final $Res Function(_FileInfo) _then;

/// Create a copy of FileInfo
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? filename = null,Object? originalFilename = null,Object? size = null,Object? mimeType = null,Object? createdAt = null,Object? updatedAt = null,Object? userId = freezed,Object? hash = freezed,Object? metadata = freezed,}) {
  return _then(_FileInfo(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,filename: null == filename ? _self.filename : filename // ignore: cast_nullable_to_non_nullable
as String,originalFilename: null == originalFilename ? _self.originalFilename : originalFilename // ignore: cast_nullable_to_non_nullable
as String,size: null == size ? _self.size : size // ignore: cast_nullable_to_non_nullable
as int,mimeType: null == mimeType ? _self.mimeType : mimeType // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,userId: freezed == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String?,hash: freezed == hash ? _self.hash : hash // ignore: cast_nullable_to_non_nullable
as String?,metadata: freezed == metadata ? _self._metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,
  ));
}


}

// dart format on
