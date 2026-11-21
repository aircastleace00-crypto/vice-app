// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'file_info.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FileInfo _$FileInfoFromJson(Map<String, dynamic> json) => _FileInfo(
  id: json['id'] as String,
  filename: json['filename'] as String,
  originalFilename: _safeString(
    _readOriginalFilename(json, 'originalFilename'),
  ),
  size: _safeInt(_readFileSize(json, 'size')),
  mimeType: _safeString(_readMimeType(json, 'mimeType')),
  createdAt: _dateTimeFromOpenWebUiTimestamp(_readCreatedAt(json, 'createdAt')),
  updatedAt: _dateTimeFromOpenWebUiTimestamp(_readUpdatedAt(json, 'updatedAt')),
  userId: json['user_id'] as String?,
  hash: json['hash'] as String?,
  metadata: _safeMetadataMap(_readFileMeta(json, 'metadata')),
);

Map<String, dynamic> _$FileInfoToJson(_FileInfo instance) => <String, dynamic>{
  'id': instance.id,
  'filename': instance.filename,
  'originalFilename': instance.originalFilename,
  'size': instance.size,
  'mimeType': instance.mimeType,
  'createdAt': instance.createdAt.toIso8601String(),
  'updatedAt': instance.updatedAt.toIso8601String(),
  'user_id': instance.userId,
  'hash': instance.hash,
  'metadata': instance.metadata,
};
