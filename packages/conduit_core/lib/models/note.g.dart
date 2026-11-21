// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'note.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_NoteContent _$NoteContentFromJson(Map<String, dynamic> json) => _NoteContent(
  json: json['json'],
  html: json['html'] as String? ?? '',
  md: json['md'] as String? ?? '',
);

Map<String, dynamic> _$NoteContentToJson(_NoteContent instance) =>
    <String, dynamic>{
      'json': instance.json,
      'html': instance.html,
      'md': instance.md,
    };

_NoteData _$NoteDataFromJson(Map<String, dynamic> json) => _NoteData(
  content: json['content'] == null
      ? const NoteContent()
      : NoteContent.fromJson(json['content'] as Map<String, dynamic>),
  versions:
      (json['versions'] as List<dynamic>?)
          ?.map((e) => NoteContent.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  files: const _FileListConverter().fromJson(json['files']),
);

Map<String, dynamic> _$NoteDataToJson(_NoteData instance) => <String, dynamic>{
  'content': instance.content,
  'versions': instance.versions,
  'files': const _FileListConverter().toJson(instance.files),
};

_NoteUser _$NoteUserFromJson(Map<String, dynamic> json) => _NoteUser(
  id: json['id'] as String,
  name: json['name'] as String?,
  email: json['email'] as String?,
  profileImageUrl: json['profile_image_url'] as String?,
);

Map<String, dynamic> _$NoteUserToJson(_NoteUser instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'email': instance.email,
  'profile_image_url': instance.profileImageUrl,
};

_Note _$NoteFromJson(Map<String, dynamic> json) => _Note(
  id: json['id'] as String,
  userId: _readUserId(json, 'user_id') as String?,
  title: json['title'] as String,
  data: json['data'] == null
      ? const NoteData()
      : const _NoteDataConverter().fromJson(json['data']),
  meta: const _MetadataConverter().fromJson(json['meta']),
  isPinned: json['is_pinned'] as bool? ?? false,
  accessControl: const _MetadataConverter().fromJson(json['access_control']),
  createdAt: (json['created_at'] as num).toInt(),
  updatedAt: (json['updated_at'] as num).toInt(),
  user: json['user'] == null
      ? null
      : NoteUser.fromJson(json['user'] as Map<String, dynamic>),
  writeAccess: json['write_access'] as bool?,
  accessGrants: const _GrantListConverter().fromJson(json['access_grants']),
);

Map<String, dynamic> _$NoteToJson(_Note instance) => <String, dynamic>{
  'id': instance.id,
  'user_id': instance.userId,
  'title': instance.title,
  'data': const _NoteDataConverter().toJson(instance.data),
  'meta': const _MetadataConverter().toJson(instance.meta),
  'is_pinned': instance.isPinned,
  'access_control': const _MetadataConverter().toJson(instance.accessControl),
  'created_at': instance.createdAt,
  'updated_at': instance.updatedAt,
  'user': instance.user,
  'write_access': ?instance.writeAccess,
  'access_grants': ?const _GrantListConverter().toJson(instance.accessGrants),
};

_NoteForm _$NoteFormFromJson(Map<String, dynamic> json) => _NoteForm(
  title: json['title'] as String,
  data: json['data'] == null
      ? null
      : NoteData.fromJson(json['data'] as Map<String, dynamic>),
  meta: json['meta'] as Map<String, dynamic>?,
  accessControl: json['access_control'] as Map<String, dynamic>?,
);

Map<String, dynamic> _$NoteFormToJson(_NoteForm instance) => <String, dynamic>{
  'title': instance.title,
  'data': instance.data,
  'meta': instance.meta,
  'access_control': instance.accessControl,
};

_NoteUpdateForm _$NoteUpdateFormFromJson(Map<String, dynamic> json) =>
    _NoteUpdateForm(
      title: json['title'] as String?,
      data: json['data'] == null
          ? null
          : NoteData.fromJson(json['data'] as Map<String, dynamic>),
      meta: json['meta'] as Map<String, dynamic>?,
      accessControl: json['access_control'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$NoteUpdateFormToJson(_NoteUpdateForm instance) =>
    <String, dynamic>{
      'title': instance.title,
      'data': instance.data,
      'meta': instance.meta,
      'access_control': instance.accessControl,
    };
