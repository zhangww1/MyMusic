import 'package:equatable/equatable.dart';

class Song extends Equatable {
  final String id;
  final String title;
  final String artist;
  final String album;
  final String? albumArtPath;
  final Duration duration;
  final String filePath;

  const Song({
    required this.id,
    required this.title,
    required this.artist,
    required this.album,
    this.albumArtPath,
    required this.duration,
    required this.filePath,
  });

  @override
  List<Object?> get props => [id, title, artist, album, albumArtPath, duration, filePath];

  Song copyWith({
    String? id,
    String? title,
    String? artist,
    String? album,
    String? albumArtPath,
    Duration? duration,
    String? filePath,
  }) {
    return Song(
      id: id ?? this.id,
      title: title ?? this.title,
      artist: artist ?? this.artist,
      album: album ?? this.album,
      albumArtPath: albumArtPath ?? this.albumArtPath,
      duration: duration ?? this.duration,
      filePath: filePath ?? this.filePath,
    );
  }
}
