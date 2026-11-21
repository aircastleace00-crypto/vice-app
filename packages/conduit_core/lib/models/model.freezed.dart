// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Model {

 String get id; String get name; String? get description; bool get isMultimodal; bool get supportsStreaming; bool get supportsRAG; Map<String, dynamic>? get capabilities; Map<String, dynamic>? get metadata; List<String>? get supportedParameters; List<String>? get toolIds;/// Toggleable filters that can be enabled/disabled per chat.
/// These come from OpenWebUI filters with `toggle = True`.
 List<ToggleFilter>? get filters;
/// Create a copy of Model
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ModelCopyWith<Model> get copyWith => _$ModelCopyWithImpl<Model>(this as Model, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Model;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Model&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.isMultimodal, _this.isMultimodal) || other.isMultimodal == _this.isMultimodal)&&(identical(other.supportsStreaming, _this.supportsStreaming) || other.supportsStreaming == _this.supportsStreaming)&&(identical(other.supportsRAG, _this.supportsRAG) || other.supportsRAG == _this.supportsRAG)&&const DeepCollectionEquality().equals(other.capabilities, _this.capabilities)&&const DeepCollectionEquality().equals(other.metadata, _this.metadata)&&const DeepCollectionEquality().equals(other.supportedParameters, _this.supportedParameters)&&const DeepCollectionEquality().equals(other.toolIds, _this.toolIds)&&const DeepCollectionEquality().equals(other.filters, _this.filters));
}


@override
int get hashCode {
  final _this = this as Model;
  return Object.hash(runtimeType,_this.id,_this.name,_this.description,_this.isMultimodal,_this.supportsStreaming,_this.supportsRAG,const DeepCollectionEquality().hash(_this.capabilities),const DeepCollectionEquality().hash(_this.metadata),const DeepCollectionEquality().hash(_this.supportedParameters),const DeepCollectionEquality().hash(_this.toolIds),const DeepCollectionEquality().hash(_this.filters));
}

@override
String toString() {
  final _this = this as Model;
  return 'Model(id: ${_this.id}, name: ${_this.name}, description: ${_this.description}, isMultimodal: ${_this.isMultimodal}, supportsStreaming: ${_this.supportsStreaming}, supportsRAG: ${_this.supportsRAG}, capabilities: ${_this.capabilities}, metadata: ${_this.metadata}, supportedParameters: ${_this.supportedParameters}, toolIds: ${_this.toolIds}, filters: ${_this.filters})';
}


}

/// @nodoc
abstract mixin class $ModelCopyWith<$Res>  {
  factory $ModelCopyWith(Model value, $Res Function(Model) _then) = _$ModelCopyWithImpl;
@useResult
$Res call({
 String id, String name, String? description, bool isMultimodal, bool supportsStreaming, bool supportsRAG, Map<String, dynamic>? capabilities, Map<String, dynamic>? metadata, List<String>? supportedParameters, List<String>? toolIds, List<ToggleFilter>? filters
});




}
/// @nodoc
class _$ModelCopyWithImpl<$Res>
    implements $ModelCopyWith<$Res> {
  _$ModelCopyWithImpl(this._self, this._then);

  final Model _self;
  final $Res Function(Model) _then;

/// Create a copy of Model
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = freezed,Object? isMultimodal = null,Object? supportsStreaming = null,Object? supportsRAG = null,Object? capabilities = freezed,Object? metadata = freezed,Object? supportedParameters = freezed,Object? toolIds = freezed,Object? filters = freezed,}) {
  return _then(Model(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,isMultimodal: null == isMultimodal ? _self.isMultimodal : isMultimodal // ignore: cast_nullable_to_non_nullable
as bool,supportsStreaming: null == supportsStreaming ? _self.supportsStreaming : supportsStreaming // ignore: cast_nullable_to_non_nullable
as bool,supportsRAG: null == supportsRAG ? _self.supportsRAG : supportsRAG // ignore: cast_nullable_to_non_nullable
as bool,capabilities: freezed == capabilities ? _self.capabilities : capabilities // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,metadata: freezed == metadata ? _self.metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,supportedParameters: freezed == supportedParameters ? _self.supportedParameters : supportedParameters // ignore: cast_nullable_to_non_nullable
as List<String>?,toolIds: freezed == toolIds ? _self.toolIds : toolIds // ignore: cast_nullable_to_non_nullable
as List<String>?,filters: freezed == filters ? _self.filters : filters // ignore: cast_nullable_to_non_nullable
as List<ToggleFilter>?,
  ));
}

}


