// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'note.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$NoteContent {

/// Raw JSON content from rich text editor (if any)
 Object? get json;/// HTML representation
 String get html;/// Markdown representation
 String get md;
/// Create a copy of NoteContent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoteContentCopyWith<NoteContent> get copyWith => _$NoteContentCopyWithImpl<NoteContent>(this as NoteContent, _$identity);

  /// Serializes this NoteContent to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as NoteContent;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoteContent&&const DeepCollectionEquality().equals(other.json, _this.json)&&(identical(other.html, _this.html) || other.html == _this.html)&&(identical(other.md, _this.md) || other.md == _this.md));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as NoteContent;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.json),_this.html,_this.md);
}

@override
String toString() {
  final _this = this as NoteContent;
  return 'NoteContent(json: ${_this.json}, html: ${_this.html}, md: ${_this.md})';
}


}

/// @nodoc
abstract mixin class $NoteContentCopyWith<$Res>  {
  factory $NoteContentCopyWith(NoteContent value, $Res Function(NoteContent) _then) = _$NoteContentCopyWithImpl;
@useResult
$Res call({
 Object? json, String html, String md
});




}
/// @nodoc
class _$NoteContentCopyWithImpl<$Res>
    implements $NoteContentCopyWith<$Res> {
  _$NoteContentCopyWithImpl(this._self, this._then);

  final NoteContent _self;
  final $Res Function(NoteContent) _then;

/// Create a copy of NoteContent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? json = freezed,Object? html = null,Object? md = null,}) {
  return _then(NoteContent(
json: freezed == json ? _self.json : json ,html: null == html ? _self.html : html // ignore: cast_nullable_to_non_nullable
as String,md: null == md ? _self.md : md // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [NoteContent].
extension NoteContentPatterns on NoteContent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoteContent value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoteContent() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoteContent value)  $default,){
final _that = this;
switch (_that) {
case _NoteContent():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoteContent value)?  $default,){
final _that = this;
switch (_that) {
case _NoteContent() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( Object? json,  String html,  String md)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoteContent() when $default != null:
return $default(_that.json,_that.html,_that.md);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( Object? json,  String html,  String md)  $default,) {final _that = this;
switch (_that) {
case _NoteContent():
return $default(_that.json,_that.html,_that.md);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( Object? json,  String html,  String md)?  $default,) {final _that = this;
switch (_that) {
case _NoteContent() when $default != null:
return $default(_that.json,_that.html,_that.md);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NoteContent implements NoteContent {
  const _NoteContent({this.json, this.html = '', this.md = ''});
  factory _NoteContent.fromJson(Map<String, dynamic> json) => _$NoteContentFromJson(json);

/// Raw JSON content from rich text editor (if any)
@override final  Object? json;
/// HTML representation
@override@JsonKey() final  String html;
/// Markdown representation
@override@JsonKey() final  String md;

/// Create a copy of NoteContent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoteContentCopyWith<_NoteContent> get copyWith => __$NoteContentCopyWithImpl<_NoteContent>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NoteContentToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoteContent&&const DeepCollectionEquality().equals(other.json, json)&&(identical(other.html, html) || other.html == html)&&(identical(other.md, md) || other.md == md));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(json),html,md);
}

@override
String toString() {
    return 'NoteContent(json: $json, html: $html, md: $md)';
}


}

/// @nodoc
abstract mixin class _$NoteContentCopyWith<$Res> implements $NoteContentCopyWith<$Res> {
  factory _$NoteContentCopyWith(_NoteContent value, $Res Function(_NoteContent) _then) = __$NoteContentCopyWithImpl;
@override @useResult
$Res call({
 Object? json, String html, String md
});




}
/// @nodoc
class __$NoteContentCopyWithImpl<$Res>
    implements _$NoteContentCopyWith<$Res> {
  __$NoteContentCopyWithImpl(this._self, this._then);

  final _NoteContent _self;
  final $Res Function(_NoteContent) _then;

/// Create a copy of NoteContent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? json = freezed,Object? html = null,Object? md = null,}) {
  return _then(_NoteContent(
json: freezed == json ? _self.json : json ,html: null == html ? _self.html : html // ignore: cast_nullable_to_non_nullable
as String,md: null == md ? _self.md : md // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$NoteData {

/// The main content of the note
 NoteContent get content;/// Previous versions for undo/history
 List<NoteContent> get versions;/// Attached files (if any)
@_FileListConverter() List<Map<String, dynamic>>? get files;
/// Create a copy of NoteData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoteDataCopyWith<NoteData> get copyWith => _$NoteDataCopyWithImpl<NoteData>(this as NoteData, _$identity);

  /// Serializes this NoteData to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as NoteData;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoteData&&(identical(other.content, _this.content) || other.content == _this.content)&&const DeepCollectionEquality().equals(other.versions, _this.versions)&&const DeepCollectionEquality().equals(other.files, _this.files));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as NoteData;
  return Object.hash(runtimeType,_this.content,const DeepCollectionEquality().hash(_this.versions),const DeepCollectionEquality().hash(_this.files));
}

@override
String toString() {
  final _this = this as NoteData;
  return 'NoteData(content: ${_this.content}, versions: ${_this.versions}, files: ${_this.files})';
}


}

/// @nodoc
abstract mixin class $NoteDataCopyWith<$Res>  {
  factory $NoteDataCopyWith(NoteData value, $Res Function(NoteData) _then) = _$NoteDataCopyWithImpl;
@useResult
$Res call({
 NoteContent content, List<NoteContent> versions,@_FileListConverter() List<Map<String, dynamic>>? files
});


$NoteContentCopyWith<$Res> get content;

}
/// @nodoc
class _$NoteDataCopyWithImpl<$Res>
    implements $NoteDataCopyWith<$Res> {
  _$NoteDataCopyWithImpl(this._self, this._then);

  final NoteData _self;
  final $Res Function(NoteData) _then;

/// Create a copy of NoteData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? content = null,Object? versions = null,Object? files = freezed,}) {
  return _then(NoteData(
content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as NoteContent,versions: null == versions ? _self.versions : versions // ignore: cast_nullable_to_non_nullable
as List<NoteContent>,files: freezed == files ? _self.files : files // ignore: cast_nullable_to_non_nullable
as List<Map<String, dynamic>>?,
  ));
}
/// Create a copy of NoteData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NoteContentCopyWith<$Res> get content {
  
  return $NoteContentCopyWith<$Res>(_self.content, (value) {
    return _then(_self.copyWith(content: value));
  });
}
}


/// Adds pattern-matching-related methods to [NoteData].
extension NoteDataPatterns on NoteData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoteData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoteData() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoteData value)  $default,){
final _that = this;
switch (_that) {
case _NoteData():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoteData value)?  $default,){
final _that = this;
switch (_that) {
case _NoteData() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( NoteContent content,  List<NoteContent> versions, @_FileListConverter()  List<Map<String, dynamic>>? files)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoteData() when $default != null:
return $default(_that.content,_that.versions,_that.files);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( NoteContent content,  List<NoteContent> versions, @_FileListConverter()  List<Map<String, dynamic>>? files)  $default,) {final _that = this;
switch (_that) {
case _NoteData():
return $default(_that.content,_that.versions,_that.files);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( NoteContent content,  List<NoteContent> versions, @_FileListConverter()  List<Map<String, dynamic>>? files)?  $default,) {final _that = this;
switch (_that) {
case _NoteData() when $default != null:
return $default(_that.content,_that.versions,_that.files);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NoteData implements NoteData {
  const _NoteData({this.content = const NoteContent(),  List<NoteContent> versions = const [], @_FileListConverter()  List<Map<String, dynamic>>? files}): _versions = versions,_files = files;
  factory _NoteData.fromJson(Map<String, dynamic> json) => _$NoteDataFromJson(json);

/// The main content of the note
@override@JsonKey() final  NoteContent content;
/// Previous versions for undo/history
 final  List<NoteContent> _versions;
/// Previous versions for undo/history
@override@JsonKey() List<NoteContent> get versions {
  if (_versions is EqualUnmodifiableListView) return _versions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_versions);
}

/// Attached files (if any)
 final  List<Map<String, dynamic>>? _files;
/// Attached files (if any)
@override@_FileListConverter() List<Map<String, dynamic>>? get files {
  final value = _files;
  if (value == null) return null;
  if (_files is EqualUnmodifiableListView) return _files;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of NoteData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoteDataCopyWith<_NoteData> get copyWith => __$NoteDataCopyWithImpl<_NoteData>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NoteDataToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoteData&&(identical(other.content, content) || other.content == content)&&const DeepCollectionEquality().equals(other.versions, _versions)&&const DeepCollectionEquality().equals(other.files, _files));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,content,const DeepCollectionEquality().hash(_versions),const DeepCollectionEquality().hash(_files));
}

@override
String toString() {
    return 'NoteData(content: $content, versions: $versions, files: $files)';
}


}

/// @nodoc
abstract mixin class _$NoteDataCopyWith<$Res> implements $NoteDataCopyWith<$Res> {
  factory _$NoteDataCopyWith(_NoteData value, $Res Function(_NoteData) _then) = __$NoteDataCopyWithImpl;
@override @useResult
$Res call({
 NoteContent content, List<NoteContent> versions,@_FileListConverter() List<Map<String, dynamic>>? files
});


@override $NoteContentCopyWith<$Res> get content;

}
/// @nodoc
class __$NoteDataCopyWithImpl<$Res>
    implements _$NoteDataCopyWith<$Res> {
  __$NoteDataCopyWithImpl(this._self, this._then);

  final _NoteData _self;
  final $Res Function(_NoteData) _then;

/// Create a copy of NoteData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? content = null,Object? versions = null,Object? files = freezed,}) {
  return _then(_NoteData(
content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as NoteContent,versions: null == versions ? _self._versions : versions // ignore: cast_nullable_to_non_nullable
as List<NoteContent>,files: freezed == files ? _self._files : files // ignore: cast_nullable_to_non_nullable
as List<Map<String, dynamic>>?,
  ));
}

/// Create a copy of NoteData
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NoteContentCopyWith<$Res> get content {
  
  return $NoteContentCopyWith<$Res>(_self.content, (value) {
    return _then(_self.copyWith(content: value));
  });
}
}


/// @nodoc
mixin _$NoteUser {

 String get id; String? get name; String? get email;@JsonKey(name: 'profile_image_url') String? get profileImageUrl;
/// Create a copy of NoteUser
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoteUserCopyWith<NoteUser> get copyWith => _$NoteUserCopyWithImpl<NoteUser>(this as NoteUser, _$identity);

  /// Serializes this NoteUser to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as NoteUser;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoteUser&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.profileImageUrl, _this.profileImageUrl) || other.profileImageUrl == _this.profileImageUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as NoteUser;
  return Object.hash(runtimeType,_this.id,_this.name,_this.email,_this.profileImageUrl);
}

@override
String toString() {
  final _this = this as NoteUser;
  return 'NoteUser(id: ${_this.id}, name: ${_this.name}, email: ${_this.email}, profileImageUrl: ${_this.profileImageUrl})';
}


}

