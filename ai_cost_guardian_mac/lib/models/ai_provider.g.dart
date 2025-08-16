// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ai_provider.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AIProviderImpl _$$AIProviderImplFromJson(Map<String, dynamic> json) =>
    _$AIProviderImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      type: $enumDecode(_$AIProviderTypeEnumMap, json['type']),
      apiKey: json['apiKey'] as String,
      baseUrl: json['baseUrl'] as String?,
      organizationId: json['organizationId'] as String?,
      pricing: (json['pricing'] as Map<String, dynamic>).map(
        (k, e) => MapEntry(k, (e as num).toDouble()),
      ),
      isActive: json['isActive'] as bool,
      createdAt: DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
      metadata: json['metadata'] as Map<String, dynamic>?,
    );

Map<String, dynamic> _$$AIProviderImplToJson(_$AIProviderImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'type': _$AIProviderTypeEnumMap[instance.type]!,
      'apiKey': instance.apiKey,
      'baseUrl': instance.baseUrl,
      'organizationId': instance.organizationId,
      'pricing': instance.pricing,
      'isActive': instance.isActive,
      'createdAt': instance.createdAt.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
      'metadata': instance.metadata,
    };

const _$AIProviderTypeEnumMap = {
  AIProviderType.openai: 'openai',
  AIProviderType.anthropic: 'anthropic',
  AIProviderType.google: 'google',
  AIProviderType.grok: 'grok',
  AIProviderType.custom: 'custom',
};
