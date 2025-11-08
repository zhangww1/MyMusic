# Melody Box - 本地音乐播放器

一个跨平台的本地音乐播放器，支持 Windows, Android 和 iOS。

## 功能特性

- ✅ 自动扫描本地音乐文件（支持 .mp3, .flac, .wav, .m4a）
- ✅ 读取音乐元数据（标题、艺术家、专辑、封面）
- ✅ 完整的播放控制（播放/暂停、上一首/下一首、进度条）
- ✅ 三种播放模式（列表循环、单曲循环、随机播放）
- ✅ 精美的播放界面（带旋转专辑封面动画）
- ✅ 播放列表管理
- ✅ 后台播放支持（移动端）

## 技术栈

- Flutter 3.x
- State Management: flutter_bloc
- Audio: just_audio + audio_service
- Permissions: permission_handler
- Metadata: flutter_media_metadata

## 项目结构

```
lib/
├── models/           # 数据模型
│   ├── song.dart
│   └── player_enums.dart
├── services/         # 业务服务
│   ├── audio_service.dart
│   └── player_service.dart
├── bloc/             # 状态管理
│   ├── player_bloc.dart
│   ├── player_event.dart
│   └── player_state.dart
├── screens/          # 页面
│   ├── home_screen.dart
│   ├── player_screen.dart
│   └── playlist_sheet.dart
├── widgets/          # 组件
│   ├── song_list_item.dart
│   └── rotating_album_cover.dart
└── main.dart         # 入口文件
```

## 开始使用

### 前置要求

1. 安装 Flutter SDK (3.0+)
2. 配置开发环境（Android Studio / Xcode / Visual Studio）

### 安装步骤

1. 克隆项目到本地

2. 获取依赖：
```bash
flutter pub get
```

3. 运行项目：

**Windows:**
```bash
flutter run -d windows
```

**Android:**
```bash
flutter run -d android
```

**iOS:**
```bash
flutter run -d ios
```

### 音乐文件路径

应用会自动扫描以下目录：

- **Windows**: `C:\Users\[用户名]\Music` 和 `C:\Users\[用户名]\Downloads`
- **Android**: `/storage/emulated/0/Music` 和 `/storage/emulated/0/Download`
- **iOS**: 应用文档目录

请将音乐文件放入上述目录后重新扫描。

## 权限说明

### Android

应用需要以下权限：
- `READ_EXTERNAL_STORAGE` - 读取音乐文件
- `READ_MEDIA_AUDIO` - Android 13+ 读取音频文件
- `FOREGROUND_SERVICE` - 后台播放
- `WAKE_LOCK` - 锁屏播放

### iOS

需要在 Info.plist 中添加：
- `NSAppleMusicUsageDescription` - 访问媒体库

## 待实现功能

- [ ] 搜索功能
- [ ] 歌词显示
- [ ] 收藏/播放列表管理
- [ ] 均衡器
- [ ] 睡眠定时器
- [ ] 主题切换

## 开发说明

本项目使用 BLoC 模式进行状态管理：

- `PlayerBloc` 负责处理所有播放相关的业务逻辑
- `AudioService` 负责扫描和解析音乐文件
- `PlayerService` 封装 just_audio 播放器

## 许可证

MIT License

## 贡献

欢迎提交 Issue 和 Pull Request！
