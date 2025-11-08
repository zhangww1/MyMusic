import 'package:equatable/equatable.dart';
import '../models/song.dart';
import '../models/player_enums.dart';

abstract class PlayerEvent extends Equatable {
  const PlayerEvent();

  @override
  List<Object?> get props => [];
}

/// 加载歌曲
class LoadSongs extends PlayerEvent {
  const LoadSongs();
}

/// 播放指定歌曲
class PlaySong extends PlayerEvent {
  final Song song;

  const PlaySong(this.song);

  @override
  List<Object?> get props => [song];
}

/// 通过索引播放歌曲
class PlaySongAtIndex extends PlayerEvent {
  final int index;

  const PlaySongAtIndex(this.index);

  @override
  List<Object?> get props => [index];
}

/// 暂停
class Pause extends PlayerEvent {
  const Pause();
}

/// 恢复播放
class Resume extends PlayerEvent {
  const Resume();
}

/// 定位
class Seek extends PlayerEvent {
  final Duration position;

  const Seek(this.position);

  @override
  List<Object?> get props => [position];
}

/// 下一首
class PlayNext extends PlayerEvent {
  const PlayNext();
}

/// 上一首
class PlayPrevious extends PlayerEvent {
  const PlayPrevious();
}

/// 切换循环模式
class ToggleLoopMode extends PlayerEvent {
  const ToggleLoopMode();
}

/// 更新播放位置
class UpdatePosition extends PlayerEvent {
  final Duration position;

  const UpdatePosition(this.position);

  @override
  List<Object?> get props => [position];
}

/// 更新播放状态
class UpdatePlayerStatus extends PlayerEvent {
  final PlayerStatus status;

  const UpdatePlayerStatus(this.status);

  @override
  List<Object?> get props => [status];
}

/// 更新时长
class UpdateDuration extends PlayerEvent {
  final Duration duration;

  const UpdateDuration(this.duration);

  @override
  List<Object?> get props => [duration];
}
