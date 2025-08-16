import 'dart:async';
import 'package:uuid/uuid.dart';
import '../models/usage_record.dart';
import '../models/ai_provider.dart';
import '../models/alert.dart';
import '../models/project.dart';
import 'database_service.dart';
import 'notification_service.dart';

class UsageTrackingService {
  final DatabaseService _db = DatabaseService.instance;
  final NotificationService _notifications = NotificationService.instance;
  final _uuid = const Uuid();
  
  static final UsageTrackingService instance = UsageTrackingService._init();
  UsageTrackingService._init();

  // Stream controllers for real-time updates
  final _usageStreamController = StreamController<UsageRecord>.broadcast();
  final _costStreamController = StreamController<double>.broadcast();
  final _alertStreamController = StreamController<Alert>.broadcast();

  Stream<UsageRecord> get usageStream => _usageStreamController.stream;
  Stream<double> get costStream => _costStreamController.stream;
  Stream<Alert> get alertStream => _alertStreamController.stream;

  // Track API usage
  Future<void> trackUsage({
    required String providerId,
    required String providerName,
    required String model,
    required int promptTokens,
    required int completionTokens,
    String? projectId,
    String? projectName,
    String? endpoint,
    String? requestId,
    int? statusCode,
    double? latencyMs,
    Map<String, dynamic>? metadata,
    String? error,
  }) async {
    try {
      // Get provider to calculate cost
      final provider = await _db.getProvider(providerId);
      if (provider == null) {
        throw Exception('Provider not found');
      }

      // Calculate cost based on provider pricing
      final cost = _calculateCost(
        provider: provider,
        model: model,
        promptTokens: promptTokens,
        completionTokens: completionTokens,
      );

      // Create usage record
      final record = UsageRecord(
        id: _uuid.v4(),
        providerId: providerId,
        providerName: providerName,
        model: model,
        promptTokens: promptTokens,
        completionTokens: completionTokens,
        totalTokens: promptTokens + completionTokens,
        cost: cost,
        timestamp: DateTime.now(),
        projectId: projectId,
        projectName: projectName,
        endpoint: endpoint,
        requestId: requestId,
        statusCode: statusCode,
        latencyMs: latencyMs,
        metadata: metadata,
        error: error,
      );

      // Save to database
      await _db.insertUsageRecord(record);

      // Update project spending if applicable
      if (projectId != null) {
        await _updateProjectSpending(projectId, cost);
      }

      // Check for alerts
      await _checkAlerts(record, provider);

      // Emit to streams
      _usageStreamController.add(record);
      _costStreamController.add(cost);

    } catch (e) {
      print('Error tracking usage: $e');
      rethrow;
    }
  }

  // Calculate cost based on provider pricing
  double _calculateCost({
    required AIProvider provider,
    required String model,
    required int promptTokens,
    required int completionTokens,
  }) {
    double promptCost = 0;
    double completionCost = 0;

    // Find pricing for the model
    String? promptPriceKey = provider.pricing.keys.firstWhere(
      (key) => key == model || key.startsWith(model),
      orElse: () => '',
    );

    String? completionPriceKey = provider.pricing.keys.firstWhere(
      (key) => key == '$model-completion' || key.contains('completion'),
      orElse: () => '',
    );

    if (promptPriceKey.isNotEmpty) {
      promptCost = (promptTokens / 1000) * (provider.pricing[promptPriceKey] ?? 0);
    }

    if (completionPriceKey.isNotEmpty) {
      completionCost = (completionTokens / 1000) * (provider.pricing[completionPriceKey] ?? 0);
    } else if (promptPriceKey.isNotEmpty) {
      // If no completion price, use prompt price * 2 as estimate
      completionCost = (completionTokens / 1000) * (provider.pricing[promptPriceKey] ?? 0) * 2;
    }

    return promptCost + completionCost;
  }

