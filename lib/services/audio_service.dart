import 'dart:io';
import 'package:flutter_media_metadata/flutter_media_metadata.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import '../models/song.dart';

class AudioService {
  static final AudioService _instance = AudioService._internal();
  factory AudioService() => _instance;
  AudioService._internal();

  final List<String> _supportedFormats = ['.mp3', '.flac', '.wav', '.m4a'];

  /// 请求存储权限
  Future<bool> requestStoragePermission() async {
    if (Platform.isAndroid) {
      final status = await Permission.storage.request();
      if (status.isGranted) {
        return true;
      }
      
      // Android 13+ 需要特殊权限
      if (await Permission.audio.isDenied) {
        final audioStatus = await Permission.audio.request();
        return audioStatus.isGranted;
      }
      
      return status.isGranted;
    } else if (Platform.isIOS) {
      final status = await Permission.mediaLibrary.request();
      return status.isGranted;
    }
    
    // Windows 默认允许
    return true;
  }

  /// 扫描本地音乐文件
  Future<List<Song>> scanLocalMusic() async {
    List<Song> songs = [];
    
    try {
      List<Directory> musicDirectories = await _getMusicDirectories();
      
      for (Directory directory in musicDirectories) {
        if (await directory.exists()) {
          await _scanDirectory(directory, songs);
        }
      }
    } catch (e) {
      print('Error scanning music: $e');
    }
    
    return songs;
  }

  /// 获取音乐目录
  Future<List<Directory>> _getMusicDirectories() async {
    List<Directory> directories = [];
    
    if (Platform.isWindows) {
      // Windows: 扫描常见音乐目录
      final userProfile = Platform.environment['USERPROFILE'];
      if (userProfile != null) {
        directories.add(Directory('$userProfile\\Music'));
        directories.add(Directory('$userProfile\\Downloads'));
      }
    } else if (Platform.isAndroid) {
      // Android: 扫描外部存储
      final externalDir = await getExternalStorageDirectory();
      if (externalDir != null) {
        directories.add(Directory('/storage/emulated/0/Music'));
        directories.add(Directory('/storage/emulated/0/Download'));
      }
    } else if (Platform.isIOS) {
      // iOS: 使用应用文档目录
      final docDir = await getApplicationDocumentsDirectory();
      directories.add(docDir);
    }
    
    return directories;
  }

  /// 递归扫描目录
  Future<void> _scanDirectory(Directory directory, List<Song> songs) async {
    try {
      await for (FileSystemEntity entity in directory.list(recursive: true, followLinks: false)) {
        if (entity is File) {
          final extension = _getFileExtension(entity.path);
          if (_supportedFormats.contains(extension.toLowerCase())) {
            final song = await _createSongFromFile(entity);
            if (song != null) {
              songs.add(song);
            }
          }
        }
      }
    } catch (e) {
      print('Error scanning directory ${directory.path}: $e');
    }
  }

  /// 从文件创建 Song 对象
  Future<Song?> _createSongFromFile(File file) async {
    try {
      final metadata = await MetadataRetriever.fromFile(file);
      
      final fileName = _getFileName(file.path);
      final title = metadata.trackName?.isNotEmpty == true 
          ? metadata.trackName! 
          : fileName;
      final artist = metadata.trackArtistNames?.isNotEmpty == true 
          ? metadata.trackArtistNames!.join(', ') 
          : '未知艺术家';
      final album = metadata.albumName?.isNotEmpty == true 
          ? metadata.albumName! 
          : '未知专辑';
      final duration = metadata.trackDuration is Duration 
          ? metadata.trackDuration as Duration
          : Duration.zero;
      
      return Song(
        id: file.path,
        title: title,
        artist: artist,
        album: album,
        albumArtPath: null, // TODO: 保存专辑封面到临时文件
        duration: duration,
        filePath: file.path,
      );
    } catch (e) {
      print('Error reading metadata for ${file.path}: $e');
      
      // 如果元数据读取失败，使用文件名
      final fileName = _getFileName(file.path);
      return Song(
        id: file.path,
        title: fileName,
        artist: '未知艺术家',
        album: '未知专辑',
        albumArtPath: null,
        duration: Duration.zero,
        filePath: file.path,
      );
    }
  }

  String _getFileExtension(String path) {
    final lastDot = path.lastIndexOf('.');
    return lastDot != -1 ? path.substring(lastDot) : '';
  }

  String _getFileName(String path) {
    final lastSlash = path.lastIndexOf(Platform.pathSeparator);
    final lastDot = path.lastIndexOf('.');
    
    if (lastSlash != -1 && lastDot != -1 && lastDot > lastSlash) {
      return path.substring(lastSlash + 1, lastDot);
    }
    
    return path.substring(lastSlash + 1);
  }
}
