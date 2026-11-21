// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_notification.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AppNotification _$AppNotificationFromJson(Map<String, dynamic> json) =>
    _AppNotification(
      kind: $enumDecode(_$NotificationKindEnumMap, json['kind']),
      title: json['title'] as String,
      body: json['body'] as String,
      sourceId: json['sourceId'] as String,
      dedupKey: json['dedupKey'] as String,
      read: json['read'] as bool? ?? false,
    );

Map<String, dynamic> _$AppNotificationToJson(_AppNotification instance) =>
    <String, dynamic>{
      'kind': _$NotificationKindEnumMap[instance.kind]!,
      'title': instance.title,
      'body': instance.body,
      'sourceId': instance.sourceId,
      'dedupKey': instance.dedupKey,
      'read': instance.read,
    };

const _$NotificationKindEnumMap = {
  NotificationKind.chatCompletion: 'chat_completion',
  NotificationKind.channelMessage: 'channel_message',
};