/// @nodoc
abstract mixin class $NoteUserCopyWith<$Res>  {
  factory $NoteUserCopyWith(NoteUser value, $Res Function(NoteUser) _then) = _$NoteUserCopyWithImpl;
@useResult
$Res call({
 String id, String? name, String? email,@JsonKey(name: 'profile_image_url') String? profileImageUrl
});




}
/// @nodoc
class _$NoteUserCopyWithImpl<$Res>
    implements $NoteUserCopyWith<$Res> {
  _$NoteUserCopyWithImpl(this._self, this._then);

  final NoteUser _self;
  final $Res Function(NoteUser) _then;

/// Create a copy of NoteUser
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = freezed,Object? email = freezed,Object? profileImageUrl = freezed,}) {
  return _then(NoteUser(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,profileImageUrl: freezed == profileImageUrl ? _self.profileImageUrl : profileImageUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [NoteUser].
extension NoteUserPatterns on NoteUser {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoteUser value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoteUser() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoteUser value)  $default,){
final _that = this;
switch (_that) {
case _NoteUser():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoteUser value)?  $default,){
final _that = this;
switch (_that) {
case _NoteUser() when $default != null:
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
case _NoteUser() when $default != null:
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
case _NoteUser():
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
case _NoteUser() when $default != null:
return $default(_that.id,_that.name,_that.email,_that.profileImageUrl);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NoteUser implements NoteUser {
  const _NoteUser({required this.id, this.name, this.email, @JsonKey(name: 'profile_image_url') this.profileImageUrl});
  factory _NoteUser.fromJson(Map<String, dynamic> json) => _$NoteUserFromJson(json);

@override final  String id;
@override final  String? name;
@override final  String? email;
@override@JsonKey(name: 'profile_image_url') final  String? profileImageUrl;

/// Create a copy of NoteUser
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoteUserCopyWith<_NoteUser> get copyWith => __$NoteUserCopyWithImpl<_NoteUser>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NoteUserToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoteUser&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.email, email) || other.email == email)&&(identical(other.profileImageUrl, profileImageUrl) || other.profileImageUrl == profileImageUrl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,email,profileImageUrl);
}

@override
String toString() {
    return 'NoteUser(id: $id, name: $name, email: $email, profileImageUrl: $profileImageUrl)';
}


}

/// @nodoc
abstract mixin class _$NoteUserCopyWith<$Res> implements $NoteUserCopyWith<$Res> {
  factory _$NoteUserCopyWith(_NoteUser value, $Res Function(_NoteUser) _then) = __$NoteUserCopyWithImpl;
@override @useResult
$Res call({
 String id, String? name, String? email,@JsonKey(name: 'profile_image_url') String? profileImageUrl
});




}
/// @nodoc
class __$NoteUserCopyWithImpl<$Res>
    implements _$NoteUserCopyWith<$Res> {
  __$NoteUserCopyWithImpl(this._self, this._then);

  final _NoteUser _self;
  final $Res Function(_NoteUser) _then;

/// Create a copy of NoteUser
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = freezed,Object? email = freezed,Object? profileImageUrl = freezed,}) {
  return _then(_NoteUser(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,profileImageUrl: freezed == profileImageUrl ? _self.profileImageUrl : profileImageUrl // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$Note {

 String get id;/// User ID - may be null in list responses (NoteItemResponse)
/// Can be extracted from user.id if present
@JsonKey(name: 'user_id', readValue: _readUserId) String? get userId; String get title;/// Note content and associated data
@_NoteDataConverter() NoteData get data;/// Additional metadata
@_MetadataConverter() Map<String, dynamic>? get meta;/// Whether the note is pinned in the sidebar.
@JsonKey(name: 'is_pinned') bool get isPinned;/// Access control settings
@JsonKey(name: 'access_control')@_MetadataConverter() Map<String, dynamic>? get accessControl;/// Creation timestamp in nanoseconds
@JsonKey(name: 'created_at') int get createdAt;/// Last update timestamp in nanoseconds
@JsonKey(name: 'updated_at') int get updatedAt;/// User who created the note (optional, from extended response)
 NoteUser? get user;/// Whether the signed-in account may edit this note. Only the detail
/// endpoint reports it, so list rows leave it null; null means unknown,
/// not read-only.
@JsonKey(name: 'write_access', includeIfNull: false) bool? get writeAccess;/// The note's current resource grants, as the server returned them. Kept
/// as raw maps so principal kinds this client does not model survive.
@JsonKey(name: 'access_grants', includeIfNull: false)@_GrantListConverter() List<Map<String, dynamic>>? get accessGrants;
/// Create a copy of Note
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoteCopyWith<Note> get copyWith => _$NoteCopyWithImpl<Note>(this as Note, _$identity);

  /// Serializes this Note to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Note;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Note&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.userId, _this.userId) || other.userId == _this.userId)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.data, _this.data) || other.data == _this.data)&&const DeepCollectionEquality().equals(other.meta, _this.meta)&&(identical(other.isPinned, _this.isPinned) || other.isPinned == _this.isPinned)&&const DeepCollectionEquality().equals(other.accessControl, _this.accessControl)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt)&&(identical(other.user, _this.user) || other.user == _this.user)&&(identical(other.writeAccess, _this.writeAccess) || other.writeAccess == _this.writeAccess)&&const DeepCollectionEquality().equals(other.accessGrants, _this.accessGrants));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Note;
  return Object.hash(runtimeType,_this.id,_this.userId,_this.title,_this.data,const DeepCollectionEquality().hash(_this.meta),_this.isPinned,const DeepCollectionEquality().hash(_this.accessControl),_this.createdAt,_this.updatedAt,_this.user,_this.writeAccess,const DeepCollectionEquality().hash(_this.accessGrants));
}

@override
String toString() {
  final _this = this as Note;
  return 'Note(id: ${_this.id}, userId: ${_this.userId}, title: ${_this.title}, data: ${_this.data}, meta: ${_this.meta}, isPinned: ${_this.isPinned}, accessControl: ${_this.accessControl}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, user: ${_this.user}, writeAccess: ${_this.writeAccess}, accessGrants: ${_this.accessGrants})';
}


}

/// @nodoc
abstract mixin class $NoteCopyWith<$Res>  {
  factory $NoteCopyWith(Note value, $Res Function(Note) _then) = _$NoteCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'user_id', readValue: _readUserId) String? userId, String title,@_NoteDataConverter() NoteData data,@_MetadataConverter() Map<String, dynamic>? meta,@JsonKey(name: 'is_pinned') bool isPinned,@JsonKey(name: 'access_control')@_MetadataConverter() Map<String, dynamic>? accessControl,@JsonKey(name: 'created_at') int createdAt,@JsonKey(name: 'updated_at') int updatedAt, NoteUser? user,@JsonKey(name: 'write_access', includeIfNull: false) bool? writeAccess,@JsonKey(name: 'access_grants', includeIfNull: false)@_GrantListConverter() List<Map<String, dynamic>>? accessGrants
});


