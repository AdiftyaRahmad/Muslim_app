import 'package:flutter/material.dart';
import '../model/ramadhan_models.dart';
import '../repository/ramadhan_repository.dart';

class RamadhanViewModel extends ChangeNotifier {
  final RamadhanRepository repository;

  RamadhanViewModel(this.repository);

  List<RamadhanDay> days = [];
  List<CeramahNote> ceramahList = [];
  List<InfaqRecord> infaqList = [];
  bool isLoading = false;

  double get totalInfaq {
    return infaqList.fold(0.0, (sum, item) => sum + item.amount);
  }

  Future<void> loadData() async {
    isLoading = true;
    notifyListeners();

    days = await repository.getRamadhanDays();
    ceramahList = await repository.getCeramahNotes();
    infaqList = await repository.getInfaqRecords();

    isLoading = false;
    notifyListeners();
  }

  Future<void> togglePrayer(int dayNumber, String prayerName) async {
    final dayIndex = days.indexWhere((element) => element.dayNumber == dayNumber);
    if (dayIndex != -1) {
      final day = days[dayIndex];
      switch (prayerName.toLowerCase()) {
        case 'subuh':
          day.subuh = !day.subuh;
          break;
        case 'dzuhur':
          day.dzuhur = !day.dzuhur;
          break;
        case 'ashar':
          day.ashar = !day.ashar;
          break;
        case 'maghrib':
          day.maghrib = !day.maghrib;
          break;
        case 'isya':
          day.isya = !day.isya;
          break;
        case 'tarawih':
          day.tarawih = !day.tarawih;
          break;
      }
      notifyListeners();
      await repository.saveRamadhanDays(days);
    }
  }

  Future<void> addCeramahNote(String title, String speaker, String notes) async {
    final newNote = CeramahNote(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      date: _formatCurrentDate(),
      title: title,
      speaker: speaker,
      notes: notes,
    );
    ceramahList.insert(0, newNote);
    notifyListeners();
    await repository.saveCeramahNotes(ceramahList);
  }

  Future<void> updateCeramahNote(String id, String title, String speaker, String notes) async {
    final index = ceramahList.indexWhere((element) => element.id == id);
    if (index != -1) {
      final oldNote = ceramahList[index];
      ceramahList[index] = CeramahNote(
        id: id,
        date: oldNote.date,
        title: title,
        speaker: speaker,
        notes: notes,
      );
      notifyListeners();
      await repository.saveCeramahNotes(ceramahList);
    }
  }

  Future<void> deleteCeramahNote(String id) async {
    ceramahList.removeWhere((element) => element.id == id);
    notifyListeners();
    await repository.saveCeramahNotes(ceramahList);
  }

  Future<void> addInfaqRecord(double amount, String description) async {
    final newRecord = InfaqRecord(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      date: _formatCurrentDate(),
      amount: amount,
      description: description,
    );
    infaqList.insert(0, newRecord);
    notifyListeners();
    await repository.saveInfaqRecords(infaqList);
  }

  Future<void> deleteInfaqRecord(String id) async {
    infaqList.removeWhere((element) => element.id == id);
    notifyListeners();
    await repository.saveInfaqRecords(infaqList);
  }

  String _formatCurrentDate() {
    final now = DateTime.now();
    final months = [
      'Januari', 'Februari', 'Maret', 'April', 'Mei', 'Juni',
      'Juli', 'Agustus', 'September', 'Oktober', 'November', 'Desember'
    ];
    return '${now.day} ${months[now.month - 1]} ${now.year}';
  }
}