/// Adds pattern-matching-related methods to [Model].
extension ModelPatterns on Model {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Model value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Model() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Model value)  $default,){
final _that = this;
switch (_that) {
case _Model():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Model value)?  $default,){
final _that = this;
switch (_that) {
case _Model() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String? description,  bool isMultimodal,  bool supportsStreaming,  bool supportsRAG,  Map<String, dynamic>? capabilities,  Map<String, dynamic>? metadata,  List<String>? supportedParameters,  List<String>? toolIds,  List<ToggleFilter>? filters)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Model() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.isMultimodal,_that.supportsStreaming,_that.supportsRAG,_that.capabilities,_that.metadata,_that.supportedParameters,_that.toolIds,_that.filters);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String? description,  bool isMultimodal,  bool supportsStreaming,  bool supportsRAG,  Map<String, dynamic>? capabilities,  Map<String, dynamic>? metadata,  List<String>? supportedParameters,  List<String>? toolIds,  List<ToggleFilter>? filters)  $default,) {final _that = this;
switch (_that) {
case _Model():
return $default(_that.id,_that.name,_that.description,_that.isMultimodal,_that.supportsStreaming,_that.supportsRAG,_that.capabilities,_that.metadata,_that.supportedParameters,_that.toolIds,_that.filters);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String? description,  bool isMultimodal,  bool supportsStreaming,  bool supportsRAG,  Map<String, dynamic>? capabilities,  Map<String, dynamic>? metadata,  List<String>? supportedParameters,  List<String>? toolIds,  List<ToggleFilter>? filters)?  $default,) {final _that = this;
switch (_that) {
case _Model() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.isMultimodal,_that.supportsStreaming,_that.supportsRAG,_that.capabilities,_that.metadata,_that.supportedParameters,_that.toolIds,_that.filters);case _:
  return null;

}
}

}

/// @nodoc


