// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'channel_message.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ChannelMessage _$ChannelMessageFromJson(Map<String, dynamic> json) =>
    _ChannelMessage(
      id: json['id'] as String,
      channelId: json['channel_id'] as String?,
      userId: json['user_id'] as String?,
      appId: json['app_id'] as String?,
      content: json['content'] as String? ?? '',
      user: json['user'] == null
          ? null
          : ChannelMessageUser.fromJson(json['user'] as Map<String, dynamic>),
      replyToId: json['reply_to_id'] as String?,
      parentId: json['parent_id'] as String?,
      isPinned: json['is_pinned'] as bool? ?? false,
      pinnedBy: json['pinned_by'] as String?,
      pinnedAt: (json['pinned_at'] as num?)?.toInt(),
      data: _dataFromJson(json['data']),
      meta: json['meta'] as Map<String, dynamic>?,
      replyToMessage: json['reply_to_message'] == null
          ? null
          : ChannelMessage.fromJson(
              json['reply_to_message'] as Map<String, dynamic>,
            ),
      reactions:
          (json['reactions'] as List<dynamic>?)
              ?.map((e) => MessageReaction.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      replyCount: (json['reply_count'] as num?)?.toInt() ?? 0,
      latestReplyAt: (json['latest_reply_at'] as num?)?.toInt(),
      createdAt: (json['created_at'] as num?)?.toInt(),
      updatedAt: (json['updated_at'] as num?)?.toInt(),
    );

Map<String, dynamic> _$ChannelMessageToJson(_ChannelMessage instance) =>
    <String, dynamic>{
      'id': instance.id,
      'channel_id': instance.channelId,
      'user_id': instance.userId,
      'app_id': instance.appId,
      'content': instance.content,
      'user': instance.user,
      'reply_to_id': instance.replyToId,
      'parent_id': instance.parentId,
      'is_pinned': instance.isPinned,
      'pinned_by': instance.pinnedBy,
      'pinned_at': instance.pinnedAt,
      'data': instance.data,
      'meta': instance.meta,
      'reply_to_message': instance.replyToMessage,
      'reactions': instance.reactions,
      'reply_count': instance.replyCount,
      'latest_reply_at': instance.latestReplyAt,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };

_ChannelMessageUser _$ChannelMessageUserFromJson(Map<String, dynamic> json) =>
    _ChannelMessageUser(
      id: json['id'] as String,
      name: json['name'] as String?,
      email: json['email'] as String?,
      profileImageUrl: json['profile_image_url'] as String?,
    );

Map<String, dynamic> _$ChannelMessageUserToJson(_ChannelMessageUser instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'email': instance.email,
      'profile_image_url': instance.profileImageUrl,
    };

_MessageReaction _$MessageReactionFromJson(Map<String, dynamic> json) =>
    _MessageReaction(
      name: json['name'] as String,
      users:
          (json['users'] as List<dynamic>?)
              ?.map((e) => e as Map<String, dynamic>)
              .toList() ??
          const [],
      count: (json['count'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$MessageReactionToJson(_MessageReaction instance) =>
    <String, dynamic>{
      'name': instance.name,
      'users': instance.users,
      'count': instance.count,
    };
