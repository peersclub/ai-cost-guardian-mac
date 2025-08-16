// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'usage_record.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UsageRecordImpl _$$UsageRecordImplFromJson(Map<String, dynamic> json) =>
    _$UsageRecordImpl(
      id: json['id'] as String,
      providerId: json['providerId'] as String,
      providerName: json['providerName'] as String,
      model: json['model'] as String,
      promptTokens: (json['promptTokens'] as num).toInt(),
      completionTokens: (json['completionTokens'] as num).toInt(),
      totalTokens: (json['totalTokens'] as num).toInt(),
      cost: (json['cost'] as num).toDouble(),
      timestamp: DateTime.parse(json['timestamp'] as String),
      projectId: json['projectId'] as String?,
      projectName: json['projectName'] as String?,
      endpoint: json['endpoint'] as String?,
      requestId: json['requestId'] as String?,
      statusCode: (json['statusCode'] as num?)?.toInt(),
      latencyMs: (json['latencyMs'] as num?)?.toDouble(),
      metadata: json['metadata'] as Map<String, dynamic>?,
      error: json['error'] as String?,
    );

Map<String, dynamic> _$$UsageRecordImplToJson(_$UsageRecordImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'providerId': instance.providerId,
      'providerName': instance.providerName,
      'model': instance.model,
      'promptTokens': instance.promptTokens,
      'completionTokens': instance.completionTokens,
      'totalTokens': instance.totalTokens,
      'cost': instance.cost,
      'timestamp': instance.timestamp.toIso8601String(),
      'projectId': instance.projectId,
      'projectName': instance.projectName,
      'endpoint': instance.endpoint,
      'requestId': instance.requestId,
      'statusCode': instance.statusCode,
      'latencyMs': instance.latencyMs,
      'metadata': instance.metadata,
      'error': instance.error,
    };
