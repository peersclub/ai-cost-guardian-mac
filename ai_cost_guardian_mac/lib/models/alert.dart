import 'package:freezed_annotation/freezed_annotation.dart';

part 'alert.freezed.dart';
part 'alert.g.dart';

enum AlertType {
  budgetExceeded,
  highUsage,
  unusualActivity,
  apiError,
  quotaLimit,
}

enum AlertSeverity {
  info,
  warning,
  critical,
}

@freezed
class Alert with _$Alert {
  const factory Alert({
    required String id,
    required AlertType type,
    required AlertSeverity severity,
    required String title,
    required String message,
    required DateTime timestamp,
    required bool isRead,
    String? projectId,
    String? providerId,
    Map<String, dynamic>? metadata,
  }) = _Alert;

  factory Alert.fromJson(Map<String, dynamic> json) =>
      _$AlertFromJson(json);
}