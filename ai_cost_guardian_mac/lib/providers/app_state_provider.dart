import 'package:flutter/foundation.dart';
import '../models/ai_provider.dart';
import '../models/usage_record.dart';
import '../models/project.dart';
import '../models/alert.dart';
import '../services/database_service.dart';
import '../services/usage_tracking_service.dart';

class AppStateProvider extends ChangeNotifier {
  final DatabaseService _db = DatabaseService.instance;
  final UsageTrackingService _usageService = UsageTrackingService.instance;

  List<AIProvider> _providers = [];
  List<UsageRecord> _recentUsage = [];
  List<Project> _projects = [];
  List<Alert> _alerts = [];
  Map<String, dynamic> _statistics = {};
  bool _isLoading = false;
  String? _error;

  // Getters
  List<AIProvider> get providers => _providers;
  List<UsageRecord> get recentUsage => _recentUsage;
  List<Project> get projects => _projects;
  List<Alert> get alerts => _alerts;
  List<Alert> get unreadAlerts => _alerts.where((a) => !a.isRead).toList();
  Map<String, dynamic> get statistics => _statistics;
  bool get isLoading => _isLoading;
  String? get error => _error;
  int get unreadAlertCount => unreadAlerts.length;

  AppStateProvider() {
    _initializeData();
    _setupStreams();
  }

  Future<void> _initializeData() async {
    await loadProviders();
    await loadProjects();
    await loadRecentUsage();
    await loadAlerts();
    await loadStatistics();
  }

  void _setupStreams() {
    _usageService.usageStream.listen((record) {
      _recentUsage.insert(0, record);
      if (_recentUsage.length > 100) {
        _recentUsage.removeLast();
      }
      notifyListeners();
    });

    _usageService.alertStream.listen((alert) {
      _alerts.insert(0, alert);
      notifyListeners();
    });
  }

  // Load providers
  Future<void> loadProviders() async {
    try {
      _isLoading = true;
      notifyListeners();
      _providers = await _db.getProviders();
      _error = null;
    } catch (e) {
      _error = e.toString();
      print('Error loading providers: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Add provider
  Future<void> addProvider(AIProvider provider) async {
    try {
      await _db.insertProvider(provider);
      _providers.add(provider);
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      print('Error adding provider: $e');
      rethrow;
    }
  }

  // Update provider
  Future<void> updateProvider(AIProvider provider) async {
    try {
      await _db.updateProvider(provider);
      final index = _providers.indexWhere((p) => p.id == provider.id);
      if (index != -1) {
        _providers[index] = provider;
        notifyListeners();
      }
    } catch (e) {
      _error = e.toString();
      print('Error updating provider: $e');
      rethrow;
    }
  }

  // Delete provider
  Future<void> deleteProvider(String id) async {
    try {
      await _db.deleteProvider(id);
      _providers.removeWhere((p) => p.id == id);
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      print('Error deleting provider: $e');
      rethrow;
    }
  }

  // Load projects
  Future<void> loadProjects() async {
    try {
      _isLoading = true;
      notifyListeners();
      _projects = await _db.getProjects();
      _error = null;
    } catch (e) {
      _error = e.toString();
      print('Error loading projects: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Add project
  Future<void> addProject(Project project) async {
    try {
      await _db.insertProject(project);
      _projects.add(project);
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      print('Error adding project: $e');
      rethrow;
    }
  }

  // Update project
  Future<void> updateProject(Project project) async {
    try {
      await _db.updateProject(project);
      final index = _projects.indexWhere((p) => p.id == project.id);
      if (index != -1) {
        _projects[index] = project;
        notifyListeners();
      }
    } catch (e) {
      _error = e.toString();
      print('Error updating project: $e');
      rethrow;
    }
  }

  // Load recent usage
  Future<void> loadRecentUsage({int limit = 100}) async {
    try {
      _isLoading = true;
      notifyListeners();
      _recentUsage = await _db.getUsageRecords(limit: limit);
      _error = null;
    } catch (e) {
      _error = e.toString();
      print('Error loading usage: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Load alerts
  Future<void> loadAlerts() async {
    try {
      _isLoading = true;
      notifyListeners();
      _alerts = await _db.getAlerts();
      _error = null;
    } catch (e) {
      _error = e.toString();
      print('Error loading alerts: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Mark alert as read
  Future<void> markAlertAsRead(String id) async {
    try {
      await _db.markAlertAsRead(id);
      final index = _alerts.indexWhere((a) => a.id == id);
      if (index != -1) {
        _alerts[index] = _alerts[index].copyWith(isRead: true);
        notifyListeners();
      }
    } catch (e) {
      _error = e.toString();
      print('Error marking alert as read: $e');
    }
  }

  // Load statistics
  Future<void> loadStatistics({
    DateTime? startDate,
    DateTime? endDate,
  }) async {
    try {
      _isLoading = true;
      notifyListeners();
      _statistics = await _usageService.getUsageStatistics(
        startDate: startDate,
        endDate: endDate,
      );
      _error = null;
    } catch (e) {
      _error = e.toString();
      print('Error loading statistics: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Track usage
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
      await _usageService.trackUsage(
        providerId: providerId,
        providerName: providerName,
        model: model,
        promptTokens: promptTokens,
        completionTokens: completionTokens,
        projectId: projectId,
        projectName: projectName,
        endpoint: endpoint,
        requestId: requestId,
        statusCode: statusCode,
        latencyMs: latencyMs,
        metadata: metadata,
        error: error,
      );
      // Reload statistics
      await loadStatistics();
    } catch (e) {
      _error = e.toString();
      print('Error tracking usage: $e');
      rethrow;
    }
  }

  // Get cost trend
  Future<List<Map<String, dynamic>>> getCostTrend({
    required DateTime startDate,
    required DateTime endDate,
    String? providerId,
    String? projectId,
  }) async {
    try {
      return await _usageService.getCostTrend(
        startDate: startDate,
        endDate: endDate,
        providerId: providerId,
        projectId: projectId,
      );
    } catch (e) {
      _error = e.toString();
      print('Error getting cost trend: $e');
      return [];
    }
  }

  @override
  void dispose() {
    _usageService.dispose();
    super.dispose();
  }
}