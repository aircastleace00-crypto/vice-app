// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'server_config.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ServerConfig {

 String get id; String get name; String get url; String? get apiKey; Map<String, String> get customHeaders; DateTime? get lastConnected; bool get isActive;/// Whether to trust self-signed TLS certificates for this server.
 bool get allowSelfSignedCertificates;/// PEM-encoded client certificate chain used for mTLS authentication.
 String? get mtlsCertificateChainPem;/// Display label for the selected mTLS certificate file.
 String? get mtlsCertificateLabel;/// PEM-encoded private key paired with [mtlsCertificateChainPem].
 String? get mtlsPrivateKeyPem;/// Display label for the selected mTLS private key file.
 String? get mtlsPrivateKeyLabel;/// Optional passphrase for the selected mTLS private key.
 String? get mtlsPrivateKeyPassword;
/// Create a copy of ServerConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ServerConfigCopyWith<ServerConfig> get copyWith => _$ServerConfigCopyWithImpl<ServerConfig>(this as ServerConfig, _$identity);

  /// Serializes this ServerConfig to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ServerConfig;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ServerConfig&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.url, _this.url) || other.url == _this.url)&&(identical(other.apiKey, _this.apiKey) || other.apiKey == _this.apiKey)&&const DeepCollectionEquality().equals(other.customHeaders, _this.customHeaders)&&(identical(other.lastConnected, _this.lastConnected) || other.lastConnected == _this.lastConnected)&&(identical(other.isActive, _this.isActive) || other.isActive == _this.isActive)&&(identical(other.allowSelfSignedCertificates, _this.allowSelfSignedCertificates) || other.allowSelfSignedCertificates == _this.allowSelfSignedCertificates)&&(identical(other.mtlsCertificateChainPem, _this.mtlsCertificateChainPem) || other.mtlsCertificateChainPem == _this.mtlsCertificateChainPem)&&(identical(other.mtlsCertificateLabel, _this.mtlsCertificateLabel) || other.mtlsCertificateLabel == _this.mtlsCertificateLabel)&&(identical(other.mtlsPrivateKeyPem, _this.mtlsPrivateKeyPem) || other.mtlsPrivateKeyPem == _this.mtlsPrivateKeyPem)&&(identical(other.mtlsPrivateKeyLabel, _this.mtlsPrivateKeyLabel) || other.mtlsPrivateKeyLabel == _this.mtlsPrivateKeyLabel)&&(identical(other.mtlsPrivateKeyPassword, _this.mtlsPrivateKeyPassword) || other.mtlsPrivateKeyPassword == _this.mtlsPrivateKeyPassword));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ServerConfig;
  return Object.hash(runtimeType,_this.id,_this.name,_this.url,_this.apiKey,const DeepCollectionEquality().hash(_this.customHeaders),_this.lastConnected,_this.isActive,_this.allowSelfSignedCertificates,_this.mtlsCertificateChainPem,_this.mtlsCertificateLabel,_this.mtlsPrivateKeyPem,_this.mtlsPrivateKeyLabel,_this.mtlsPrivateKeyPassword);
}

@override
String toString() {
  final _this = this as ServerConfig;
  return 'ServerConfig(id: ${_this.id}, name: ${_this.name}, url: ${_this.url}, apiKey: ${_this.apiKey}, customHeaders: ${_this.customHeaders}, lastConnected: ${_this.lastConnected}, isActive: ${_this.isActive}, allowSelfSignedCertificates: ${_this.allowSelfSignedCertificates}, mtlsCertificateChainPem: ${_this.mtlsCertificateChainPem}, mtlsCertificateLabel: ${_this.mtlsCertificateLabel}, mtlsPrivateKeyPem: ${_this.mtlsPrivateKeyPem}, mtlsPrivateKeyLabel: ${_this.mtlsPrivateKeyLabel}, mtlsPrivateKeyPassword: ${_this.mtlsPrivateKeyPassword})';
}


}

