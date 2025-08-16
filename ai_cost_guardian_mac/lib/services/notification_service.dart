import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'dart:io';

class NotificationService {
  final FlutterLocalNotificationsPlugin _notifications = FlutterLocalNotificationsPlugin();
  
  static final NotificationService instance = NotificationService._init();
  NotificationService._init();

  Future<void> initialize() async {
    // macOS specific settings
    const macOSSettings = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
      notificationCategories: [
        DarwinNotificationCategory(
          'alert',
          actions: [
            DarwinNotificationAction.plain(
              'view',
              'View',
              options: {DarwinNotificationActionOption.foreground},
            ),
            DarwinNotificationAction.plain(
              'dismiss',
              'Dismiss',
            ),
          ],
        ),
      ],
    );

    const initializationSettings = InitializationSettings(
      macOS: macOSSettings,
    );

    await _notifications.initialize(
      initializationSettings,
      onDidReceiveNotificationResponse: _onNotificationTapped,
    );

    // Request permissions on macOS
    if (Platform.isMacOS) {
      await _requestPermissions();
    }
  }

  Future<void> _requestPermissions() async {
    await _notifications
        .resolvePlatformSpecificImplementation<MacOSFlutterLocalNotificationsPlugin>()
        ?.requestPermissions(
          alert: true,
          badge: true,
          sound: true,
        );
  }

  void _onNotificationTapped(NotificationResponse response) {
    // Handle notification tap
    print('Notification tapped: ${response.payload}');
    // You can navigate to specific screen based on payload
  }

  Future<void> showNotification({
    required String title,
    required String body,
    String? payload,
    String? subtitle,
  }) async {
    const macOSDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
      sound: 'default',
      categoryIdentifier: 'alert',
    );

    const notificationDetails = NotificationDetails(
      macOS: macOSDetails,
    );

    await _notifications.show(
      DateTime.now().millisecondsSinceEpoch ~/ 1000,
      title,
      body,
      notificationDetails,
      payload: payload,
    );
  }

  Future<void> showBudgetAlert({
    required String projectName,
    required double budget,
    required double spent,
  }) async {
    final overage = spent - budget;
    await showNotification(
      title: 'Budget Alert: $projectName',
      body: 'Budget exceeded by \$${overage.toStringAsFixed(2)}. Current spending: \$${spent.toStringAsFixed(2)}',
      payload: 'budget_alert',
    );
  }

  Future<void> showUsageAlert({
    required String provider,
    required double cost,
    required int tokens,
  }) async {
    await showNotification(
      title: 'High Usage Alert',
      body: '$provider: \$${cost.toStringAsFixed(2)} for $tokens tokens',
      payload: 'usage_alert',
    );
  }

  Future<void> showErrorAlert({
    required String provider,
    required String error,
  }) async {
    await showNotification(
      title: 'API Error',
      body: '$provider: $error',
      payload: 'error_alert',
    );
  }

  Future<void> cancelAll() async {
    await _notifications.cancelAll();
  }

  Future<void> cancel(int id) async {
    await _notifications.cancel(id);
  }
}