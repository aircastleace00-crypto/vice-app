// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_settings.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserSettings _$UserSettingsFromJson(Map<String, dynamic> json) =>
    _UserSettings(
      showReadReceipts: json['showReadReceipts'] as bool? ?? true,
      enableNotifications: json['enableNotifications'] as bool? ?? true,
      enableSounds: json['enableSounds'] as bool? ?? false,
      theme: json['theme'] as String? ?? 'auto',
      temperature: (json['temperature'] as num?)?.toDouble() ?? 0.7,
      maxTokens: (json['maxTokens'] as num?)?.toInt() ?? 2048,
      streamResponses: json['streamResponses'] as bool? ?? false,
      webSearchEnabled: json['webSearchEnabled'] as bool? ?? false,
      saveConversations: json['saveConversations'] as bool? ?? true,
      shareUsageData: json['shareUsageData'] as bool? ?? false,
      density: json['density'] as String? ?? 'comfortable',
      language: json['language'] as String? ?? 'en',
      reduceMotion: json['reduceMotion'] as bool? ?? false,
      hapticFeedback: json['hapticFeedback'] as bool? ?? true,
      defaultModelId: json['defaultModelId'] as String?,
      customSettings:
          json['customSettings'] as Map<String, dynamic>? ?? const {},
    );

Map<String, dynamic> _$UserSettingsToJson(_UserSettings instance) =>
    <String, dynamic>{
      'showReadReceipts': instance.showReadReceipts,
      'enableNotifications': instance.enableNotifications,
      'enableSounds': instance.enableSounds,
      'theme': instance.theme,
      'temperature': instance.temperature,
      'maxTokens': instance.maxTokens,
      'streamResponses': instance.streamResponses,
      'webSearchEnabled': instance.webSearchEnabled,
      'saveConversations': instance.saveConversations,
      'shareUsageData': instance.shareUsageData,
      'density': instance.density,
      'language': instance.language,
      'reduceMotion': instance.reduceMotion,
      'hapticFeedback': instance.hapticFeedback,
      'defaultModelId': instance.defaultModelId,
      'customSettings': instance.customSettings,
    };
