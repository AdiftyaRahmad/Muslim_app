import 'package:flutter/foundation.dart';
import '../model/shalat_schedule_response.dart';
import '../model/kota_model.dart';
import '../repository/shalat_repository.dart';

class ShalatViewModel extends ChangeNotifier {
  final ShalatRepository _repo;
  ShalatViewModel(this._repo);

  bool _isLoading = false;
  String? _error;
  List<ShalatDaySchedule> _schedules = [];
  List<Kota> _kota = [];
  bool _isLoadingKota = false;

  bool get isLoading => _isLoading;
  String? get error => _error;
  List<ShalatDaySchedule> get schedules => _schedules;
  List<Kota> get kotaList => _kota;
  bool get isLoadingKota => _isLoadingKota;

  Future<void> fetchMonthlySchedule({
    required int cityId,
    required int year,
    required int month,
  }) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final res = await _repo.getMonthlySchedule(
        cityId: cityId,
        year: year,
        month: month,
      );
      _schedules = res.schedules;
    } catch (e) {
      _error = e.toString();
      _schedules = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchCities() async {
    if (_kota.isNotEmpty) return;
    _isLoadingKota = true;
    notifyListeners();

    try {
      _kota = await _repo.getCities();
    } catch (_) {
      _kota = [];
    } finally {
      _isLoadingKota = false;
      notifyListeners();
    }
  }
}