$NoteDataCopyWith<$Res> get data;$NoteUserCopyWith<$Res>? get user;

}
/// @nodoc
class _$NoteCopyWithImpl<$Res>
    implements $NoteCopyWith<$Res> {
  _$NoteCopyWithImpl(this._self, this._then);

  final Note _self;
  final $Res Function(Note) _then;

/// Create a copy of Note
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? userId = freezed,Object? title = null,Object? data = null,Object? meta = freezed,Object? isPinned = null,Object? accessControl = freezed,Object? createdAt = null,Object? updatedAt = null,Object? user = freezed,Object? writeAccess = freezed,Object? accessGrants = freezed,}) {
  return _then(Note(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userId: freezed == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String?,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as NoteData,meta: freezed == meta ? _self.meta : meta // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,isPinned: null == isPinned ? _self.isPinned : isPinned // ignore: cast_nullable_to_non_nullable
as bool,accessControl: freezed == accessControl ? _self.accessControl : accessControl // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as int,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as int,user: freezed == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as NoteUser?,writeAccess: freezed == writeAccess ? _self.writeAccess : writeAccess // ignore: cast_nullable_to_non_nullable
as bool?,accessGrants: freezed == accessGrants ? _self.accessGrants : accessGrants // ignore: cast_nullable_to_non_nullable
as List<Map<String, dynamic>>?,
  ));
}
/// Create a copy of Note
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NoteDataCopyWith<$Res> get data {
  
  return $NoteDataCopyWith<$Res>(_self.data, (value) {
    return _then(_self.copyWith(data: value));
  });
}/// Create a copy of Note
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NoteUserCopyWith<$Res>? get user {
    if (_self.user == null) {
    return null;
  }

  return $NoteUserCopyWith<$Res>(_self.user!, (value) {
    return _then(_self.copyWith(user: value));
  });
}
}


