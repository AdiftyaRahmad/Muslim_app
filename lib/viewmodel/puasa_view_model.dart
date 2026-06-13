import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../repository/puasa_repository.dart';
import '../repository/notification_service.dart';

class PuasaViewModel extends ChangeNotifier {
  final PuasaRepository repository;
  final NotificationService _notificationService = NotificationService();

  Map<String, bool> _reminderStates = {
    'senin_kamis': false,
    'ayyamul_bidh': false,
    'arafah': false,
    'asyura': false,
    'syawal': false,
  };

  PuasaViewModel(this.repository) {
    _init();
  }

  Map<String, bool> get reminderStates => _reminderStates;
  List<PuasaType> get fastingTypes => repository.getFastingTypes();

  Future<void> _init() async {
    await _notificationService.init();
    await _loadSettings();
  }

  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    for (String key in _reminderStates.keys) {
      _reminderStates[key] = prefs.getBool('puasa_reminder_$key') ?? false;
    }
    notifyListeners();
  }

  Future<void> toggleReminder(String id, bool val) async {
    _reminderStates[id] = val;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('puasa_reminder_$id', val);

    if (val) {
      await _notificationService.requestPermissions();
      await _scheduleFastingNotification(id);
    } else {
      await _cancelFastingNotification(id);
    }
  }

  Future<void> _scheduleFastingNotification(String id) async {
    if (id == 'senin_kamis') {
      // Schedule Senin (weekday = 1)
      await _notificationService.scheduleWeeklyReminder(
        id: 1001,
        title: 'Pengingat Puasa Sunnah',
        body: 'Besok hari Senin. Jangan lupa mempersiapkan diri untuk berpuasa Senin besok ya!',
        dayOfWeek: 7, // Sunday evening/night reminder (weekday 7 is Sunday)
      );
      // Schedule Kamis (weekday = 4)
      await _notificationService.scheduleWeeklyReminder(
        id: 1002,
        title: 'Pengingat Puasa Sunnah',
        body: 'Besok hari Kamis. Jangan lupa mempersiapkan diri untuk berpuasa Kamis besok ya!',
        dayOfWeek: 3, // Wednesday evening/night reminder (weekday 3 is Wednesday)
      );
    } else {
      final dates = repository.getFastingDates()[id] ?? [];
      final now = DateTime.now();
      int baseId = _getBaseNotificationId(id);

      for (int i = 0; i < dates.length; i++) {
        final date = dates[i];
        // Remind at 18:00 (6 PM) on the day before the fast
        final reminderDateTime = DateTime(date.year, date.month, date.day - 1, 18, 0);

        if (reminderDateTime.isAfter(now)) {
          String fastingName = _getFastingName(id);
          await _notificationService.scheduleDateReminder(
            id: baseId + i,
            title: 'Pengingat Puasa $fastingName',
            body: 'Besok adalah hari pelaksanaan Puasa Sunnah $fastingName. Jangan lupa sahur!',
            date: reminderDateTime,
          );
        }
      }
    }
  }

  Future<void> _cancelFastingNotification(String id) async {
    if (id == 'senin_kamis') {
      await _notificationService.cancelReminder(1001);
      await _notificationService.cancelReminder(1002);
    } else {
      final dates = repository.getFastingDates()[id] ?? [];
      int baseId = _getBaseNotificationId(id);
      for (int i = 0; i < dates.length; i++) {
        await _notificationService.cancelReminder(baseId + i);
      }
    }
  }

  int _getBaseNotificationId(String id) {
    switch (id) {
      case 'ayyamul_bidh':
        return 2000;
      case 'arafah':
        return 3000;
      case 'asyura':
        return 4000;
      case 'syawal':
        return 5000;
      default:
        return 9000;
    }
  }

  String _getFastingName(String id) {
    switch (id) {
      case 'ayyamul_bidh':
        return 'Ayyamul Bidh';
      case 'arafah':
        return 'Arafah';
      case 'asyura':
        return 'Asyura';
      case 'syawal':
        return 'Syawal';
      default:
        return 'Sunnah';
    }
  }
}
