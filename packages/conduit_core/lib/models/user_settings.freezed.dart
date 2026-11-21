// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_settings.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UserSettings {

 bool get showReadReceipts; bool get enableNotifications; bool get enableSounds; String get theme; double get temperature; int get maxTokens; bool get streamResponses; bool get webSearchEnabled; bool get saveConversations; bool get shareUsageData; String get density; String get language; bool get reduceMotion; bool get hapticFeedback; String? get defaultModelId; Map<String, dynamic> get customSettings;
/// Create a copy of UserSettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserSettingsCopyWith<UserSettings> get copyWith => _$UserSettingsCopyWithImpl<UserSettings>(this as UserSettings, _$identity);

  /// Serializes this UserSettings to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as UserSettings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserSettings&&(identical(other.showReadReceipts, _this.showReadReceipts) || other.showReadReceipts == _this.showReadReceipts)&&(identical(other.enableNotifications, _this.enableNotifications) || other.enableNotifications == _this.enableNotifications)&&(identical(other.enableSounds, _this.enableSounds) || other.enableSounds == _this.enableSounds)&&(identical(other.theme, _this.theme) || other.theme == _this.theme)&&(identical(other.temperature, _this.temperature) || other.temperature == _this.temperature)&&(identical(other.maxTokens, _this.maxTokens) || other.maxTokens == _this.maxTokens)&&(identical(other.streamResponses, _this.streamResponses) || other.streamResponses == _this.streamResponses)&&(identical(other.webSearchEnabled, _this.webSearchEnabled) || other.webSearchEnabled == _this.webSearchEnabled)&&(identical(other.saveConversations, _this.saveConversations) || other.saveConversations == _this.saveConversations)&&(identical(other.shareUsageData, _this.shareUsageData) || other.shareUsageData == _this.shareUsageData)&&(identical(other.density, _this.density) || other.density == _this.density)&&(identical(other.language, _this.language) || other.language == _this.language)&&(identical(other.reduceMotion, _this.reduceMotion) || other.reduceMotion == _this.reduceMotion)&&(identical(other.hapticFeedback, _this.hapticFeedback) || other.hapticFeedback == _this.hapticFeedback)&&(identical(other.defaultModelId, _this.defaultModelId) || other.defaultModelId == _this.defaultModelId)&&const DeepCollectionEquality().equals(other.customSettings, _this.customSettings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UserSettings;
  return Object.hash(runtimeType,_this.showReadReceipts,_this.enableNotifications,_this.enableSounds,_this.theme,_this.temperature,_this.maxTokens,_this.streamResponses,_this.webSearchEnabled,_this.saveConversations,_this.shareUsageData,_this.density,_this.language,_this.reduceMotion,_this.hapticFeedback,_this.defaultModelId,const DeepCollectionEquality().hash(_this.customSettings));
}

@override
String toString() {
  final _this = this as UserSettings;
  return 'UserSettings(showReadReceipts: ${_this.showReadReceipts}, enableNotifications: ${_this.enableNotifications}, enableSounds: ${_this.enableSounds}, theme: ${_this.theme}, temperature: ${_this.temperature}, maxTokens: ${_this.maxTokens}, streamResponses: ${_this.streamResponses}, webSearchEnabled: ${_this.webSearchEnabled}, saveConversations: ${_this.saveConversations}, shareUsageData: ${_this.shareUsageData}, density: ${_this.density}, language: ${_this.language}, reduceMotion: ${_this.reduceMotion}, hapticFeedback: ${_this.hapticFeedback}, defaultModelId: ${_this.defaultModelId}, customSettings: ${_this.customSettings})';
}


}

