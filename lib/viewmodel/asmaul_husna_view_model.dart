import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:audioplayers/audioplayers.dart';
import '../model/asmaul_husna_model.dart';

class AsmaulHusnaViewModel extends ChangeNotifier {
  final AudioPlayer _audioPlayer = AudioPlayer();
  final List<AsmaulHusna> _list = AsmaulHusna.list;
  Set<int> _favorites = {};
  int? _playingIndex;
  PlayerState _playerState = PlayerState.stopped;

  AsmaulHusnaViewModel() {
    _loadFavorites();
    _audioPlayer.onPlayerStateChanged.listen((state) {
      _playerState = state;
      if (state == PlayerState.completed || state == PlayerState.stopped) {
        _playingIndex = null;
      }
      notifyListeners();
    });
  }

  List<AsmaulHusna> get list => _list;
  Set<int> get favorites => _favorites;
  int? get playingIndex => _playingIndex;
  PlayerState get playerState => _playerState;
  bool get isPlaying => _playerState == PlayerState.playing;

  Future<void> _loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final favList = prefs.getStringList('favorite_asmaul_husna') ?? [];
    _favorites = favList.map((e) => int.parse(e)).toSet();
    notifyListeners();
  }

  Future<void> toggleFavorite(int index) async {
    if (_favorites.contains(index)) {
      _favorites.remove(index);
    } else {
      _favorites.add(index);
    }
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
      'favorite_asmaul_husna',
      _favorites.map((e) => e.toString()).toList(),
    );
  }

  bool isFavorite(int index) => _favorites.contains(index);

  Future<void> playAudio(int index, String url) async {
    try {
      if (_playingIndex == index && _playerState == PlayerState.playing) {
        await _audioPlayer.pause();
      } else if (_playingIndex == index && _playerState == PlayerState.paused) {
        await _audioPlayer.resume();
      } else {
        await _audioPlayer.stop();
        _playingIndex = index;
        notifyListeners();
        await _audioPlayer.play(UrlSource(url));
      }
    } catch (e) {
      debugPrint("Error playing audio: $e");
      _playingIndex = null;
      notifyListeners();
    }
  }

  Future<void> stopAudio() async {
    await _audioPlayer.stop();
    _playingIndex = null;
    notifyListeners();
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }
}
