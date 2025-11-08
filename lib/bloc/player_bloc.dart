import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:audioplayers/audioplayers.dart' as ap;
import '../models/song.dart';
import '../models/player_enums.dart' as enums;
import '../services/audio_service.dart';
import '../services/player_service.dart';
import 'player_event.dart';
import 'player_state.dart' as bloc_state;

class PlayerBloc extends Bloc<PlayerEvent, bloc_state.PlayerState> {
  final AudioService _audioService = AudioService();
  final PlayerService _playerService = PlayerService();
  
  StreamSubscription? _positionSubscription;
  StreamSubscription? _playerStateSubscription;
  StreamSubscription? _durationSubscription;

  PlayerBloc() : super(const bloc_state.PlayerState()) {
    on<LoadSongs>(_onLoadSongs);
    on<PlaySong>(_onPlaySong);
    on<PlaySongAtIndex>(_onPlaySongAtIndex);
    on<Pause>(_onPause);
    on<Resume>(_onResume);
    on<Seek>(_onSeek);
    on<PlayNext>(_onPlayNext);
    on<PlayPrevious>(_onPlayPrevious);
    on<ToggleLoopMode>(_onToggleLoopMode);
    on<UpdatePosition>(_onUpdatePosition);
    on<UpdatePlayerStatus>(_onUpdatePlayerStatus);
    on<UpdateDuration>(_onUpdateDuration);

    _initializeListeners();
  }

  void _initializeListeners() {
    // 监听播放位置
    _positionSubscription = _playerService.audioPlayer.onPositionChanged.listen((position) {
      add(UpdatePosition(position));
    });

    // 监听播放状态
    _playerStateSubscription = _playerService.audioPlayer.onPlayerStateChanged.listen((playerState) {
      if (playerState == ap.PlayerState.playing) {
        add(const UpdatePlayerStatus(enums.PlayerStatus.playing));
      } else if (playerState == ap.PlayerState.completed) {
        add(const UpdatePlayerStatus(enums.PlayerStatus.completed));
        // 自动播放下一首
        add(const PlayNext());
      } else if (playerState == ap.PlayerState.paused) {
        add(const UpdatePlayerStatus(enums.PlayerStatus.paused));
      } else if (playerState == ap.PlayerState.stopped) {
        add(const UpdatePlayerStatus(enums.PlayerStatus.stopped));
      }
    });

    // 监听时长
    _durationSubscription = _playerService.audioPlayer.onDurationChanged.listen((duration) {
      add(UpdateDuration(duration));
    });
  }

  Future<void> _onLoadSongs(LoadSongs event, Emitter<bloc_state.PlayerState> emit) async {
    emit(state.copyWith(isLoading: true));

    try {
      // 请求权限
      final hasPermission = await _audioService.requestStoragePermission();
      if (!hasPermission) {
        emit(state.copyWith(
          isLoading: false,
          errorMessage: '没有存储权限',
        ));
        return;
      }

      // 扫描音乐
      final songs = await _audioService.scanLocalMusic();
      
      emit(state.copyWith(
        allSongs: songs,
        currentPlaylist: songs,
        isLoading: false,
        errorMessage: songs.isEmpty ? '未找到音乐文件' : null,
      ));
    } catch (e) {
      emit(state.copyWith(
        isLoading: false,
        errorMessage: '加载歌曲失败: $e',
      ));
    }
  }

  Future<void> _onPlaySong(PlaySong event, Emitter<bloc_state.PlayerState> emit) async {
    try {
      final index = state.currentPlaylist.indexOf(event.song);
      if (index == -1) return;

      emit(state.copyWith(
        currentSong: event.song,
        currentIndex: index,
        status: enums.PlayerStatus.loading,
      ));

      await _playerService.playSong(event.song);
    } catch (e) {
      emit(state.copyWith(
        status: enums.PlayerStatus.stopped,
        errorMessage: '播放失败: $e',
      ));
    }
  }

  Future<void> _onPlaySongAtIndex(PlaySongAtIndex event, Emitter<bloc_state.PlayerState> emit) async {
    if (event.index < 0 || event.index >= state.currentPlaylist.length) {
      return;
    }

    final song = state.currentPlaylist[event.index];
    add(PlaySong(song));
  }

  Future<void> _onPause(Pause event, Emitter<bloc_state.PlayerState> emit) async {
    await _playerService.pause();
  }

  Future<void> _onResume(Resume event, Emitter<bloc_state.PlayerState> emit) async {
    await _playerService.resume();
  }

  Future<void> _onSeek(Seek event, Emitter<bloc_state.PlayerState> emit) async {
    await _playerService.seek(event.position);
    emit(state.copyWith(position: event.position));
  }

  Future<void> _onPlayNext(PlayNext event, Emitter<bloc_state.PlayerState> emit) async {
    if (state.currentPlaylist.isEmpty) return;

    int nextIndex;
    
    switch (state.loopMode) {
      case enums.LoopMode.one:
        // 单曲循环：重新播放当前歌曲
        nextIndex = state.currentIndex;
        break;
      case enums.LoopMode.shuffle:
        // 随机播放：随机选择一首
        nextIndex = (DateTime.now().millisecondsSinceEpoch % state.currentPlaylist.length).toInt();
        break;
      case enums.LoopMode.all:
      default:
        // 列表循环：播放下一首
        nextIndex = (state.currentIndex + 1) % state.currentPlaylist.length;
        break;
    }

    add(PlaySongAtIndex(nextIndex));
  }

  Future<void> _onPlayPrevious(PlayPrevious event, Emitter<bloc_state.PlayerState> emit) async {
    if (state.currentPlaylist.isEmpty) return;

    int previousIndex;
    
    switch (state.loopMode) {
      case enums.LoopMode.one:
        // 单曲循环：重新播放当前歌曲
        previousIndex = state.currentIndex;
        break;
      case enums.LoopMode.shuffle:
        // 随机播放：随机选择一首
        previousIndex = (DateTime.now().millisecondsSinceEpoch % state.currentPlaylist.length).toInt();
        break;
      case enums.LoopMode.all:
      default:
        // 列表循环：播放上一首
        previousIndex = (state.currentIndex - 1 + state.currentPlaylist.length) % state.currentPlaylist.length;
        break;
    }

    add(PlaySongAtIndex(previousIndex));
  }

  Future<void> _onToggleLoopMode(ToggleLoopMode event, Emitter<bloc_state.PlayerState> emit) async {
    final enums.LoopMode newMode = switch (state.loopMode) {
      enums.LoopMode.all => enums.LoopMode.one,
      enums.LoopMode.one => enums.LoopMode.shuffle,
      enums.LoopMode.shuffle => enums.LoopMode.all,
    };

    emit(state.copyWith(loopMode: newMode));
  }

  void _onUpdatePosition(UpdatePosition event, Emitter<bloc_state.PlayerState> emit) {
    emit(state.copyWith(position: event.position));
  }

  void _onUpdatePlayerStatus(UpdatePlayerStatus event, Emitter<bloc_state.PlayerState> emit) {
    emit(state.copyWith(status: event.status));
  }

  void _onUpdateDuration(UpdateDuration event, Emitter<bloc_state.PlayerState> emit) {
    emit(state.copyWith(duration: event.duration));
  }

  @override
  Future<void> close() {
    _positionSubscription?.cancel();
    _playerStateSubscription?.cancel();
    _durationSubscription?.cancel();
    _playerService.dispose();
    return super.close();
  }
}
