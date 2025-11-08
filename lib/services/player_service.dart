import 'package:audioplayers/audioplayers.dart';
import '../models/song.dart';

class PlayerService {
  static final PlayerService _instance = PlayerService._internal();
  factory PlayerService() => _instance;
  PlayerService._internal();

  final AudioPlayer _audioPlayer = AudioPlayer();

  AudioPlayer get audioPlayer => _audioPlayer;

  /// 播放歌曲
  Future<void> playSong(Song song) async {
    try {
      await _audioPlayer.stop();
      await _audioPlayer.play(DeviceFileSource(song.filePath));
    } catch (e) {
      print('Error playing song: $e');
      rethrow;
    }
  }

  /// 暂停
  Future<void> pause() async {
    await _audioPlayer.pause();
  }

  /// 恢复播放
  Future<void> resume() async {
    await _audioPlayer.resume();
  }

  /// 停止
  Future<void> stop() async {
    await _audioPlayer.stop();
  }

  /// 定位到指定位置
  Future<void> seek(Duration position) async {
    await _audioPlayer.seek(position);
  }

  /// 释放资源
  void dispose() {
    _audioPlayer.dispose();
  }
}