/// Adds pattern-matching-related methods to [Note].
extension NotePatterns on Note {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Note value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Note() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Note value)  $default,){
final _that = this;
switch (_that) {
case _Note():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Note value)?  $default,){
final _that = this;
switch (_that) {
case _Note() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'user_id', readValue: _readUserId)  String? userId,  String title, @_NoteDataConverter()  NoteData data, @_MetadataConverter()  Map<String, dynamic>? meta, @JsonKey(name: 'is_pinned')  bool isPinned, @JsonKey(name: 'access_control')@_MetadataConverter()  Map<String, dynamic>? accessControl, @JsonKey(name: 'created_at')  int createdAt, @JsonKey(name: 'updated_at')  int updatedAt,  NoteUser? user, @JsonKey(name: 'write_access', includeIfNull: false)  bool? writeAccess, @JsonKey(name: 'access_grants', includeIfNull: false)@_GrantListConverter()  List<Map<String, dynamic>>? accessGrants)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Note() when $default != null:
return $default(_that.id,_that.userId,_that.title,_that.data,_that.meta,_that.isPinned,_that.accessControl,_that.createdAt,_that.updatedAt,_that.user,_that.writeAccess,_that.accessGrants);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'user_id', readValue: _readUserId)  String? userId,  String title, @_NoteDataConverter()  NoteData data, @_MetadataConverter()  Map<String, dynamic>? meta, @JsonKey(name: 'is_pinned')  bool isPinned, @JsonKey(name: 'access_control')@_MetadataConverter()  Map<String, dynamic>? accessControl, @JsonKey(name: 'created_at')  int createdAt, @JsonKey(name: 'updated_at')  int updatedAt,  NoteUser? user, @JsonKey(name: 'write_access', includeIfNull: false)  bool? writeAccess, @JsonKey(name: 'access_grants', includeIfNull: false)@_GrantListConverter()  List<Map<String, dynamic>>? accessGrants)  $default,) {final _that = this;
switch (_that) {
case _Note():
return $default(_that.id,_that.userId,_that.title,_that.data,_that.meta,_that.isPinned,_that.accessControl,_that.createdAt,_that.updatedAt,_that.user,_that.writeAccess,_that.accessGrants);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'user_id', readValue: _readUserId)  String? userId,  String title, @_NoteDataConverter()  NoteData data, @_MetadataConverter()  Map<String, dynamic>? meta, @JsonKey(name: 'is_pinned')  bool isPinned, @JsonKey(name: 'access_control')@_MetadataConverter()  Map<String, dynamic>? accessControl, @JsonKey(name: 'created_at')  int createdAt, @JsonKey(name: 'updated_at')  int updatedAt,  NoteUser? user, @JsonKey(name: 'write_access', includeIfNull: false)  bool? writeAccess, @JsonKey(name: 'access_grants', includeIfNull: false)@_GrantListConverter()  List<Map<String, dynamic>>? accessGrants)?  $default,) {final _that = this;
switch (_that) {
case _Note() when $default != null:
return $default(_that.id,_that.userId,_that.title,_that.data,_that.meta,_that.isPinned,_that.accessControl,_that.createdAt,_that.updatedAt,_that.user,_that.writeAccess,_that.accessGrants);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Note extends Note {
  const _Note({required this.id, @JsonKey(name: 'user_id', readValue: _readUserId) this.userId, required this.title, @_NoteDataConverter() this.data = const NoteData(), @_MetadataConverter()  Map<String, dynamic>? meta, @JsonKey(name: 'is_pinned') this.isPinned = false, @JsonKey(name: 'access_control')@_MetadataConverter()  Map<String, dynamic>? accessControl, @JsonKey(name: 'created_at') required this.createdAt, @JsonKey(name: 'updated_at') required this.updatedAt, this.user, @JsonKey(name: 'write_access', includeIfNull: false) this.writeAccess, @JsonKey(name: 'access_grants', includeIfNull: false)@_GrantListConverter()  List<Map<String, dynamic>>? accessGrants}): _meta = meta,_accessControl = accessControl,_accessGrants = accessGrants,super._();
  factory _Note.fromJson(Map<String, dynamic> json) => _$NoteFromJson(json);

@override final  String id;
/// User ID - may be null in list responses (NoteItemResponse)
/// Can be extracted from user.id if present
@override@JsonKey(name: 'user_id', readValue: _readUserId) final  String? userId;
@override final  String title;
/// Note content and associated data
@override@JsonKey()@_NoteDataConverter() final  NoteData data;
/// Additional metadata
 final  Map<String, dynamic>? _meta;
/// Additional metadata
@override@_MetadataConverter() Map<String, dynamic>? get meta {
  final value = _meta;
  if (value == null) return null;
  if (_meta is EqualUnmodifiableMapView) return _meta;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

/// Whether the note is pinned in the sidebar.
@override@JsonKey(name: 'is_pinned') final  bool isPinned;
/// Access control settings
 final  Map<String, dynamic>? _accessControl;
/// Access control settings
@override@JsonKey(name: 'access_control')@_MetadataConverter() Map<String, dynamic>? get accessControl {
  final value = _accessControl;
  if (value == null) return null;
  if (_accessControl is EqualUnmodifiableMapView) return _accessControl;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

/// Creation timestamp in nanoseconds
@override@JsonKey(name: 'created_at') final  int createdAt;
/// Last update timestamp in nanoseconds
@override@JsonKey(name: 'updated_at') final  int updatedAt;
/// User who created the note (optional, from extended response)
@override final  NoteUser? user;
/// Whether the signed-in account may edit this note. Only the detail
/// endpoint reports it, so list rows leave it null; null means unknown,
/// not read-only.
@override@JsonKey(name: 'write_access', includeIfNull: false) final  bool? writeAccess;
/// The note's current resource grants, as the server returned them. Kept
/// as raw maps so principal kinds this client does not model survive.
 final  List<Map<String, dynamic>>? _accessGrants;
/// The note's current resource grants, as the server returned them. Kept
/// as raw maps so principal kinds this client does not model survive.
@override@JsonKey(name: 'access_grants', includeIfNull: false)@_GrantListConverter() List<Map<String, dynamic>>? get accessGrants {
  final value = _accessGrants;
  if (value == null) return null;
  if (_accessGrants is EqualUnmodifiableListView) return _accessGrants;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of Note
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoteCopyWith<_Note> get copyWith => __$NoteCopyWithImpl<_Note>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NoteToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Note&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.title, title) || other.title == title)&&(identical(other.data, data) || other.data == data)&&const DeepCollectionEquality().equals(other.meta, _meta)&&(identical(other.isPinned, isPinned) || other.isPinned == isPinned)&&const DeepCollectionEquality().equals(other.accessControl, _accessControl)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.user, user) || other.user == user)&&(identical(other.writeAccess, writeAccess) || other.writeAccess == writeAccess)&&const DeepCollectionEquality().equals(other.accessGrants, _accessGrants));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,userId,title,data,const DeepCollectionEquality().hash(_meta),isPinned,const DeepCollectionEquality().hash(_accessControl),createdAt,updatedAt,user,writeAccess,const DeepCollectionEquality().hash(_accessGrants));
}

