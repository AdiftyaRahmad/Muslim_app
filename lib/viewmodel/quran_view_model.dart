import 'package:flutter/material.dart';

import '../model/surat_model.dart';
import '../repository/quran_repository.dart';

class QuranViewModel extends ChangeNotifier {
  final QuranRepository repository;

  QuranViewModel(this.repository);

  List<Surat> suratList = [];
  bool isLoading = false;
  String? errorMessage;

  Future<void> getAllSurat() async {
    print('QuranViewModel: getAllSurat called');
    try {
      isLoading = true;
      errorMessage = null;
      notifyListeners();
      print('QuranViewModel: Set loading to true');

      suratList = await repository.fetchAllSurat();
      print('QuranViewModel: Fetched ${suratList.length} surat');
    } catch (e) {
      errorMessage = e.toString();
      print('QuranViewModel: Error: $errorMessage');
    }

    isLoading = false;
    notifyListeners();
    print('QuranViewModel: Set loading to false, notifying listeners');
  }
}
