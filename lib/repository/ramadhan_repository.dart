import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../model/ramadhan_models.dart';

class RamadhanRepository {
  static const String _keyDays = 'ramadhan_days';
  static const String _keyCeramah = 'ramadhan_ceramah';
  static const String _keyInfaq = 'ramadhan_infaq';

  Future<List<RamadhanDay>> getRamadhanDays() async {
    final prefs = await SharedPreferences.getInstance();
    final String? data = prefs.getString(_keyDays);
    if (data == null) {
      // Inisialisasi 30 hari pertama kalinya
      return List.generate(30, (index) => RamadhanDay(dayNumber: index + 1));
    }
    try {
      final List decoded = json.decode(data);
      return decoded.map((e) => RamadhanDay.fromJson(e)).toList();
    } catch (_) {
      return List.generate(30, (index) => RamadhanDay(dayNumber: index + 1));
    }
  }

  Future<void> saveRamadhanDays(List<RamadhanDay> days) async {
    final prefs = await SharedPreferences.getInstance();
    final String encoded = json.encode(days.map((e) => e.toJson()).toList());
    await prefs.setString(_keyDays, encoded);
  }

  Future<List<CeramahNote>> getCeramahNotes() async {
    final prefs = await SharedPreferences.getInstance();
    final String? data = prefs.getString(_keyCeramah);
    if (data == null) return [];
    try {
      final List decoded = json.decode(data);
      return decoded.map((e) => CeramahNote.fromJson(e)).toList();
    } catch (_) {
      return [];
    }
  }

  Future<void> saveCeramahNotes(List<CeramahNote> notes) async {
    final prefs = await SharedPreferences.getInstance();
    final String encoded = json.encode(notes.map((e) => e.toJson()).toList());
    await prefs.setString(_keyCeramah, encoded);
  }

  Future<List<InfaqRecord>> getInfaqRecords() async {
    final prefs = await SharedPreferences.getInstance();
    final String? data = prefs.getString(_keyInfaq);
    if (data == null) return [];
    try {
      final List decoded = json.decode(data);
      return decoded.map((e) => InfaqRecord.fromJson(e)).toList();
    } catch (_) {
      return [];
    }
  }

  Future<void> saveInfaqRecords(List<InfaqRecord> records) async {
    final prefs = await SharedPreferences.getInstance();
    final String encoded = json.encode(records.map((e) => e.toJson()).toList());
    await prefs.setString(_keyInfaq, encoded);
  }
}
