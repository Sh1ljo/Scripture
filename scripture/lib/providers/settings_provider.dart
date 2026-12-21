import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../services/haptics.dart';
import '../services/notification_service.dart';

/// User preferences that aren't tied to verses or the reading plan:
/// haptic feedback, daily reminder, font size, etc. Persisted across launches.
class SettingsProvider extends ChangeNotifier {
  static const _kHaptics = 'haptics_enabled';
  static const _kReminderEnabled = 'reminder_enabled';
  static const _kReminderHour = 'reminder_hour';
  static const _kReminderMinute = 'reminder_minute';
  static const _kVerseFontSize = 'verse_font_size';
  static const _kNightMode = 'night_mode';
  static const _kDisplayName = 'display_name';

  static const displayNameMaxLength = 40;

  String _displayName = '';
  String get displayName => _displayName;

  bool _hapticsEnabled = true;
  bool get hapticsEnabled => _hapticsEnabled;

  bool _reminderEnabled = false;
  int _reminderHour = 8;
  int _reminderMinute = 0;

  bool get reminderEnabled => _reminderEnabled;
  int get reminderHour => _reminderHour;
  int get reminderMinute => _reminderMinute;
  TimeOfDay get reminderTime =>
      TimeOfDay(hour: _reminderHour, minute: _reminderMinute);

  /// Light (white page, black text) is the default; night mode flips it to
  /// pure black with white text.
  bool _nightMode = false;
  bool get nightMode => _nightMode;

  double _verseFontSize = 22.0;
  double get verseFontSize => _verseFontSize;

  static const _kFocusMode = 'focus_mode';

  bool _focusMode = false;
  bool get focusMode => _focusMode;

  /// Called when focus mode toggles so the reading screen can suppress or
  /// re-enable notifications. The caller provides this callback.
  void Function(bool focusOn)? onFocusModeChanged;

  Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    _hapticsEnabled = prefs.getBool(_kHaptics) ?? true;
    Haptics.enabled = _hapticsEnabled;

    _reminderEnabled = prefs.getBool(_kReminderEnabled) ?? false;
    _reminderHour = prefs.getInt(_kReminderHour) ?? 8;
    _reminderMinute = prefs.getInt(_kReminderMinute) ?? 0;
    _verseFontSize = prefs.getDouble(_kVerseFontSize) ?? 22.0;
    _nightMode = prefs.getBool(_kNightMode) ?? false;
    _focusMode = prefs.getBool(_kFocusMode) ?? false;
    _displayName = prefs.getString(_kDisplayName) ?? '';

    notifyListeners();
  }

  Future<void> setDisplayName(String value) async {
    final name = value.trim();
    if (name == _displayName) return;

    final prefs = await SharedPreferences.getInstance();
    final saved = name.isEmpty
        ? await prefs.remove(_kDisplayName)
        : await prefs.setString(_kDisplayName, name);
    if (!saved) throw StateError('Could not save the display name.');

    _displayName = name;
    notifyListeners();
  }

  /// Re-arm the daily reminder at launch (keeps the schedule fresh and applies
  /// the current language to the message). No-op when the reminder is off.
  Future<void> refreshSchedule({required bool hr}) async {
    if (_reminderEnabled) {
      await NotificationService.scheduleDaily(
        hour: _reminderHour,
        minute: _reminderMinute,
        hr: hr,
      );
    }
  }

  Future<void> setReminderEnabled(bool value, {required bool hr}) async {
    _reminderEnabled = value;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();

    if (value) {
      final granted = await NotificationService.requestPermission();
      if (!granted) {
        // Permission denied — revert the toggle.
        _reminderEnabled = false;
        await prefs.setBool(_kReminderEnabled, false);
        notifyListeners();
        return;
      }
      await prefs.setBool(_kReminderEnabled, true);
      await NotificationService.scheduleDaily(
        hour: _reminderHour,
        minute: _reminderMinute,
        hr: hr,
      );
    } else {
      await prefs.setBool(_kReminderEnabled, false);
      await NotificationService.cancelDaily();
    }
  }

  Future<void> setReminderTime(int hour, int minute, {required bool hr}) async {
    _reminderHour = hour;
    _reminderMinute = minute;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_kReminderHour, hour);
    await prefs.setInt(_kReminderMinute, minute);

    if (_reminderEnabled) {
      await NotificationService.scheduleDaily(
        hour: hour,
        minute: minute,
        hr: hr,
      );
    }
  }

  Future<void> setHapticsEnabled(bool value) async {
    if (_hapticsEnabled == value) return;
    _hapticsEnabled = value;
    Haptics.enabled = value;
    notifyListeners();

    // Give immediate confirmation when turning it on.
    if (value) Haptics.select();

    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_kHaptics, value);
  }

  Future<void> setNightMode(bool value) async {
    if (_nightMode == value) return;
    _nightMode = value;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_kNightMode, value);
  }

  Future<void> setVerseFontSize(double size) async {
    _verseFontSize = size;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble(_kVerseFontSize, size);
  }

  /// Toggle focus mode on/off. When turning on, all notifications are
  /// suppressed; when turning off, the daily reminder is re-armed if enabled.
  Future<void> setFocusMode(bool value, {required bool hr}) async {
    if (_focusMode == value) return;
    _focusMode = value;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_kFocusMode, value);

    onFocusModeChanged?.call(value);

    // Suppress or re-arm the daily reminder.
    if (value) {
      await NotificationService.cancelDaily();
    } else if (_reminderEnabled) {
      await NotificationService.scheduleDaily(
        hour: _reminderHour,
        minute: _reminderMinute,
        hr: hr,
      );
    }
  }
}
