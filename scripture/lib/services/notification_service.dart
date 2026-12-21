import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

/// Wraps the daily "verse of the day" reminder. Everything is wrapped in
/// try/catch so a missing platform piece can never crash the app — the reminder
/// simply won't fire, and the rest of the app keeps working.
class NotificationService {
  NotificationService._();

  static final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();
  static bool _ready = false;

  static const int _dailyId = 1001;
  static const String _channelId = 'daily_verse';

  /// Initialise the plugin and the timezone database. Call once at start-up.
  static Future<void> init() async {
    if (_ready) return;
    try {
      tz.initializeTimeZones();
      try {
        final name = await FlutterTimezone.getLocalTimezone();
        tz.setLocalLocation(tz.getLocation(name));
      } catch (_) {
        // Fall back to whatever tz.local defaults to.
      }

      const android = AndroidInitializationSettings('@mipmap/ic_launcher');
      const darwin = DarwinInitializationSettings(
        requestAlertPermission: false,
        requestBadgePermission: false,
        requestSoundPermission: false,
      );
      await _plugin.initialize(
        const InitializationSettings(android: android, iOS: darwin),
      );
      _ready = true;
    } catch (e) {
      debugPrint('NotificationService.init failed: $e');
    }
  }

  /// Ask the OS for permission to post notifications. Returns true if granted.
  static Future<bool> requestPermission() async {
    if (!_ready) return false;
    try {
      final android = _plugin.resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin>();
      if (android != null) {
        return await android.requestNotificationsPermission() ?? false;
      }
      final ios = _plugin.resolvePlatformSpecificImplementation<
          IOSFlutterLocalNotificationsPlugin>();
      if (ios != null) {
        return await ios.requestPermissions(
              alert: true,
              badge: true,
              sound: true,
            ) ??
            false;
      }
      return true;
    } catch (e) {
      debugPrint('NotificationService.requestPermission failed: $e');
      return false;
    }
  }

  /// (Re)schedule the daily reminder at [hour]:[minute], repeating every day.
  static Future<void> scheduleDaily({
    required int hour,
    required int minute,
    required bool hr,
  }) async {
    if (!_ready) return;
    try {
      await _plugin.cancel(_dailyId);

      final details = NotificationDetails(
        android: AndroidNotificationDetails(
          _channelId,
          hr ? 'Dnevni stih' : 'Daily verse',
          channelDescription:
              hr ? 'Nježni dnevni podsjetnik' : 'A gentle daily reminder',
          importance: Importance.defaultImportance,
          priority: Priority.defaultPriority,
        ),
        iOS: const DarwinNotificationDetails(),
      );

      await _plugin.zonedSchedule(
        _dailyId,
        'Scripture',
        hr ? 'Stih dana te čeka.' : 'Your verse of the day is ready.',
        _nextInstanceOf(hour, minute),
        details,
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        uiLocalNotificationDateInterpretation:
            UILocalNotificationDateInterpretation.absoluteTime,
        matchDateTimeComponents: DateTimeComponents.time, // repeat daily
      );
    } catch (e) {
      debugPrint('NotificationService.scheduleDaily failed: $e');
    }
  }

  static Future<void> cancelDaily() async {
    if (!_ready) return;
    try {
      await _plugin.cancel(_dailyId);
    } catch (e) {
      debugPrint('NotificationService.cancelDaily failed: $e');
    }
  }

  // The next time today/tomorrow that the clock reads [hour]:[minute].
  static tz.TZDateTime _nextInstanceOf(int hour, int minute) {
    final now = tz.TZDateTime.now(tz.local);
    var scheduled =
        tz.TZDateTime(tz.local, now.year, now.month, now.day, hour, minute);
    if (!scheduled.isAfter(now)) {
      scheduled = scheduled.add(const Duration(days: 1));
    }
    return scheduled;
  }
}