  // Update project spending
  Future<void> _updateProjectSpending(String projectId, double cost) async {
    final projects = await _db.getProjects();
    final project = projects.firstWhere(
      (p) => p.id == projectId,
      orElse: () => throw Exception('Project not found'),
    );

    final updatedProject = project.copyWith(
      spent: project.spent + cost,
      updatedAt: DateTime.now(),
    );

    await _db.updateProject(updatedProject);

    // Check if budget exceeded
    if (updatedProject.spent > updatedProject.budget) {
      await _createBudgetAlert(updatedProject);
    }
  }

  // Check for various alert conditions
  Future<void> _checkAlerts(UsageRecord record, AIProvider provider) async {
    // Check for high usage
    await _checkHighUsageAlert(record);

    // Check for API errors
    if (record.error != null || (record.statusCode != null && record.statusCode! >= 400)) {
      await _createApiErrorAlert(record, provider);
    }

    // Check for unusual activity
    await _checkUnusualActivityAlert(record);
  }

  // Check for high usage alert
  Future<void> _checkHighUsageAlert(UsageRecord record) async {
    // Get usage from last hour
    final lastHour = DateTime.now().subtract(const Duration(hours: 1));
    final recentRecords = await _db.getUsageRecords(
      startDate: lastHour,
      providerId: record.providerId,
    );

    final totalCost = recentRecords.fold<double>(
      0,
      (sum, r) => sum + r.cost,
    );

    // Alert if cost > $10 in last hour
    if (totalCost > 10) {
      final alert = Alert(
        id: _uuid.v4(),
        type: AlertType.highUsage,
        severity: AlertSeverity.warning,
        title: 'High Usage Detected',
        message: 'You have spent \$${totalCost.toStringAsFixed(2)} in the last hour on ${record.providerName}',
        timestamp: DateTime.now(),
        isRead: false,
        providerId: record.providerId,
        metadata: {
          'hourly_cost': totalCost,
          'provider': record.providerName,
        },
      );

      await _db.insertAlert(alert);
      _alertStreamController.add(alert);
      await _notifications.showNotification(
        title: alert.title,
        body: alert.message,
      );
    }
  }

  // Create budget exceeded alert
  Future<void> _createBudgetAlert(Project project) async {
    final alert = Alert(
      id: _uuid.v4(),
      type: AlertType.budgetExceeded,
      severity: AlertSeverity.critical,
      title: 'Budget Exceeded',
      message: 'Project "${project.name}" has exceeded its budget of \$${project.budget.toStringAsFixed(2)}',
      timestamp: DateTime.now(),
      isRead: false,
      projectId: project.id,
      metadata: {
        'budget': project.budget,
        'spent': project.spent,
        'overage': project.spent - project.budget,
      },
    );

    await _db.insertAlert(alert);
    _alertStreamController.add(alert);
    await _notifications.showNotification(
      title: alert.title,
      body: alert.message,
    );
  }

  // Create API error alert
  Future<void> _createApiErrorAlert(UsageRecord record, AIProvider provider) async {
    final alert = Alert(
      id: _uuid.v4(),
      type: AlertType.apiError,
      severity: AlertSeverity.warning,
      title: 'API Error',
      message: 'Error with ${provider.name}: ${record.error ?? 'Status ${record.statusCode}'}',
      timestamp: DateTime.now(),
      isRead: false,
      providerId: provider.id,
      metadata: {
        'error': record.error,
        'status_code': record.statusCode,
        'model': record.model,
      },
    );

    await _db.insertAlert(alert);
    _alertStreamController.add(alert);
  }

  // Check for unusual activity
  Future<void> _checkUnusualActivityAlert(UsageRecord record) async {
    // Get average usage from last 7 days
    final lastWeek = DateTime.now().subtract(const Duration(days: 7));
    final weekRecords = await _db.getUsageRecords(
      startDate: lastWeek,
      providerId: record.providerId,
    );

    if (weekRecords.length < 10) return; // Not enough data

    final avgTokens = weekRecords.fold<int>(0, (sum, r) => sum + r.totalTokens) / weekRecords.length;

    // Alert if current usage is 5x average
    if (record.totalTokens > avgTokens * 5) {
      final alert = Alert(
        id: _uuid.v4(),
        type: AlertType.unusualActivity,
        severity: AlertSeverity.info,
        title: 'Unusual Activity',
        message: 'Token usage (${record.totalTokens}) is significantly higher than average (${avgTokens.round()})',
        timestamp: DateTime.now(),
        isRead: false,
        providerId: record.providerId,
        metadata: {
          'current_tokens': record.totalTokens,
          'average_tokens': avgTokens.round(),
          'model': record.model,
        },
      );

      await _db.insertAlert(alert);
      _alertStreamController.add(alert);
    }
  }