/// @nodoc
abstract mixin class $UserSettingsCopyWith<$Res>  {
  factory $UserSettingsCopyWith(UserSettings value, $Res Function(UserSettings) _then) = _$UserSettingsCopyWithImpl;
@useResult
$Res call({
 bool showReadReceipts, bool enableNotifications, bool enableSounds, String theme, double temperature, int maxTokens, bool streamResponses, bool webSearchEnabled, bool saveConversations, bool shareUsageData, String density, String language, bool reduceMotion, bool hapticFeedback, String? defaultModelId, Map<String, dynamic> customSettings
});




}
/// @nodoc
class _$UserSettingsCopyWithImpl<$Res>
    implements $UserSettingsCopyWith<$Res> {
  _$UserSettingsCopyWithImpl(this._self, this._then);

  final UserSettings _self;
  final $Res Function(UserSettings) _then;

/// Create a copy of UserSettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? showReadReceipts = null,Object? enableNotifications = null,Object? enableSounds = null,Object? theme = null,Object? temperature = null,Object? maxTokens = null,Object? streamResponses = null,Object? webSearchEnabled = null,Object? saveConversations = null,Object? shareUsageData = null,Object? density = null,Object? language = null,Object? reduceMotion = null,Object? hapticFeedback = null,Object? defaultModelId = freezed,Object? customSettings = null,}) {
  return _then(UserSettings(
showReadReceipts: null == showReadReceipts ? _self.showReadReceipts : showReadReceipts // ignore: cast_nullable_to_non_nullable
as bool,enableNotifications: null == enableNotifications ? _self.enableNotifications : enableNotifications // ignore: cast_nullable_to_non_nullable
as bool,enableSounds: null == enableSounds ? _self.enableSounds : enableSounds // ignore: cast_nullable_to_non_nullable
as bool,theme: null == theme ? _self.theme : theme // ignore: cast_nullable_to_non_nullable
as String,temperature: null == temperature ? _self.temperature : temperature // ignore: cast_nullable_to_non_nullable
as double,maxTokens: null == maxTokens ? _self.maxTokens : maxTokens // ignore: cast_nullable_to_non_nullable
as int,streamResponses: null == streamResponses ? _self.streamResponses : streamResponses // ignore: cast_nullable_to_non_nullable
as bool,webSearchEnabled: null == webSearchEnabled ? _self.webSearchEnabled : webSearchEnabled // ignore: cast_nullable_to_non_nullable
as bool,saveConversations: null == saveConversations ? _self.saveConversations : saveConversations // ignore: cast_nullable_to_non_nullable
as bool,shareUsageData: null == shareUsageData ? _self.shareUsageData : shareUsageData // ignore: cast_nullable_to_non_nullable
as bool,density: null == density ? _self.density : density // ignore: cast_nullable_to_non_nullable
as String,language: null == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as String,reduceMotion: null == reduceMotion ? _self.reduceMotion : reduceMotion // ignore: cast_nullable_to_non_nullable
as bool,hapticFeedback: null == hapticFeedback ? _self.hapticFeedback : hapticFeedback // ignore: cast_nullable_to_non_nullable
as bool,defaultModelId: freezed == defaultModelId ? _self.defaultModelId : defaultModelId // ignore: cast_nullable_to_non_nullable
as String?,customSettings: null == customSettings ? _self.customSettings : customSettings // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}

}


/// Adds pattern-matching-related methods to [UserSettings].
extension UserSettingsPatterns on UserSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserSettings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserSettings value)  $default,){
final _that = this;
switch (_that) {
case _UserSettings():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserSettings value)?  $default,){
final _that = this;
switch (_that) {
case _UserSettings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool showReadReceipts,  bool enableNotifications,  bool enableSounds,  String theme,  double temperature,  int maxTokens,  bool streamResponses,  bool webSearchEnabled,  bool saveConversations,  bool shareUsageData,  String density,  String language,  bool reduceMotion,  bool hapticFeedback,  String? defaultModelId,  Map<String, dynamic> customSettings)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserSettings() when $default != null:
return $default(_that.showReadReceipts,_that.enableNotifications,_that.enableSounds,_that.theme,_that.temperature,_that.maxTokens,_that.streamResponses,_that.webSearchEnabled,_that.saveConversations,_that.shareUsageData,_that.density,_that.language,_that.reduceMotion,_that.hapticFeedback,_that.defaultModelId,_that.customSettings);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool showReadReceipts,  bool enableNotifications,  bool enableSounds,  String theme,  double temperature,  int maxTokens,  bool streamResponses,  bool webSearchEnabled,  bool saveConversations,  bool shareUsageData,  String density,  String language,  bool reduceMotion,  bool hapticFeedback,  String? defaultModelId,  Map<String, dynamic> customSettings)  $default,) {final _that = this;
switch (_that) {
case _UserSettings():
return $default(_that.showReadReceipts,_that.enableNotifications,_that.enableSounds,_that.theme,_that.temperature,_that.maxTokens,_that.streamResponses,_that.webSearchEnabled,_that.saveConversations,_that.shareUsageData,_that.density,_that.language,_that.reduceMotion,_that.hapticFeedback,_that.defaultModelId,_that.customSettings);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool showReadReceipts,  bool enableNotifications,  bool enableSounds,  String theme,  double temperature,  int maxTokens,  bool streamResponses,  bool webSearchEnabled,  bool saveConversations,  bool shareUsageData,  String density,  String language,  bool reduceMotion,  bool hapticFeedback,  String? defaultModelId,  Map<String, dynamic> customSettings)?  $default,) {final _that = this;
switch (_that) {
case _UserSettings() when $default != null:
return $default(_that.showReadReceipts,_that.enableNotifications,_that.enableSounds,_that.theme,_that.temperature,_that.maxTokens,_that.streamResponses,_that.webSearchEnabled,_that.saveConversations,_that.shareUsageData,_that.density,_that.language,_that.reduceMotion,_that.hapticFeedback,_that.defaultModelId,_that.customSettings);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserSettings implements UserSettings {
  const _UserSettings({this.showReadReceipts = true, this.enableNotifications = true, this.enableSounds = false, this.theme = 'auto', this.temperature = 0.7, this.maxTokens = 2048, this.streamResponses = false, this.webSearchEnabled = false, this.saveConversations = true, this.shareUsageData = false, this.density = 'comfortable', this.language = 'en', this.reduceMotion = false, this.hapticFeedback = true, this.defaultModelId,  Map<String, dynamic> customSettings = const {}}): _customSettings = customSettings;
  factory _UserSettings.fromJson(Map<String, dynamic> json) => _$UserSettingsFromJson(json);

@override@JsonKey() final  bool showReadReceipts;
@override@JsonKey() final  bool enableNotifications;
@override@JsonKey() final  bool enableSounds;
@override@JsonKey() final  String theme;
@override@JsonKey() final  double temperature;
@override@JsonKey() final  int maxTokens;
@override@JsonKey() final  bool streamResponses;
@override@JsonKey() final  bool webSearchEnabled;
@override@JsonKey() final  bool saveConversations;
@override@JsonKey() final  bool shareUsageData;
@override@JsonKey() final  String density;
@override@JsonKey() final  String language;
@override@JsonKey() final  bool reduceMotion;
@override@JsonKey() final  bool hapticFeedback;
@override final  String? defaultModelId;
 final  Map<String, dynamic> _customSettings;
@override@JsonKey() Map<String, dynamic> get customSettings {
  if (_customSettings is EqualUnmodifiableMapView) return _customSettings;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_customSettings);
}


/// Create a copy of UserSettings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserSettingsCopyWith<_UserSettings> get copyWith => __$UserSettingsCopyWithImpl<_UserSettings>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserSettingsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserSettings&&(identical(other.showReadReceipts, showReadReceipts) || other.showReadReceipts == showReadReceipts)&&(identical(other.enableNotifications, enableNotifications) || other.enableNotifications == enableNotifications)&&(identical(other.enableSounds, enableSounds) || other.enableSounds == enableSounds)&&(identical(other.theme, theme) || other.theme == theme)&&(identical(other.temperature, temperature) || other.temperature == temperature)&&(identical(other.maxTokens, maxTokens) || other.maxTokens == maxTokens)&&(identical(other.streamResponses, streamResponses) || other.streamResponses == streamResponses)&&(identical(other.webSearchEnabled, webSearchEnabled) || other.webSearchEnabled == webSearchEnabled)&&(identical(other.saveConversations, saveConversations) || other.saveConversations == saveConversations)&&(identical(other.shareUsageData, shareUsageData) || other.shareUsageData == shareUsageData)&&(identical(other.density, density) || other.density == density)&&(identical(other.language, language) || other.language == language)&&(identical(other.reduceMotion, reduceMotion) || other.reduceMotion == reduceMotion)&&(identical(other.hapticFeedback, hapticFeedback) || other.hapticFeedback == hapticFeedback)&&(identical(other.defaultModelId, defaultModelId) || other.defaultModelId == defaultModelId)&&const DeepCollectionEquality().equals(other.customSettings, _customSettings));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,showReadReceipts,enableNotifications,enableSounds,theme,temperature,maxTokens,streamResponses,webSearchEnabled,saveConversations,shareUsageData,density,language,reduceMotion,hapticFeedback,defaultModelId,const DeepCollectionEquality().hash(_customSettings));
}

@override
String toString() {
    return 'UserSettings(showReadReceipts: $showReadReceipts, enableNotifications: $enableNotifications, enableSounds: $enableSounds, theme: $theme, temperature: $temperature, maxTokens: $maxTokens, streamResponses: $streamResponses, webSearchEnabled: $webSearchEnabled, saveConversations: $saveConversations, shareUsageData: $shareUsageData, density: $density, language: $language, reduceMotion: $reduceMotion, hapticFeedback: $hapticFeedback, defaultModelId: $defaultModelId, customSettings: $customSettings)';
}


}

