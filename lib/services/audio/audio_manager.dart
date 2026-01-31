import 'package:flutter/material.dart';
import 'audio_player_service.dart';

/// Manager untuk mengatur audio secara global
class AudioManager extends ChangeNotifier {
  final AudioPlayerService _audioService = AudioPlayerService();

  int? _currentAyat;

  int? get currentAyat => _currentAyat;

  /// Toggle play/pause untuk ayat tertentu
  Future<void> toggleAudio(String url, int ayatNumber) async {
    if (_currentAyat == ayatNumber) {
      await _audioService.stop();
      _currentAyat = null;
    } else {
      await _audioService.play(url);
      _currentAyat = ayatNumber;
    }
    notifyListeners();
  }

  /// Hentikan audio secara manual
  Future<void> stopAudio() async {
    await _audioService.stop();
    _currentAyat = null;
    notifyListeners();
  }

  /// Dispose audio service
  Future<void> disposeAudio() async {
    await _audioService.dispose();
  }
}