@override
String toString() {
    return 'Note(id: $id, userId: $userId, title: $title, data: $data, meta: $meta, isPinned: $isPinned, accessControl: $accessControl, createdAt: $createdAt, updatedAt: $updatedAt, user: $user, writeAccess: $writeAccess, accessGrants: $accessGrants)';
}


}

/// @nodoc
abstract mixin class _$NoteCopyWith<$Res> implements $NoteCopyWith<$Res> {
  factory _$NoteCopyWith(_Note value, $Res Function(_Note) _then) = __$NoteCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'user_id', readValue: _readUserId) String? userId, String title,@_NoteDataConverter() NoteData data,@_MetadataConverter() Map<String, dynamic>? meta,@JsonKey(name: 'is_pinned') bool isPinned,@JsonKey(name: 'access_control')@_MetadataConverter() Map<String, dynamic>? accessControl,@JsonKey(name: 'created_at') int createdAt,@JsonKey(name: 'updated_at') int updatedAt, NoteUser? user,@JsonKey(name: 'write_access', includeIfNull: false) bool? writeAccess,@JsonKey(name: 'access_grants', includeIfNull: false)@_GrantListConverter() List<Map<String, dynamic>>? accessGrants
});


@override $NoteDataCopyWith<$Res> get data;@override $NoteUserCopyWith<$Res>? get user;

}
/// @nodoc
class __$NoteCopyWithImpl<$Res>
    implements _$NoteCopyWith<$Res> {
  __$NoteCopyWithImpl(this._self, this._then);

  final _Note _self;
  final $Res Function(_Note) _then;

/// Create a copy of Note
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? userId = freezed,Object? title = null,Object? data = null,Object? meta = freezed,Object? isPinned = null,Object? accessControl = freezed,Object? createdAt = null,Object? updatedAt = null,Object? user = freezed,Object? writeAccess = freezed,Object? accessGrants = freezed,}) {
  return _then(_Note(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userId: freezed == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String?,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,data: null == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as NoteData,meta: freezed == meta ? _self._meta : meta // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,isPinned: null == isPinned ? _self.isPinned : isPinned // ignore: cast_nullable_to_non_nullable
as bool,accessControl: freezed == accessControl ? _self._accessControl : accessControl // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as int,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as int,user: freezed == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as NoteUser?,writeAccess: freezed == writeAccess ? _self.writeAccess : writeAccess // ignore: cast_nullable_to_non_nullable
as bool?,accessGrants: freezed == accessGrants ? _self._accessGrants : accessGrants // ignore: cast_nullable_to_non_nullable
as List<Map<String, dynamic>>?,
  ));
}

