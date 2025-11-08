# Melody Box 快速入门指南

## 1. 安装 Flutter 依赖

在项目根目录运行：

```bash
cd E:\melody_box
flutter pub get
```

## 2. 准备测试音乐文件

将一些 MP3 音乐文件放入以下目录：

- **Windows 测试**: 
  - `C:\Users\你的用户名\Music\`
  - 或 `C:\Users\你的用户名\Downloads\`

- **Android 测试**: 
  - `/storage/emulated/0/Music/`
  - 或 `/storage/emulated/0/Download/`

## 3. 运行项目

### 在 Windows 上运行

```bash
flutter run -d windows
```

### 在 Android 设备上运行

1. 连接 Android 设备或启动模拟器
2. 运行命令：

```bash
flutter run -d android
```

### 查看可用设备

```bash
flutter devices
```

## 4. 使用说明

1. **首次启动**: 应用会自动请求存储权限（Android）并扫描音乐文件
2. **播放音乐**: 在首页列表中点击任意歌曲开始播放
3. **播放控制**: 
   - 点击播放/暂停按钮控制播放
   - 拖动进度条跳转到指定位置
   - 使用上一首/下一首按钮切换歌曲
4. **循环模式**: 点击循环按钮切换播放模式
   - 🔁 列表循环
   - 🔂 单曲循环
   - 🔀 随机播放
5. **播放列表**: 点击播放列表按钮查看当前播放队列

## 5. 常见问题

### Q: 扫描不到音乐文件？
A: 
- 确保音乐文件格式为 .mp3, .flac, .wav 或 .m4a
- 检查文件是否在正确的目录中
- 在首页点击"重新扫描"按钮

### Q: Android 上无法播放？
A: 
- 确保已授予存储权限
- Android 13+ 需要授予"音频文件"权限

### Q: Windows 上找不到 Flutter 命令？
A: 
- 确保已安装 Flutter SDK
- 将 Flutter SDK 的 bin 目录添加到系统 PATH
- 或者使用完整路径运行，例如：
  ```
  C:\flutter\bin\flutter.bat run -d windows
  ```

## 6. 开发调试

### 热重载
在运行应用时，修改代码后按 `r` 键即可热重载。

### 完全重启
按 `R` 键（大写）进行完全重启。

### 查看日志
使用以下命令查看详细日志：

```bash
flutter run -v
```

## 7. 构建发布版本

### Windows
```bash
flutter build windows --release
```

生成的可执行文件在: `build\windows\runner\Release\`

### Android APK
```bash
flutter build apk --release
```

生成的 APK 文件在: `build\app\outputs\flutter-apk\app-release.apk`

### Android App Bundle
```bash
flutter build appbundle --release
```

## 8. 项目依赖说明

主要依赖包：
- `flutter_bloc`: 状态管理
- `just_audio`: 音频播放
- `audio_service`: 后台播放支持
- `permission_handler`: 权限管理
- `flutter_media_metadata`: 元数据读取
- `path_provider`: 路径获取

## 需要帮助？

如遇到问题，请检查：
1. Flutter SDK 版本是否 >= 3.0
2. 所有依赖是否正确安装（运行 `flutter doctor`）
3. 音乐文件路径是否正确

祝你使用愉快！🎵
