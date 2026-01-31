import 'package:just_audio/just_audio.dart';

/// Service dasar untuk memutar audio.
class AudioPlayerService {
  final AudioPlayer _player = AudioPlayer();

  /// Putar audio dari URL
  Future<void> play(String url) async {
    try {
      await _player.setUrl(url);
      await _player.play();
    } catch (e) {
      print("Audio play error: $e");
    }
  }

  /// Pause audio
  Future<void> pause() async => _player.pause();

  /// Resume audio
  Future<void> resume() async => _player.play();

  /// Stop audio
  Future<void> stop() async => _player.stop();

  /// Cek status apakah audio sedang diputar
  bool get isPlaying => _player.playing;

  /// Dispose player
  Future<void> dispose() async => await _player.dispose();
}