/// Create a copy of Note
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NoteDataCopyWith<$Res> get data {
  
  return $NoteDataCopyWith<$Res>(_self.data, (value) {
    return _then(_self.copyWith(data: value));
  });
}/// Create a copy of Note
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NoteUserCopyWith<$Res>? get user {
    if (_self.user == null) {
    return null;
  }

  return $NoteUserCopyWith<$Res>(_self.user!, (value) {
    return _then(_self.copyWith(user: value));
  });
}
}


/// @nodoc
mixin _$NoteForm {

 String get title; NoteData? get data; Map<String, dynamic>? get meta;@JsonKey(name: 'access_control') Map<String, dynamic>? get accessControl;
/// Create a copy of NoteForm
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoteFormCopyWith<NoteForm> get copyWith => _$NoteFormCopyWithImpl<NoteForm>(this as NoteForm, _$identity);

  /// Serializes this NoteForm to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as NoteForm;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoteForm&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.data, _this.data) || other.data == _this.data)&&const DeepCollectionEquality().equals(other.meta, _this.meta)&&const DeepCollectionEquality().equals(other.accessControl, _this.accessControl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as NoteForm;
  return Object.hash(runtimeType,_this.title,_this.data,const DeepCollectionEquality().hash(_this.meta),const DeepCollectionEquality().hash(_this.accessControl));
}

@override
String toString() {
  final _this = this as NoteForm;
  return 'NoteForm(title: ${_this.title}, data: ${_this.data}, meta: ${_this.meta}, accessControl: ${_this.accessControl})';
}


}

