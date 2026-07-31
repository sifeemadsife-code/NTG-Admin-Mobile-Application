import 'dart:async';

import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/app_notification.dart';
import 'api_service.dart';
import 'auth_storage.dart';
class NotificationMonitor {
  NotificationMonitor._();
  static final instance = NotificationMonitor._();
  static const _channelId = 'ntg_notifications';
  final _api = ApiService();
  final _plugin = FlutterLocalNotificationsPlugin();
  Timer? _timer;
  bool _started = false;

  Future<void> start() async {
    if (_started) return;
    _started = true;
    await _initializeLocalNotifications();
    await _poll();
    _timer = Timer.periodic(const Duration(seconds: 30), (_) => _poll());
  }

  void stop() {
    _timer?.cancel();
    _timer = null;
    _started = false;
  }

  Future<void> _initializeLocalNotifications() async {
    const settings = InitializationSettings(
      android: AndroidInitializationSettings('@mipmap/ic_launcher'),
      iOS: DarwinInitializationSettings(
        requestAlertPermission: true,
        requestBadgePermission: true,
        requestSoundPermission: true,
      ),
    );
    await _plugin.initialize(settings: settings);
    await _plugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.requestNotificationsPermission();
  }

  Future<void> _poll() async {
    try {
      final userId = await AuthStorage.getUserId();
      final notifications = await _api.getNotifications(userId);
      final prefs = await SharedPreferences.getInstance();
      final initializedKey = 'notifications_initialized_$userId';
      final seenKey = 'seen_notification_ids_$userId';
      final seenIds = prefs.getStringList(seenKey)?.toSet() ?? <String>{};

      if (!prefs.getBool(initializedKey).orFalse) {
        await prefs.setBool(initializedKey, true);
        await prefs.setStringList(
          seenKey,
          notifications.map((item) => item.id.toString()).toList(),
        );
        return;
      }

      final newItems =
          notifications.where((item) => !seenIds.contains('${item.id}'));
      for (final item in newItems) {
        await _show(item);
        seenIds.add('${item.id}');
      }
      await prefs.setStringList(seenKey, seenIds.toList());
    } catch (_) {
    }
  }

  Future<void> _show(AppNotification item) {
    final sender = item.senderName.isEmpty ? 'Some One' : item.senderName;
    return _plugin.show(
      id: item.id,
      title: item.title,
      body: 'From: $sender',
      notificationDetails: const NotificationDetails(
        android: AndroidNotificationDetails(
          _channelId,
          'NTG notifications',
          channelDescription: 'New NTG Admin notifications',
          importance: Importance.max,
          priority: Priority.high,
        ),
        iOS: DarwinNotificationDetails(),
      ),
    );
  }
}

extension on bool? {
  bool get orFalse => this ?? false;
}