  // Get usage statistics
  Future<Map<String, dynamic>> getUsageStatistics({
    DateTime? startDate,
    DateTime? endDate,
    String? providerId,
    String? projectId,
  }) async {
    final records = await _db.getUsageRecords(
      startDate: startDate,
      endDate: endDate,
      providerId: providerId,
      projectId: projectId,
    );

    if (records.isEmpty) {
      return {
        'total_cost': 0.0,
        'total_tokens': 0,
        'total_requests': 0,
        'average_latency': 0.0,
        'error_rate': 0.0,
        'by_provider': {},
        'by_model': {},
      };
    }

    final totalCost = records.fold<double>(0, (sum, r) => sum + r.cost);
    final totalTokens = records.fold<int>(0, (sum, r) => sum + r.totalTokens);
    final totalRequests = records.length;
    
    final latencies = records.where((r) => r.latencyMs != null).map((r) => r.latencyMs!).toList();
    final avgLatency = latencies.isEmpty ? 0.0 : latencies.reduce((a, b) => a + b) / latencies.length;
    
    final errors = records.where((r) => r.error != null || (r.statusCode != null && r.statusCode! >= 400)).length;
    final errorRate = errors / totalRequests;

    // Group by provider
    final byProvider = <String, Map<String, dynamic>>{};
    for (final record in records) {
      byProvider.putIfAbsent(record.providerName, () => {
        'cost': 0.0,
        'tokens': 0,
        'requests': 0,
      });
      byProvider[record.providerName]!['cost'] += record.cost;
      byProvider[record.providerName]!['tokens'] += record.totalTokens;
      byProvider[record.providerName]!['requests'] += 1;
    }

    // Group by model
    final byModel = <String, Map<String, dynamic>>{};
    for (final record in records) {
      byModel.putIfAbsent(record.model, () => {
        'cost': 0.0,
        'tokens': 0,
        'requests': 0,
      });
      byModel[record.model]!['cost'] += record.cost;
      byModel[record.model]!['tokens'] += record.totalTokens;
      byModel[record.model]!['requests'] += 1;
    }

    return {
      'total_cost': totalCost,
      'total_tokens': totalTokens,
      'total_requests': totalRequests,
      'average_latency': avgLatency,
      'error_rate': errorRate,
      'by_provider': byProvider,
      'by_model': byModel,
    };
  }

  // Get cost trend data for charts
  Future<List<Map<String, dynamic>>> getCostTrend({
    required DateTime startDate,
    required DateTime endDate,
    String? providerId,
    String? projectId,
  }) async {
    final records = await _db.getUsageRecords(
      startDate: startDate,
      endDate: endDate,
      providerId: providerId,
      projectId: projectId,
    );

    // Group by day
    final Map<String, double> dailyCosts = {};
    for (final record in records) {
      final dateKey = '${record.timestamp.year}-${record.timestamp.month.toString().padLeft(2, '0')}-${record.timestamp.day.toString().padLeft(2, '0')}';
      dailyCosts[dateKey] = (dailyCosts[dateKey] ?? 0) + record.cost;
    }

    // Convert to list for chart
    return dailyCosts.entries.map((entry) => {
      'date': entry.key,
      'cost': entry.value,
    }).toList()..sort((a, b) => a['date'].compareTo(b['date']));
  }

  void dispose() {
    _usageStreamController.close();
    _costStreamController.close();
    _alertStreamController.close();
  }
}