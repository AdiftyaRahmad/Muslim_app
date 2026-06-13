import 'package:flutter/material.dart';

import '../model/ayat_model.dart';
import '../repository/surat_detail_repository.dart';

class SuratDetailViewModel extends ChangeNotifier {
  final SuratDetailRepository repository;

  SuratDetailViewModel(this.repository);

  List<Ayat> ayatList = [];
  bool isLoading = false;
  String? errorMessage;

  Future<void> getAyat(int nomor) async {
    try {
      isLoading = true;
      errorMessage = null;
      notifyListeners();

      ayatList = await repository.fetchAyat(nomor);
    } catch (e) {
      errorMessage = e.toString();
    }

    isLoading = false;
    notifyListeners();
  }
}
