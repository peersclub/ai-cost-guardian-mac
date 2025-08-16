import 'package:freezed_annotation/freezed_annotation.dart';

part 'usage_record.freezed.dart';
part 'usage_record.g.dart';

@freezed
class UsageRecord with _$UsageRecord {
  const factory UsageRecord({
    required String id,
    required String providerId,
    required String providerName,
    required String model,
    required int promptTokens,
    required int completionTokens,
    required int totalTokens,
    required double cost,
    required DateTime timestamp,
    String? projectId,
    String? projectName,
    String? endpoint,
    String? requestId,
    int? statusCode,
    double? latencyMs,
    Map<String, dynamic>? metadata,
    String? error,
  }) = _UsageRecord;

  factory UsageRecord.fromJson(Map<String, dynamic> json) =>
      _$UsageRecordFromJson(json);
}