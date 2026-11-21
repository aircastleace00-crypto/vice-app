// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'server_config.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ServerConfig _$ServerConfigFromJson(Map<String, dynamic> json) =>
    _ServerConfig(
      id: json['id'] as String,
      name: json['name'] as String,
      url: json['url'] as String,
      apiKey: json['apiKey'] as String?,
      customHeaders:
          (json['customHeaders'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(k, e as String),
          ) ??
          const {},
      lastConnected: json['lastConnected'] == null
          ? null
          : DateTime.parse(json['lastConnected'] as String),
      isActive: json['isActive'] as bool? ?? false,
      allowSelfSignedCertificates:
          json['allowSelfSignedCertificates'] as bool? ?? false,
      mtlsCertificateChainPem: json['mtlsCertificateChainPem'] as String?,
      mtlsCertificateLabel: json['mtlsCertificateLabel'] as String?,
      mtlsPrivateKeyPem: json['mtlsPrivateKeyPem'] as String?,
      mtlsPrivateKeyLabel: json['mtlsPrivateKeyLabel'] as String?,
      mtlsPrivateKeyPassword: json['mtlsPrivateKeyPassword'] as String?,
    );

Map<String, dynamic> _$ServerConfigToJson(_ServerConfig instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'url': instance.url,
      'apiKey': instance.apiKey,
      'customHeaders': instance.customHeaders,
      'lastConnected': instance.lastConnected?.toIso8601String(),
      'isActive': instance.isActive,
      'allowSelfSignedCertificates': instance.allowSelfSignedCertificates,
      'mtlsCertificateChainPem': instance.mtlsCertificateChainPem,
      'mtlsCertificateLabel': instance.mtlsCertificateLabel,
      'mtlsPrivateKeyPem': instance.mtlsPrivateKeyPem,
      'mtlsPrivateKeyLabel': instance.mtlsPrivateKeyLabel,
      'mtlsPrivateKeyPassword': instance.mtlsPrivateKeyPassword,
    };