/// @nodoc
abstract mixin class $NoteFormCopyWith<$Res>  {
  factory $NoteFormCopyWith(NoteForm value, $Res Function(NoteForm) _then) = _$NoteFormCopyWithImpl;
@useResult
$Res call({
 String title, NoteData? data, Map<String, dynamic>? meta,@JsonKey(name: 'access_control') Map<String, dynamic>? accessControl
});


$NoteDataCopyWith<$Res>? get data;

}
/// @nodoc
class _$NoteFormCopyWithImpl<$Res>
    implements $NoteFormCopyWith<$Res> {
  _$NoteFormCopyWithImpl(this._self, this._then);

  final NoteForm _self;
  final $Res Function(NoteForm) _then;

/// Create a copy of NoteForm
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = null,Object? data = freezed,Object? meta = freezed,Object? accessControl = freezed,}) {
  return _then(NoteForm(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as NoteData?,meta: freezed == meta ? _self.meta : meta // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,accessControl: freezed == accessControl ? _self.accessControl : accessControl // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,
  ));
}
/// Create a copy of NoteForm
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NoteDataCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $NoteDataCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// Adds pattern-matching-related methods to [NoteForm].
extension NoteFormPatterns on NoteForm {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoteForm value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoteForm() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoteForm value)  $default,){
final _that = this;
switch (_that) {
case _NoteForm():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoteForm value)?  $default,){
final _that = this;
switch (_that) {
case _NoteForm() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String title,  NoteData? data,  Map<String, dynamic>? meta, @JsonKey(name: 'access_control')  Map<String, dynamic>? accessControl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoteForm() when $default != null:
return $default(_that.title,_that.data,_that.meta,_that.accessControl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String title,  NoteData? data,  Map<String, dynamic>? meta, @JsonKey(name: 'access_control')  Map<String, dynamic>? accessControl)  $default,) {final _that = this;
switch (_that) {
case _NoteForm():
return $default(_that.title,_that.data,_that.meta,_that.accessControl);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String title,  NoteData? data,  Map<String, dynamic>? meta, @JsonKey(name: 'access_control')  Map<String, dynamic>? accessControl)?  $default,) {final _that = this;
switch (_that) {
case _NoteForm() when $default != null:
return $default(_that.title,_that.data,_that.meta,_that.accessControl);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NoteForm implements NoteForm {
  const _NoteForm({required this.title, this.data,  Map<String, dynamic>? meta, @JsonKey(name: 'access_control')  Map<String, dynamic>? accessControl}): _meta = meta,_accessControl = accessControl;
  factory _NoteForm.fromJson(Map<String, dynamic> json) => _$NoteFormFromJson(json);

@override final  String title;
@override final  NoteData? data;
 final  Map<String, dynamic>? _meta;
@override Map<String, dynamic>? get meta {
  final value = _meta;
  if (value == null) return null;
  if (_meta is EqualUnmodifiableMapView) return _meta;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

 final  Map<String, dynamic>? _accessControl;
@override@JsonKey(name: 'access_control') Map<String, dynamic>? get accessControl {
  final value = _accessControl;
  if (value == null) return null;
  if (_accessControl is EqualUnmodifiableMapView) return _accessControl;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}


/// Create a copy of NoteForm
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoteFormCopyWith<_NoteForm> get copyWith => __$NoteFormCopyWithImpl<_NoteForm>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NoteFormToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoteForm&&(identical(other.title, title) || other.title == title)&&(identical(other.data, data) || other.data == data)&&const DeepCollectionEquality().equals(other.meta, _meta)&&const DeepCollectionEquality().equals(other.accessControl, _accessControl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,title,data,const DeepCollectionEquality().hash(_meta),const DeepCollectionEquality().hash(_accessControl));
}

@override
String toString() {
    return 'NoteForm(title: $title, data: $data, meta: $meta, accessControl: $accessControl)';
}


}

/// @nodoc
abstract mixin class _$NoteFormCopyWith<$Res> implements $NoteFormCopyWith<$Res> {
  factory _$NoteFormCopyWith(_NoteForm value, $Res Function(_NoteForm) _then) = __$NoteFormCopyWithImpl;
@override @useResult
$Res call({
 String title, NoteData? data, Map<String, dynamic>? meta,@JsonKey(name: 'access_control') Map<String, dynamic>? accessControl
});


@override $NoteDataCopyWith<$Res>? get data;

}
/// @nodoc
class __$NoteFormCopyWithImpl<$Res>
    implements _$NoteFormCopyWith<$Res> {
  __$NoteFormCopyWithImpl(this._self, this._then);

  final _NoteForm _self;
  final $Res Function(_NoteForm) _then;

/// Create a copy of NoteForm
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = null,Object? data = freezed,Object? meta = freezed,Object? accessControl = freezed,}) {
  return _then(_NoteForm(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as NoteData?,meta: freezed == meta ? _self._meta : meta // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,accessControl: freezed == accessControl ? _self._accessControl : accessControl // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,
  ));
}

/// Create a copy of NoteForm
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NoteDataCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $NoteDataCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// @nodoc
mixin _$NoteUpdateForm {

 String? get title; NoteData? get data; Map<String, dynamic>? get meta;@JsonKey(name: 'access_control') Map<String, dynamic>? get accessControl;
/// Create a copy of NoteUpdateForm
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$NoteUpdateFormCopyWith<NoteUpdateForm> get copyWith => _$NoteUpdateFormCopyWithImpl<NoteUpdateForm>(this as NoteUpdateForm, _$identity);

  /// Serializes this NoteUpdateForm to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as NoteUpdateForm;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is NoteUpdateForm&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.data, _this.data) || other.data == _this.data)&&const DeepCollectionEquality().equals(other.meta, _this.meta)&&const DeepCollectionEquality().equals(other.accessControl, _this.accessControl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as NoteUpdateForm;
  return Object.hash(runtimeType,_this.title,_this.data,const DeepCollectionEquality().hash(_this.meta),const DeepCollectionEquality().hash(_this.accessControl));
}

@override
String toString() {
  final _this = this as NoteUpdateForm;
  return 'NoteUpdateForm(title: ${_this.title}, data: ${_this.data}, meta: ${_this.meta}, accessControl: ${_this.accessControl})';
}


}

/// @nodoc
abstract mixin class $NoteUpdateFormCopyWith<$Res>  {
  factory $NoteUpdateFormCopyWith(NoteUpdateForm value, $Res Function(NoteUpdateForm) _then) = _$NoteUpdateFormCopyWithImpl;
@useResult
$Res call({
 String? title, NoteData? data, Map<String, dynamic>? meta,@JsonKey(name: 'access_control') Map<String, dynamic>? accessControl
});


$NoteDataCopyWith<$Res>? get data;

}
/// @nodoc
class _$NoteUpdateFormCopyWithImpl<$Res>
    implements $NoteUpdateFormCopyWith<$Res> {
  _$NoteUpdateFormCopyWithImpl(this._self, this._then);

  final NoteUpdateForm _self;
  final $Res Function(NoteUpdateForm) _then;

/// Create a copy of NoteUpdateForm
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = freezed,Object? data = freezed,Object? meta = freezed,Object? accessControl = freezed,}) {
  return _then(NoteUpdateForm(
title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as NoteData?,meta: freezed == meta ? _self.meta : meta // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,accessControl: freezed == accessControl ? _self.accessControl : accessControl // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,
  ));
}
/// Create a copy of NoteUpdateForm
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NoteDataCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $NoteDataCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}


