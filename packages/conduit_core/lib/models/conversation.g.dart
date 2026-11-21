// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'conversation.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Conversation _$ConversationFromJson(Map<String, dynamic> json) =>
    _Conversation(
      id: json['id'] as String,
      title: json['title'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: DateTime.parse(json['updatedAt'] as String),
      lastReadAt: json['lastReadAt'] == null
          ? null
          : DateTime.parse(json['lastReadAt'] as String),
      model: json['model'] as String?,
      systemPrompt: json['systemPrompt'] as String?,
      messages:
          (json['messages'] as List<dynamic>?)
              ?.map((e) => ChatMessage.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      metadata: json['metadata'] == null
          ? const {}
          : const _MetadataConverter().fromJson(json['metadata']),
      pinned: json['pinned'] as bool? ?? false,
      archived: json['archived'] as bool? ?? false,
      shareId: json['shareId'] as String?,
      folderId: json['folderId'] as String?,
      tags:
          (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
          const [],
      userId: json['userId'] as String?,
      chatParams: json['chatParams'] == null
          ? const {}
          : const _MetadataConverter().fromJson(json['chatParams']),
    );

Map<String, dynamic> _$ConversationToJson(_Conversation instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt.toIso8601String(),
      'lastReadAt': instance.lastReadAt?.toIso8601String(),
      'model': instance.model,
      'systemPrompt': instance.systemPrompt,
      'messages': _messagesToJson(instance.messages),
      'metadata': const _MetadataConverter().toJson(instance.metadata),
      'pinned': instance.pinned,
      'archived': instance.archived,
      'shareId': instance.shareId,
      'folderId': instance.folderId,
      'tags': instance.tags,
      'userId': instance.userId,
      'chatParams': const _MetadataConverter().toJson(instance.chatParams),
    };