class _Model extends Model {
  const _Model({required this.id, required this.name, this.description, this.isMultimodal = false, this.supportsStreaming = false, this.supportsRAG = false,  Map<String, dynamic>? capabilities,  Map<String, dynamic>? metadata,  List<String>? supportedParameters,  List<String>? toolIds,  List<ToggleFilter>? filters}): _capabilities = capabilities,_metadata = metadata,_supportedParameters = supportedParameters,_toolIds = toolIds,_filters = filters,super._();
  

@override final  String id;
@override final  String name;
@override final  String? description;
@override@JsonKey() final  bool isMultimodal;
@override@JsonKey() final  bool supportsStreaming;
@override@JsonKey() final  bool supportsRAG;
 final  Map<String, dynamic>? _capabilities;
@override Map<String, dynamic>? get capabilities {
  final value = _capabilities;
  if (value == null) return null;
  if (_capabilities is EqualUnmodifiableMapView) return _capabilities;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

 final  Map<String, dynamic>? _metadata;
@override Map<String, dynamic>? get metadata {
  final value = _metadata;
  if (value == null) return null;
  if (_metadata is EqualUnmodifiableMapView) return _metadata;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

 final  List<String>? _supportedParameters;
@override List<String>? get supportedParameters {
  final value = _supportedParameters;
  if (value == null) return null;
  if (_supportedParameters is EqualUnmodifiableListView) return _supportedParameters;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

 final  List<String>? _toolIds;
@override List<String>? get toolIds {
  final value = _toolIds;
  if (value == null) return null;
  if (_toolIds is EqualUnmodifiableListView) return _toolIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

/// Toggleable filters that can be enabled/disabled per chat.
/// These come from OpenWebUI filters with `toggle = True`.
 final  List<ToggleFilter>? _filters;
/// Toggleable filters that can be enabled/disabled per chat.
/// These come from OpenWebUI filters with `toggle = True`.
@override List<ToggleFilter>? get filters {
  final value = _filters;
  if (value == null) return null;
  if (_filters is EqualUnmodifiableListView) return _filters;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of Model
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ModelCopyWith<_Model> get copyWith => __$ModelCopyWithImpl<_Model>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Model&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.isMultimodal, isMultimodal) || other.isMultimodal == isMultimodal)&&(identical(other.supportsStreaming, supportsStreaming) || other.supportsStreaming == supportsStreaming)&&(identical(other.supportsRAG, supportsRAG) || other.supportsRAG == supportsRAG)&&const DeepCollectionEquality().equals(other.capabilities, _capabilities)&&const DeepCollectionEquality().equals(other.metadata, _metadata)&&const DeepCollectionEquality().equals(other.supportedParameters, _supportedParameters)&&const DeepCollectionEquality().equals(other.toolIds, _toolIds)&&const DeepCollectionEquality().equals(other.filters, _filters));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,name,description,isMultimodal,supportsStreaming,supportsRAG,const DeepCollectionEquality().hash(_capabilities),const DeepCollectionEquality().hash(_metadata),const DeepCollectionEquality().hash(_supportedParameters),const DeepCollectionEquality().hash(_toolIds),const DeepCollectionEquality().hash(_filters));
}

@override
String toString() {
    return 'Model(id: $id, name: $name, description: $description, isMultimodal: $isMultimodal, supportsStreaming: $supportsStreaming, supportsRAG: $supportsRAG, capabilities: $capabilities, metadata: $metadata, supportedParameters: $supportedParameters, toolIds: $toolIds, filters: $filters)';
}


}

/// @nodoc
abstract mixin class _$ModelCopyWith<$Res> implements $ModelCopyWith<$Res> {
  factory _$ModelCopyWith(_Model value, $Res Function(_Model) _then) = __$ModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String? description, bool isMultimodal, bool supportsStreaming, bool supportsRAG, Map<String, dynamic>? capabilities, Map<String, dynamic>? metadata, List<String>? supportedParameters, List<String>? toolIds, List<ToggleFilter>? filters
});




}
/// @nodoc
class __$ModelCopyWithImpl<$Res>
    implements _$ModelCopyWith<$Res> {
  __$ModelCopyWithImpl(this._self, this._then);

  final _Model _self;
  final $Res Function(_Model) _then;

/// Create a copy of Model
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = freezed,Object? isMultimodal = null,Object? supportsStreaming = null,Object? supportsRAG = null,Object? capabilities = freezed,Object? metadata = freezed,Object? supportedParameters = freezed,Object? toolIds = freezed,Object? filters = freezed,}) {
  return _then(_Model(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,isMultimodal: null == isMultimodal ? _self.isMultimodal : isMultimodal // ignore: cast_nullable_to_non_nullable
as bool,supportsStreaming: null == supportsStreaming ? _self.supportsStreaming : supportsStreaming // ignore: cast_nullable_to_non_nullable
as bool,supportsRAG: null == supportsRAG ? _self.supportsRAG : supportsRAG // ignore: cast_nullable_to_non_nullable
as bool,capabilities: freezed == capabilities ? _self._capabilities : capabilities // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,metadata: freezed == metadata ? _self._metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,supportedParameters: freezed == supportedParameters ? _self._supportedParameters : supportedParameters // ignore: cast_nullable_to_non_nullable
as List<String>?,toolIds: freezed == toolIds ? _self._toolIds : toolIds // ignore: cast_nullable_to_non_nullable
as List<String>?,filters: freezed == filters ? _self._filters : filters // ignore: cast_nullable_to_non_nullable
as List<ToggleFilter>?,
  ));
}


}

// dart format on