/// Adds pattern-matching-related methods to [NoteUpdateForm].
extension NoteUpdateFormPatterns on NoteUpdateForm {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _NoteUpdateForm value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _NoteUpdateForm() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _NoteUpdateForm value)  $default,){
final _that = this;
switch (_that) {
case _NoteUpdateForm():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _NoteUpdateForm value)?  $default,){
final _that = this;
switch (_that) {
case _NoteUpdateForm() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? title,  NoteData? data,  Map<String, dynamic>? meta, @JsonKey(name: 'access_control')  Map<String, dynamic>? accessControl)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _NoteUpdateForm() when $default != null:
return $default(_that.title,_that.data,_that.meta,_that.accessControl);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? title,  NoteData? data,  Map<String, dynamic>? meta, @JsonKey(name: 'access_control')  Map<String, dynamic>? accessControl)  $default,) {final _that = this;
switch (_that) {
case _NoteUpdateForm():
return $default(_that.title,_that.data,_that.meta,_that.accessControl);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? title,  NoteData? data,  Map<String, dynamic>? meta, @JsonKey(name: 'access_control')  Map<String, dynamic>? accessControl)?  $default,) {final _that = this;
switch (_that) {
case _NoteUpdateForm() when $default != null:
return $default(_that.title,_that.data,_that.meta,_that.accessControl);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _NoteUpdateForm implements NoteUpdateForm {
  const _NoteUpdateForm({this.title, this.data,  Map<String, dynamic>? meta, @JsonKey(name: 'access_control')  Map<String, dynamic>? accessControl}): _meta = meta,_accessControl = accessControl;
  factory _NoteUpdateForm.fromJson(Map<String, dynamic> json) => _$NoteUpdateFormFromJson(json);

@override final  String? title;
@override final  NoteData? data;
 final  Map<String, dynamic>? _meta;
@override Map<String, dynamic>? get meta {
  final value = _meta;
  if (value == null) return null;
  if (_meta is EqualUnmodifiableMapView) return _meta;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

 final  Map<String, dynamic>? _accessControl;
@override@JsonKey(name: 'access_control') Map<String, dynamic>? get accessControl {
  final value = _accessControl;
  if (value == null) return null;
  if (_accessControl is EqualUnmodifiableMapView) return _accessControl;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}


/// Create a copy of NoteUpdateForm
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$NoteUpdateFormCopyWith<_NoteUpdateForm> get copyWith => __$NoteUpdateFormCopyWithImpl<_NoteUpdateForm>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$NoteUpdateFormToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _NoteUpdateForm&&(identical(other.title, title) || other.title == title)&&(identical(other.data, data) || other.data == data)&&const DeepCollectionEquality().equals(other.meta, _meta)&&const DeepCollectionEquality().equals(other.accessControl, _accessControl));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,title,data,const DeepCollectionEquality().hash(_meta),const DeepCollectionEquality().hash(_accessControl));
}

@override
String toString() {
    return 'NoteUpdateForm(title: $title, data: $data, meta: $meta, accessControl: $accessControl)';
}


}

/// @nodoc
abstract mixin class _$NoteUpdateFormCopyWith<$Res> implements $NoteUpdateFormCopyWith<$Res> {
  factory _$NoteUpdateFormCopyWith(_NoteUpdateForm value, $Res Function(_NoteUpdateForm) _then) = __$NoteUpdateFormCopyWithImpl;
@override @useResult
$Res call({
 String? title, NoteData? data, Map<String, dynamic>? meta,@JsonKey(name: 'access_control') Map<String, dynamic>? accessControl
});


@override $NoteDataCopyWith<$Res>? get data;

}
/// @nodoc
class __$NoteUpdateFormCopyWithImpl<$Res>
    implements _$NoteUpdateFormCopyWith<$Res> {
  __$NoteUpdateFormCopyWithImpl(this._self, this._then);

  final _NoteUpdateForm _self;
  final $Res Function(_NoteUpdateForm) _then;

/// Create a copy of NoteUpdateForm
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = freezed,Object? data = freezed,Object? meta = freezed,Object? accessControl = freezed,}) {
  return _then(_NoteUpdateForm(
title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,data: freezed == data ? _self.data : data // ignore: cast_nullable_to_non_nullable
as NoteData?,meta: freezed == meta ? _self._meta : meta // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,accessControl: freezed == accessControl ? _self._accessControl : accessControl // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,
  ));
}

/// Create a copy of NoteUpdateForm
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$NoteDataCopyWith<$Res>? get data {
    if (_self.data == null) {
    return null;
  }

  return $NoteDataCopyWith<$Res>(_self.data!, (value) {
    return _then(_self.copyWith(data: value));
  });
}
}

// dart format on
