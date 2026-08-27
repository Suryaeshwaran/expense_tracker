import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:timezone/data/latest.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

/// Persisted reminder configuration for the "Update Today's Xpense"
/// notification.
class ReminderSettings {
  final bool enabled;
  final bool allDays;

  /// Selected weekdays when [allDays] is false. Uses [DateTime.monday](1)
  /// .. [DateTime.sunday](7). Ignored when [allDays] is true.
  final Set<int> days;
  final int hour; // 0-23
  final int minute; // 0-59

  const ReminderSettings({
    required this.enabled,
    required this.allDays,
    required this.days,
    required this.hour,
    required this.minute,
  });

  factory ReminderSettings.defaults() => const ReminderSettings(
        enabled: false,
        allDays: true,
        days: {},
        hour: 20,
        minute: 30,
      );
}

/// Schedules and persists the daily/weekly "Update Today's Xpense" local
/// notification reminder.
class ReminderService {
  ReminderService._();
  static final ReminderService instance = ReminderService._();

  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();

  static const String _message = "Update Today's Xpense";
  static const String _title = 'Xpense';

  // Notification ids: 100 = "all days" reminder, 200+weekday = per-weekday
  // reminders (weekday 1=Mon..7=Sun). Fixed ids let us cancel reliably
  // without tracking extra state, and let switching between "All days" and
  // "Days of week" never leave stale notifications behind.
  static const int _allDaysId = 100;
  static int _weekdayId(int weekday) => 200 + weekday;

  static const _keyEnabled = 'reminder_enabled';
  static const _keyAllDays = 'reminder_all_days';
  static const _keyDays = 'reminder_days';
  static const _keyHour = 'reminder_hour';
  static const _keyMinute = 'reminder_minute';

  bool _initialized = false;

  /// Initializes the notification plugin and timezone database. Call once
  /// at app startup, before scheduling anything.
  Future<void> init() async {
    if (_initialized) return;

    tzdata.initializeTimeZones();
    try {
      final currentTimeZone = await FlutterTimezone.getLocalTimezone();
      tz.setLocalLocation(tz.getLocation(currentTimeZone.identifier));
    } catch (_) {
      // Falls back to the timezone package's default (UTC) if the device
      // timezone can't be resolved; the reminder will still fire, just
      // possibly at a shifted time until this succeeds.
    }

    const androidInit = AndroidInitializationSettings('@mipmap/ic_launcher');
    const initSettings = InitializationSettings(android: androidInit);
    await _plugin.initialize(initSettings);

    _initialized = true;
  }

  /// Requests the Android 13+ notification permission and the exact-alarm
  /// permission needed for precisely-timed reminders. Safe to call
  /// multiple times; the OS no-ops if already granted.
  Future<void> requestPermissions() async {
    final androidPlugin = _plugin.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();
    if (androidPlugin == null) return;
    await androidPlugin.requestNotificationsPermission();
    await androidPlugin.requestExactAlarmsPermission();
  }

  /// Loads the persisted reminder settings, or sensible defaults if none
  /// have been saved yet.
  Future<ReminderSettings> loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    final hasSaved = prefs.containsKey(_keyEnabled);
    if (!hasSaved) return ReminderSettings.defaults();

    final enabled = prefs.getBool(_keyEnabled) ?? false;
    final allDays = prefs.getBool(_keyAllDays) ?? true;
    final daysStr = prefs.getStringList(_keyDays) ?? const [];
    final days = daysStr.map(int.parse).toSet();
    final hour = prefs.getInt(_keyHour) ?? 20;
    final minute = prefs.getInt(_keyMinute) ?? 30;
    return ReminderSettings(
      enabled: enabled,
      allDays: allDays,
      days: days,
      hour: hour,
      minute: minute,
    );
  }

  /// Persists [settings] and (re)schedules or cancels the reminder to
  /// match. Always cancels any previously scheduled notifications first so
  /// switching modes (all days <-> specific days) or turning the reminder
  /// off never leaves stale notifications behind.
  Future<void> saveSettings(ReminderSettings settings) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyEnabled, settings.enabled);
    await prefs.setBool(_keyAllDays, settings.allDays);
    await prefs.setStringList(
      _keyDays,
      settings.days.map((d) => d.toString()).toList(),
    );
    await prefs.setInt(_keyHour, settings.hour);
    await prefs.setInt(_keyMinute, settings.minute);

    await _cancelAll();

    if (settings.enabled) {
      await requestPermissions();
      await _schedule(settings);
    }
  }

  /// Re-applies whatever reminder was last saved and enabled. Call once at
  /// app startup so the reminder survives app restarts (scheduled Android
  /// alarms are otherwise unaffected by this, but this keeps behavior
  /// correct if the OS ever clears them, e.g. after an app update).
  Future<void> rescheduleFromSaved() async {
    final settings = await loadSettings();
    if (!settings.enabled) return;
    await _schedule(settings);
  }

  Future<void> _schedule(ReminderSettings settings) async {
    if (settings.allDays) {
      await _scheduleAllDays(settings.hour, settings.minute);
    } else {
      for (final weekday in settings.days) {
        await _scheduleWeekday(weekday, settings.hour, settings.minute);
      }
    }
  }

  Future<void> _cancelAll() async {
    await _plugin.cancel(_allDaysId);
    for (var weekday = DateTime.monday;
        weekday <= DateTime.sunday;
        weekday++) {
      await _plugin.cancel(_weekdayId(weekday));
    }
  }

  Future<void> _scheduleAllDays(int hour, int minute) async {
    await _plugin.zonedSchedule(
      _allDaysId,
      _title,
      _message,
      _nextInstanceOfTime(hour, minute),
      _notificationDetails(),
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
      matchDateTimeComponents: DateTimeComponents.time,
    );
  }

  Future<void> _scheduleWeekday(int weekday, int hour, int minute) async {
    await _plugin.zonedSchedule(
      _weekdayId(weekday),
      _title,
      _message,
      _nextInstanceOfDayAndTime(weekday, hour, minute),
      _notificationDetails(),
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
      matchDateTimeComponents: DateTimeComponents.dayOfWeekAndTime,
    );
  }

  NotificationDetails _notificationDetails() {
    return const NotificationDetails(
      android: AndroidNotificationDetails(
        'xpense_reminder',
        'Xpense Reminder',
        channelDescription: 'Daily reminder to log expenses',
        importance: Importance.high,
        priority: Priority.high,
      ),
    );
  }

  tz.TZDateTime _nextInstanceOfTime(int hour, int minute) {
    final now = tz.TZDateTime.now(tz.local);
    var scheduled =
        tz.TZDateTime(tz.local, now.year, now.month, now.day, hour, minute);
    if (scheduled.isBefore(now)) {
      scheduled = scheduled.add(const Duration(days: 1));
    }
    return scheduled;
  }

  tz.TZDateTime _nextInstanceOfDayAndTime(int weekday, int hour, int minute) {
    var scheduled = _nextInstanceOfTime(hour, minute);
    while (scheduled.weekday != weekday) {
      scheduled = scheduled.add(const Duration(days: 1));
    }
    return scheduled;
  }
}