/// @nodoc
abstract mixin class _$UserSettingsCopyWith<$Res> implements $UserSettingsCopyWith<$Res> {
  factory _$UserSettingsCopyWith(_UserSettings value, $Res Function(_UserSettings) _then) = __$UserSettingsCopyWithImpl;
@override @useResult
$Res call({
 bool showReadReceipts, bool enableNotifications, bool enableSounds, String theme, double temperature, int maxTokens, bool streamResponses, bool webSearchEnabled, bool saveConversations, bool shareUsageData, String density, String language, bool reduceMotion, bool hapticFeedback, String? defaultModelId, Map<String, dynamic> customSettings
});




}
/// @nodoc
class __$UserSettingsCopyWithImpl<$Res>
    implements _$UserSettingsCopyWith<$Res> {
  __$UserSettingsCopyWithImpl(this._self, this._then);

  final _UserSettings _self;
  final $Res Function(_UserSettings) _then;

/// Create a copy of UserSettings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? showReadReceipts = null,Object? enableNotifications = null,Object? enableSounds = null,Object? theme = null,Object? temperature = null,Object? maxTokens = null,Object? streamResponses = null,Object? webSearchEnabled = null,Object? saveConversations = null,Object? shareUsageData = null,Object? density = null,Object? language = null,Object? reduceMotion = null,Object? hapticFeedback = null,Object? defaultModelId = freezed,Object? customSettings = null,}) {
  return _then(_UserSettings(
showReadReceipts: null == showReadReceipts ? _self.showReadReceipts : showReadReceipts // ignore: cast_nullable_to_non_nullable
as bool,enableNotifications: null == enableNotifications ? _self.enableNotifications : enableNotifications // ignore: cast_nullable_to_non_nullable
as bool,enableSounds: null == enableSounds ? _self.enableSounds : enableSounds // ignore: cast_nullable_to_non_nullable
as bool,theme: null == theme ? _self.theme : theme // ignore: cast_nullable_to_non_nullable
as String,temperature: null == temperature ? _self.temperature : temperature // ignore: cast_nullable_to_non_nullable
as double,maxTokens: null == maxTokens ? _self.maxTokens : maxTokens // ignore: cast_nullable_to_non_nullable
as int,streamResponses: null == streamResponses ? _self.streamResponses : streamResponses // ignore: cast_nullable_to_non_nullable
as bool,webSearchEnabled: null == webSearchEnabled ? _self.webSearchEnabled : webSearchEnabled // ignore: cast_nullable_to_non_nullable
as bool,saveConversations: null == saveConversations ? _self.saveConversations : saveConversations // ignore: cast_nullable_to_non_nullable
as bool,shareUsageData: null == shareUsageData ? _self.shareUsageData : shareUsageData // ignore: cast_nullable_to_non_nullable
as bool,density: null == density ? _self.density : density // ignore: cast_nullable_to_non_nullable
as String,language: null == language ? _self.language : language // ignore: cast_nullable_to_non_nullable
as String,reduceMotion: null == reduceMotion ? _self.reduceMotion : reduceMotion // ignore: cast_nullable_to_non_nullable
as bool,hapticFeedback: null == hapticFeedback ? _self.hapticFeedback : hapticFeedback // ignore: cast_nullable_to_non_nullable
as bool,defaultModelId: freezed == defaultModelId ? _self.defaultModelId : defaultModelId // ignore: cast_nullable_to_non_nullable
as String?,customSettings: null == customSettings ? _self._customSettings : customSettings // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>,
  ));
}


}

// dart format on
