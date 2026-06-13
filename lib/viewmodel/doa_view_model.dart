import 'package:flutter/material.dart';

import '../model/doa_model.dart';
import '../repository/doa_repository.dart';

class DoaViewModel extends ChangeNotifier {
  final DoaRepository repository;

  DoaViewModel(this.repository);

  List<Doa> _doaList = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<Doa> get doaList => _doaList;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> getAllDoa() async {
    print('DoaViewModel: getAllDoa called');
    try {
      _isLoading = true;
      _errorMessage = null;
      notifyListeners();
      print('DoaViewModel: Set loading to true');

      _doaList = await repository.fetchDoa();
      print('DoaViewModel: Fetched ${_doaList.length} items');
    } catch (e) {
      _errorMessage = e.toString();
      _doaList = [];
      print('DoaViewModel: Error: $_errorMessage');
    } finally {
      _isLoading = false;
      notifyListeners();
      print('DoaViewModel: Set loading to false, notifying listeners');
    }
  }
}
