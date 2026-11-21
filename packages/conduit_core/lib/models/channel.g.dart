// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'channel.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Channel _$ChannelFromJson(Map<String, dynamic> json) => _Channel(
  id: json['id'] as String,
  name: json['name'] as String,
  userId: json['user_id'] as String?,
  type: json['type'] as String?,
  description: json['description'] as String? ?? '',
  isPrivate: json['is_private'] as bool? ?? false,
  data: json['data'] as Map<String, dynamic>?,
  meta: json['meta'] as Map<String, dynamic>?,
  accessGrants:
      (json['access_grants'] as List<dynamic>?)
          ?.map((e) => e as Map<String, dynamic>)
          .toList() ??
      const [],
  createdAt: (json['created_at'] as num?)?.toInt(),
  updatedAt: (json['updated_at'] as num?)?.toInt(),
  updatedBy: json['updated_by'] as String?,
  archivedAt: (json['archived_at'] as num?)?.toInt(),
  archivedBy: json['archived_by'] as String?,
  deletedAt: (json['deleted_at'] as num?)?.toInt(),
  deletedBy: json['deleted_by'] as String?,
  isManager: json['is_manager'] as bool? ?? false,
  writeAccess: json['write_access'] as bool? ?? false,
  userCount: (json['user_count'] as num?)?.toInt(),
  lastReadAt: (json['last_read_at'] as num?)?.toInt(),
  unreadCount: (json['unread_count'] as num?)?.toInt() ?? 0,
  lastMessageAt: (json['last_message_at'] as num?)?.toInt(),
  isChannelMuted: json['is_channel_muted'] as bool? ?? false,
  userIds: (json['user_ids'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  users: (json['users'] as List<dynamic>?)
      ?.map((e) => e as Map<String, dynamic>)
      .toList(),
);

Map<String, dynamic> _$ChannelToJson(_Channel instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'user_id': instance.userId,
  'type': instance.type,
  'description': instance.description,
  'is_private': instance.isPrivate,
  'data': instance.data,
  'meta': instance.meta,
  'access_grants': instance.accessGrants,
  'created_at': instance.createdAt,
  'updated_at': instance.updatedAt,
  'updated_by': instance.updatedBy,
  'archived_at': instance.archivedAt,
  'archived_by': instance.archivedBy,
  'deleted_at': instance.deletedAt,
  'deleted_by': instance.deletedBy,
  'is_manager': instance.isManager,
  'write_access': instance.writeAccess,
  'user_count': instance.userCount,
  'last_read_at': instance.lastReadAt,
  'unread_count': instance.unreadCount,
  'last_message_at': instance.lastMessageAt,
  'is_channel_muted': instance.isChannelMuted,
  'user_ids': instance.userIds,
  'users': instance.users,
};
