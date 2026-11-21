// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat_message.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ChatMessage _$ChatMessageFromJson(Map<String, dynamic> json) => _ChatMessage(
  id: json['id'] as String,
  role: json['role'] as String,
  content: json['content'] as String,
  timestamp: DateTime.parse(json['timestamp'] as String),
  model: json['model'] as String?,
  isStreaming: json['isStreaming'] as bool? ?? false,
  attachmentIds: (json['attachmentIds'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  files: (json['files'] as List<dynamic>?)
      ?.map((e) => e as Map<String, dynamic>)
      .toList(),
  output: (json['output'] as List<dynamic>?)
      ?.map((e) => e as Map<String, dynamic>)
      .toList(),
  embeds: (json['embeds'] as List<dynamic>?)
      ?.map((e) => e as Map<String, dynamic>)
      .toList(),
  metadata: json['metadata'] as Map<String, dynamic>?,
  statusHistory:
      (json['statusHistory'] as List<dynamic>?)
          ?.map((e) => ChatStatusUpdate.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <ChatStatusUpdate>[],
  followUps:
      (json['followUps'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  codeExecutions:
      (json['codeExecutions'] as List<dynamic>?)
          ?.map((e) => ChatCodeExecution.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <ChatCodeExecution>[],
  sources: json['sources'] == null
      ? const <ChatSourceReference>[]
      : _sourceRefsFromJson(json['sources']),
  usage: json['usage'] as Map<String, dynamic>?,
  versions: json['versions'] == null
      ? const <ChatMessageVersion>[]
      : _versionsFromJson(json['versions']),
  error: _chatMessageErrorFromJson(json['error']),
);

Map<String, dynamic> _$ChatMessageToJson(_ChatMessage instance) =>
    <String, dynamic>{
      'id': instance.id,
      'role': instance.role,
      'content': instance.content,
      'timestamp': instance.timestamp.toIso8601String(),
      'model': instance.model,
      'isStreaming': instance.isStreaming,
      'attachmentIds': instance.attachmentIds,
      'files': instance.files,
      'output': instance.output,
      'embeds': instance.embeds,
      'metadata': instance.metadata,
      'statusHistory': _statusHistoryToJson(instance.statusHistory),
      'followUps': instance.followUps,
      'codeExecutions': _codeExecutionsToJson(instance.codeExecutions),
      'sources': _sourceRefsToJson(instance.sources),
      'usage': instance.usage,
      'versions': _versionsToJson(instance.versions),
      'error': _chatMessageErrorToJson(instance.error),
    };

_ChatMessageError _$ChatMessageErrorFromJson(Map<String, dynamic> json) =>
    _ChatMessageError(content: _nullableString(json['content']));

Map<String, dynamic> _$ChatMessageErrorToJson(_ChatMessageError instance) =>
    <String, dynamic>{'content': instance.content};

_ChatMessageVersion _$ChatMessageVersionFromJson(
  Map<String, dynamic> json,
) => _ChatMessageVersion(
  id: json['id'] as String,
  content: json['content'] as String,
  timestamp: DateTime.parse(json['timestamp'] as String),
  model: json['model'] as String?,
  modelName: json['modelName'] as String?,
  files: (json['files'] as List<dynamic>?)
      ?.map((e) => e as Map<String, dynamic>)
      .toList(),
  output: (json['output'] as List<dynamic>?)
      ?.map((e) => e as Map<String, dynamic>)
      .toList(),
  embeds: (json['embeds'] as List<dynamic>?)
      ?.map((e) => e as Map<String, dynamic>)
      .toList(),
  sources: json['sources'] == null
      ? const <ChatSourceReference>[]
      : _sourceRefsFromJson(json['sources']),
  followUps:
      (json['followUps'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  codeExecutions:
      (json['codeExecutions'] as List<dynamic>?)
          ?.map((e) => ChatCodeExecution.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <ChatCodeExecution>[],
  usage: json['usage'] as Map<String, dynamic>?,
  error: _chatMessageErrorFromJson(json['error']),
  modelIdx: _safeInt(json['modelIdx']),
  merged: _safeJsonMap(json['merged']),
);

Map<String, dynamic> _$ChatMessageVersionToJson(_ChatMessageVersion instance) =>
    <String, dynamic>{
      'id': instance.id,
      'content': instance.content,
      'timestamp': instance.timestamp.toIso8601String(),
      'model': instance.model,
      'modelName': instance.modelName,
      'files': instance.files,
      'output': instance.output,
      'embeds': instance.embeds,
      'sources': _sourceRefsToJson(instance.sources),
      'followUps': instance.followUps,
      'codeExecutions': _codeExecutionsToJson(instance.codeExecutions),
      'usage': instance.usage,
      'error': _chatMessageErrorToJson(instance.error),
      'modelIdx': instance.modelIdx,
      'merged': instance.merged,
    };

_ChatStatusUpdate _$ChatStatusUpdateFromJson(Map<String, dynamic> json) =>
    _ChatStatusUpdate(
      action: json['action'] as String?,
      description: json['description'] as String?,
      done: _safeBool(json['done']),
      hidden: _safeBool(json['hidden']),
      count: _safeInt(json['count']),
      query: json['query'] as String?,
      queries: json['queries'] == null
          ? const <String>[]
          : _safeStringList(json['queries']),
      urls: json['urls'] == null
          ? const <String>[]
          : _safeStringList(json['urls']),
      items: json['items'] == null
          ? const <ChatStatusItem>[]
          : _statusItemsFromJson(json['items']),
      occurredAt: _timestampFromJson(json['timestamp']),
    );

Map<String, dynamic> _$ChatStatusUpdateToJson(_ChatStatusUpdate instance) =>
    <String, dynamic>{
      'action': instance.action,
      'description': instance.description,
      'done': instance.done,
      'hidden': instance.hidden,
      'count': instance.count,
      'query': instance.query,
      'queries': _stringListToJson(instance.queries),
      'urls': _stringListToJson(instance.urls),
      'items': _statusItemsToJson(instance.items),
      'timestamp': _timestampToJson(instance.occurredAt),
    };

_ChatStatusItem _$ChatStatusItemFromJson(Map<String, dynamic> json) =>
    _ChatStatusItem(
      title: json['title'] as String?,
      link: json['link'] as String?,
      snippet: json['snippet'] as String?,
      presentation: $enumDecodeNullable(
        _$ChatStatusItemPresentationEnumMap,
        json['presentation'],
        unknownValue: JsonKey.nullForUndefinedEnumValue,
      ),
      metadata: json['metadata'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$ChatStatusItemToJson(
  _ChatStatusItem instance,
) => <String, dynamic>{
  'title': instance.title,
  'link': instance.link,
  'snippet': instance.snippet,
  'presentation': _$ChatStatusItemPresentationEnumMap[instance.presentation],
  'metadata': instance.metadata,
};

const _$ChatStatusItemPresentationEnumMap = {
  ChatStatusItemPresentation.detail: 'detail',
};

_ChatCodeExecution _$ChatCodeExecutionFromJson(Map<String, dynamic> json) =>
    _ChatCodeExecution(
      id: _requiredString(json['id']),
      name: _nullableString(json['name']),
      language: _nullableString(json['language']),
      code: _nullableString(json['code']),
      result: _safeCodeExecutionResult(json['result']),
      metadata: _safeJsonMap(json['metadata']),
    );

Map<String, dynamic> _$ChatCodeExecutionToJson(_ChatCodeExecution instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'language': instance.language,
      'code': instance.code,
      'result': _codeExecutionResultToJson(instance.result),
      'metadata': instance.metadata,
    };

_ChatCodeExecutionResult _$ChatCodeExecutionResultFromJson(
  Map<String, dynamic> json,
) => _ChatCodeExecutionResult(
  output: _nullableString(json['output']),
  error: _nullableString(json['error']),
  files: json['files'] == null
      ? const <ChatExecutionFile>[]
      : _executionFilesFromJson(json['files']),
  metadata: _safeJsonMap(json['metadata']),
);

Map<String, dynamic> _$ChatCodeExecutionResultToJson(
  _ChatCodeExecutionResult instance,
) => <String, dynamic>{
  'output': instance.output,
  'error': instance.error,
  'files': _executionFilesToJson(instance.files),
  'metadata': instance.metadata,
};

_ChatExecutionFile _$ChatExecutionFileFromJson(Map<String, dynamic> json) =>
    _ChatExecutionFile(
      name: _nullableString(json['name']),
      url: _nullableString(json['url']),
      metadata: _safeJsonMap(json['metadata']),
    );

Map<String, dynamic> _$ChatExecutionFileToJson(_ChatExecutionFile instance) =>
    <String, dynamic>{
      'name': instance.name,
      'url': instance.url,
      'metadata': instance.metadata,
    };

_ChatSourceReference _$ChatSourceReferenceFromJson(Map<String, dynamic> json) =>
    _ChatSourceReference(
      id: _nullableString(json['id']),
      title: _nullableString(json['title']),
      url: _nullableString(json['url']),
      snippet: _nullableString(json['snippet']),
      type: _nullableString(json['type']),
      metadata: _safeJsonMap(json['metadata']),
    );

Map<String, dynamic> _$ChatSourceReferenceToJson(
  _ChatSourceReference instance,
) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'url': instance.url,
  'snippet': instance.snippet,
  'type': instance.type,
  'metadata': instance.metadata,
};
