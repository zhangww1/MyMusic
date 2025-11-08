import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/player_bloc.dart';
import '../bloc/player_event.dart';
import '../bloc/player_state.dart';
import '../models/player_enums.dart';
import '../widgets/rotating_album_cover.dart';
import 'playlist_sheet.dart';

class PlayerScreen extends StatelessWidget {
  const PlayerScreen({super.key});

  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final seconds = twoDigits(duration.inSeconds.remainder(60));
    return '$minutes:$seconds';
  }

  IconData _getLoopModeIcon(LoopMode loopMode) {
    switch (loopMode) {
      case LoopMode.all:
        return Icons.repeat;
      case LoopMode.one:
        return Icons.repeat_one;
      case LoopMode.shuffle:
        return Icons.shuffle;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: BlocBuilder<PlayerBloc, PlayerState>(
        builder: (context, state) {
          final currentSong = state.currentSong;

          if (currentSong == null) {
            return const Center(
              child: Text('未选择歌曲'),
            );
          }

          return Column(
            children: [
              // 歌曲信息
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32.0),
                child: Column(
                  children: [
                    Text(
                      currentSong.title,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      currentSong.artist,
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey[600],
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 40),

              // 专辑封面
              RotatingAlbumCover(
                albumArtPath: currentSong.albumArtPath,
                isPlaying: state.status == PlayerStatus.playing,
              ),

              const SizedBox(height: 40),

              // 歌词区域占位
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32.0),
                child: Text(
                  '暂无歌词',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[400],
                  ),
                ),
              ),

              const Spacer(),

              // 进度条
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32.0),
                child: Column(
                  children: [
                    SliderTheme(
                      data: SliderTheme.of(context).copyWith(
                        trackHeight: 2,
                        thumbShape: const RoundSliderThumbShape(
                          enabledThumbRadius: 6,
                        ),
                        overlayShape: const RoundSliderOverlayShape(
                          overlayRadius: 12,
                        ),
                      ),
                      child: Slider(
                        value: state.position.inMilliseconds.toDouble(),
                        max: state.duration.inMilliseconds.toDouble() > 0
                            ? state.duration.inMilliseconds.toDouble()
                            : 1.0,
                        onChanged: (value) {
                          context.read<PlayerBloc>().add(
                                Seek(Duration(milliseconds: value.toInt())),
                              );
                        },
                        activeColor: Colors.red,
                        inactiveColor: Colors.grey[300],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            _formatDuration(state.position),
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey[600],
                            ),
                          ),
                          Text(
                            _formatDuration(state.duration),
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // 控制按钮
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    // 循环模式按钮
                    IconButton(
                      icon: Icon(_getLoopModeIcon(state.loopMode)),
                      iconSize: 28,
                      color: Colors.grey[700],
                      onPressed: () {
                        context.read<PlayerBloc>().add(const ToggleLoopMode());
                      },
                    ),

                    // 上一首
                    IconButton(
                      icon: const Icon(Icons.skip_previous),
                      iconSize: 40,
                      color: Colors.black,
                      onPressed: () {
                        context.read<PlayerBloc>().add(const PlayPrevious());
                      },
                    ),

                    // 播放/暂停
                    Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.red,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.red.withOpacity(0.3),
                            blurRadius: 10,
                            spreadRadius: 2,
                          ),
                        ],
                      ),
                      child: IconButton(
                        icon: Icon(
                          state.status == PlayerStatus.playing
                              ? Icons.pause
                              : Icons.play_arrow,
                        ),
                        iconSize: 40,
                        color: Colors.white,
                        onPressed: () {
                          if (state.status == PlayerStatus.playing) {
                            context.read<PlayerBloc>().add(const Pause());
                          } else {
                            context.read<PlayerBloc>().add(const Resume());
                          }
                        },
                      ),
                    ),

                    // 下一首
                    IconButton(
                      icon: const Icon(Icons.skip_next),
                      iconSize: 40,
                      color: Colors.black,
                      onPressed: () {
                        context.read<PlayerBloc>().add(const PlayNext());
                      },
                    ),

                    // 播放列表
                    IconButton(
                      icon: const Icon(Icons.queue_music),
                      iconSize: 28,
                      color: Colors.grey[700],
                      onPressed: () {
                        showModalBottomSheet(
                          context: context,
                          backgroundColor: Colors.transparent,
                          isScrollControlled: true,
                          builder: (context) => const PlaylistSheet(),
                        );
                      },
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 40),
            ],
          );
        },
      ),
    );
  }
}
