import 'package:equatable/equatable.dart';
import '../models/song.dart';
import '../models/player_enums.dart';

class PlayerState extends Equatable {
  final List<Song> allSongs;
  final List<Song> currentPlaylist;
  final Song? currentSong;
  final int currentIndex;
  final Duration position;
  final Duration duration;
  final PlayerStatus status;
  final LoopMode loopMode;
  final bool isLoading;
  final String? errorMessage;

  const PlayerState({
    this.allSongs = const [],
    this.currentPlaylist = const [],
    this.currentSong,
    this.currentIndex = 0,
    this.position = Duration.zero,
    this.duration = Duration.zero,
    this.status = PlayerStatus.stopped,
    this.loopMode = LoopMode.all,
    this.isLoading = false,
    this.errorMessage,
  });

  @override
  List<Object?> get props => [
        allSongs,
        currentPlaylist,
        currentSong,
        currentIndex,
        position,
        duration,
        status,
        loopMode,
        isLoading,
        errorMessage,
      ];

  PlayerState copyWith({
    List<Song>? allSongs,
    List<Song>? currentPlaylist,
    Song? currentSong,
    int? currentIndex,
    Duration? position,
    Duration? duration,
    PlayerStatus? status,
    LoopMode? loopMode,
    bool? isLoading,
    String? errorMessage,
  }) {
    return PlayerState(
      allSongs: allSongs ?? this.allSongs,
      currentPlaylist: currentPlaylist ?? this.currentPlaylist,
      currentSong: currentSong ?? this.currentSong,
      currentIndex: currentIndex ?? this.currentIndex,
      position: position ?? this.position,
      duration: duration ?? this.duration,
      status: status ?? this.status,
      loopMode: loopMode ?? this.loopMode,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  PlayerState clearError() {
    return copyWith(errorMessage: null);
  }
}