/// @nodoc
abstract mixin class $ServerConfigCopyWith<$Res>  {
  factory $ServerConfigCopyWith(ServerConfig value, $Res Function(ServerConfig) _then) = _$ServerConfigCopyWithImpl;
@useResult
$Res call({
 String id, String name, String url, String? apiKey, Map<String, String> customHeaders, DateTime? lastConnected, bool isActive, bool allowSelfSignedCertificates, String? mtlsCertificateChainPem, String? mtlsCertificateLabel, String? mtlsPrivateKeyPem, String? mtlsPrivateKeyLabel, String? mtlsPrivateKeyPassword
});




}
/// @nodoc
class _$ServerConfigCopyWithImpl<$Res>
    implements $ServerConfigCopyWith<$Res> {
  _$ServerConfigCopyWithImpl(this._self, this._then);

  final ServerConfig _self;
  final $Res Function(ServerConfig) _then;

/// Create a copy of ServerConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? url = null,Object? apiKey = freezed,Object? customHeaders = null,Object? lastConnected = freezed,Object? isActive = null,Object? allowSelfSignedCertificates = null,Object? mtlsCertificateChainPem = freezed,Object? mtlsCertificateLabel = freezed,Object? mtlsPrivateKeyPem = freezed,Object? mtlsPrivateKeyLabel = freezed,Object? mtlsPrivateKeyPassword = freezed,}) {
  return _then(ServerConfig(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,apiKey: freezed == apiKey ? _self.apiKey : apiKey // ignore: cast_nullable_to_non_nullable
as String?,customHeaders: null == customHeaders ? _self.customHeaders : customHeaders // ignore: cast_nullable_to_non_nullable
as Map<String, String>,lastConnected: freezed == lastConnected ? _self.lastConnected : lastConnected // ignore: cast_nullable_to_non_nullable
as DateTime?,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,allowSelfSignedCertificates: null == allowSelfSignedCertificates ? _self.allowSelfSignedCertificates : allowSelfSignedCertificates // ignore: cast_nullable_to_non_nullable
as bool,mtlsCertificateChainPem: freezed == mtlsCertificateChainPem ? _self.mtlsCertificateChainPem : mtlsCertificateChainPem // ignore: cast_nullable_to_non_nullable
as String?,mtlsCertificateLabel: freezed == mtlsCertificateLabel ? _self.mtlsCertificateLabel : mtlsCertificateLabel // ignore: cast_nullable_to_non_nullable
as String?,mtlsPrivateKeyPem: freezed == mtlsPrivateKeyPem ? _self.mtlsPrivateKeyPem : mtlsPrivateKeyPem // ignore: cast_nullable_to_non_nullable
as String?,mtlsPrivateKeyLabel: freezed == mtlsPrivateKeyLabel ? _self.mtlsPrivateKeyLabel : mtlsPrivateKeyLabel // ignore: cast_nullable_to_non_nullable
as String?,mtlsPrivateKeyPassword: freezed == mtlsPrivateKeyPassword ? _self.mtlsPrivateKeyPassword : mtlsPrivateKeyPassword // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [ServerConfig].
extension ServerConfigPatterns on ServerConfig {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ServerConfig value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ServerConfig() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ServerConfig value)  $default,){
final _that = this;
switch (_that) {
case _ServerConfig():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ServerConfig value)?  $default,){
final _that = this;
switch (_that) {
case _ServerConfig() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String url,  String? apiKey,  Map<String, String> customHeaders,  DateTime? lastConnected,  bool isActive,  bool allowSelfSignedCertificates,  String? mtlsCertificateChainPem,  String? mtlsCertificateLabel,  String? mtlsPrivateKeyPem,  String? mtlsPrivateKeyLabel,  String? mtlsPrivateKeyPassword)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ServerConfig() when $default != null:
return $default(_that.id,_that.name,_that.url,_that.apiKey,_that.customHeaders,_that.lastConnected,_that.isActive,_that.allowSelfSignedCertificates,_that.mtlsCertificateChainPem,_that.mtlsCertificateLabel,_that.mtlsPrivateKeyPem,_that.mtlsPrivateKeyLabel,_that.mtlsPrivateKeyPassword);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String url,  String? apiKey,  Map<String, String> customHeaders,  DateTime? lastConnected,  bool isActive,  bool allowSelfSignedCertificates,  String? mtlsCertificateChainPem,  String? mtlsCertificateLabel,  String? mtlsPrivateKeyPem,  String? mtlsPrivateKeyLabel,  String? mtlsPrivateKeyPassword)  $default,) {final _that = this;
switch (_that) {
case _ServerConfig():
return $default(_that.id,_that.name,_that.url,_that.apiKey,_that.customHeaders,_that.lastConnected,_that.isActive,_that.allowSelfSignedCertificates,_that.mtlsCertificateChainPem,_that.mtlsCertificateLabel,_that.mtlsPrivateKeyPem,_that.mtlsPrivateKeyLabel,_that.mtlsPrivateKeyPassword);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String url,  String? apiKey,  Map<String, String> customHeaders,  DateTime? lastConnected,  bool isActive,  bool allowSelfSignedCertificates,  String? mtlsCertificateChainPem,  String? mtlsCertificateLabel,  String? mtlsPrivateKeyPem,  String? mtlsPrivateKeyLabel,  String? mtlsPrivateKeyPassword)?  $default,) {final _that = this;
switch (_that) {
case _ServerConfig() when $default != null:
return $default(_that.id,_that.name,_that.url,_that.apiKey,_that.customHeaders,_that.lastConnected,_that.isActive,_that.allowSelfSignedCertificates,_that.mtlsCertificateChainPem,_that.mtlsCertificateLabel,_that.mtlsPrivateKeyPem,_that.mtlsPrivateKeyLabel,_that.mtlsPrivateKeyPassword);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ServerConfig implements ServerConfig {
  const _ServerConfig({required this.id, required this.name, required this.url, this.apiKey,  Map<String, String> customHeaders = const {}, this.lastConnected, this.isActive = false, this.allowSelfSignedCertificates = false, this.mtlsCertificateChainPem, this.mtlsCertificateLabel, this.mtlsPrivateKeyPem, this.mtlsPrivateKeyLabel, this.mtlsPrivateKeyPassword}): _customHeaders = customHeaders;
  factory _ServerConfig.fromJson(Map<String, dynamic> json) => _$ServerConfigFromJson(json);

@override final  String id;
@override final  String name;
@override final  String url;
@override final  String? apiKey;
 final  Map<String, String> _customHeaders;
@override@JsonKey() Map<String, String> get customHeaders {
  if (_customHeaders is EqualUnmodifiableMapView) return _customHeaders;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_customHeaders);
}

@override final  DateTime? lastConnected;
@override@JsonKey() final  bool isActive;
/// Whether to trust self-signed TLS certificates for this server.
@override@JsonKey() final  bool allowSelfSignedCertificates;
/// PEM-encoded client certificate chain used for mTLS authentication.
@override final  String? mtlsCertificateChainPem;
/// Display label for the selected mTLS certificate file.
@override final  String? mtlsCertificateLabel;
/// PEM-encoded private key paired with [mtlsCertificateChainPem].
@override final  String? mtlsPrivateKeyPem;
/// Display label for the selected mTLS private key file.
@override final  String? mtlsPrivateKeyLabel;
/// Optional passphrase for the selected mTLS private key.
@override final  String? mtlsPrivateKeyPassword;

/// Create a copy of ServerConfig
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ServerConfigCopyWith<_ServerConfig> get copyWith => __$ServerConfigCopyWithImpl<_ServerConfig>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ServerConfigToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ServerConfig&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.url, url) || other.url == url)&&(identical(other.apiKey, apiKey) || other.apiKey == apiKey)&&const DeepCollectionEquality().equals(other.customHeaders, _customHeaders)&&(identical(other.lastConnected, lastConnected) || other.lastConnected == lastConnected)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.allowSelfSignedCertificates, allowSelfSignedCertificates) || other.allowSelfSignedCertificates == allowSelfSignedCertificates)&&(identical(other.mtlsCertificateChainPem, mtlsCertificateChainPem) || other.mtlsCertificateChainPem == mtlsCertificateChainPem)&&(identical(other.mtlsCertificateLabel, mtlsCertificateLabel) || other.mtlsCertificateLabel == mtlsCertificateLabel)&&(identical(other.mtlsPrivateKeyPem, mtlsPrivateKeyPem) || other.mtlsPrivateKeyPem == mtlsPrivateKeyPem)&&(identical(other.mtlsPrivateKeyLabel, mtlsPrivateKeyLabel) || other.mtlsPrivateKeyLabel == mtlsPrivateKeyLabel)&&(identical(other.mtlsPrivateKeyPassword, mtlsPrivateKeyPassword) || other.mtlsPrivateKeyPassword == mtlsPrivateKeyPassword));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,url,apiKey,const DeepCollectionEquality().hash(_customHeaders),lastConnected,isActive,allowSelfSignedCertificates,mtlsCertificateChainPem,mtlsCertificateLabel,mtlsPrivateKeyPem,mtlsPrivateKeyLabel,mtlsPrivateKeyPassword);
}

@override
String toString() {
    return 'ServerConfig(id: $id, name: $name, url: $url, apiKey: $apiKey, customHeaders: $customHeaders, lastConnected: $lastConnected, isActive: $isActive, allowSelfSignedCertificates: $allowSelfSignedCertificates, mtlsCertificateChainPem: $mtlsCertificateChainPem, mtlsCertificateLabel: $mtlsCertificateLabel, mtlsPrivateKeyPem: $mtlsPrivateKeyPem, mtlsPrivateKeyLabel: $mtlsPrivateKeyLabel, mtlsPrivateKeyPassword: $mtlsPrivateKeyPassword)';
}


}

/// @nodoc
abstract mixin class _$ServerConfigCopyWith<$Res> implements $ServerConfigCopyWith<$Res> {
  factory _$ServerConfigCopyWith(_ServerConfig value, $Res Function(_ServerConfig) _then) = __$ServerConfigCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String url, String? apiKey, Map<String, String> customHeaders, DateTime? lastConnected, bool isActive, bool allowSelfSignedCertificates, String? mtlsCertificateChainPem, String? mtlsCertificateLabel, String? mtlsPrivateKeyPem, String? mtlsPrivateKeyLabel, String? mtlsPrivateKeyPassword
});




}
/// @nodoc
class __$ServerConfigCopyWithImpl<$Res>
    implements _$ServerConfigCopyWith<$Res> {
  __$ServerConfigCopyWithImpl(this._self, this._then);

  final _ServerConfig _self;
  final $Res Function(_ServerConfig) _then;

/// Create a copy of ServerConfig
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? url = null,Object? apiKey = freezed,Object? customHeaders = null,Object? lastConnected = freezed,Object? isActive = null,Object? allowSelfSignedCertificates = null,Object? mtlsCertificateChainPem = freezed,Object? mtlsCertificateLabel = freezed,Object? mtlsPrivateKeyPem = freezed,Object? mtlsPrivateKeyLabel = freezed,Object? mtlsPrivateKeyPassword = freezed,}) {
  return _then(_ServerConfig(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,url: null == url ? _self.url : url // ignore: cast_nullable_to_non_nullable
as String,apiKey: freezed == apiKey ? _self.apiKey : apiKey // ignore: cast_nullable_to_non_nullable
as String?,customHeaders: null == customHeaders ? _self._customHeaders : customHeaders // ignore: cast_nullable_to_non_nullable
as Map<String, String>,lastConnected: freezed == lastConnected ? _self.lastConnected : lastConnected // ignore: cast_nullable_to_non_nullable
as DateTime?,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,allowSelfSignedCertificates: null == allowSelfSignedCertificates ? _self.allowSelfSignedCertificates : allowSelfSignedCertificates // ignore: cast_nullable_to_non_nullable
as bool,mtlsCertificateChainPem: freezed == mtlsCertificateChainPem ? _self.mtlsCertificateChainPem : mtlsCertificateChainPem // ignore: cast_nullable_to_non_nullable
as String?,mtlsCertificateLabel: freezed == mtlsCertificateLabel ? _self.mtlsCertificateLabel : mtlsCertificateLabel // ignore: cast_nullable_to_non_nullable
as String?,mtlsPrivateKeyPem: freezed == mtlsPrivateKeyPem ? _self.mtlsPrivateKeyPem : mtlsPrivateKeyPem // ignore: cast_nullable_to_non_nullable
as String?,mtlsPrivateKeyLabel: freezed == mtlsPrivateKeyLabel ? _self.mtlsPrivateKeyLabel : mtlsPrivateKeyLabel // ignore: cast_nullable_to_non_nullable
as String?,mtlsPrivateKeyPassword: freezed == mtlsPrivateKeyPassword ? _self.mtlsPrivateKeyPassword : mtlsPrivateKeyPassword // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
