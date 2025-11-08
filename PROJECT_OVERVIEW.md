# Melody Box - 项目概览

## 📁 项目结构

```
E:\melody_box\
│
├── lib/                          # 主要源代码
│   ├── models/                   # 数据模型层
│   │   ├── song.dart            # 歌曲数据模型
│   │   └── player_enums.dart    # 播放器枚举（状态、循环模式）
│   │
│   ├── services/                 # 业务逻辑层
│   │   ├── audio_service.dart   # 音乐扫描和元数据提取
│   │   └── player_service.dart  # 音频播放封装
│   │
│   ├── bloc/                     # 状态管理层
│   │   ├── player_bloc.dart     # BLoC 核心逻辑
│   │   ├── player_event.dart    # 事件定义
│   │   └── player_state.dart    # 状态定义
│   │
│   ├── screens/                  # 页面层
│   │   ├── home_screen.dart     # 首页（我的音乐）
│   │   ├── player_screen.dart   # 播放页
│   │   └── playlist_sheet.dart  # 播放列表弹窗
│   │
│   ├── widgets/                  # 可复用组件
│   │   ├── song_list_item.dart          # 歌曲列表项
│   │   └── rotating_album_cover.dart    # 旋转专辑封面
│   │
│   └── main.dart                 # 应用入口
│
├── android/                      # Android 平台配置
│   ├── app/
│   │   ├── src/main/
│   │   │   ├── AndroidManifest.xml     # 权限和服务配置
│   │   │   └── kotlin/...              # MainActivity
│   │   └── build.gradle                # 应用级构建配置
│   ├── build.gradle              # 项目级构建配置
│   └── settings.gradle           # Gradle 设置
│
├── ios/                          # iOS 平台配置（待完善）
├── windows/                      # Windows 平台配置（待完善）
├── web/                          # Web 平台配置（待完善）
│
├── pubspec.yaml                  # Flutter 项目配置和依赖
├── analysis_options.yaml         # 代码分析规则
├── .gitignore                    # Git 忽略文件
│
├── README.md                     # 项目说明文档
├── QUICK_START.md               # 快速入门指南
├── PROJECT_OVERVIEW.md          # 本文件
│
└── *.bat                         # Windows 批处理脚本
    ├── setup.bat                # 项目设置脚本
    ├── run_windows.bat          # Windows 运行脚本
    └── run_android.bat          # Android 运行脚本
```

## 🎯 核心功能实现

### 1. 音乐扫描 (audio_service.dart)
- 自动检测操作系统并扫描对应的音乐目录
- 支持递归扫描子文件夹
- 提取 ID3 元数据（标题、艺术家、专辑、封面、时长）
- 处理元数据缺失的情况

### 2. 状态管理 (player_bloc.dart)
采用 BLoC 模式，包含以下事件处理：
- `LoadSongs`: 加载和扫描音乐
- `PlaySong`: 播放指定歌曲
- `PlaySongAtIndex`: 通过索引播放
- `Pause/Resume`: 暂停/继续
- `Seek`: 跳转到指定位置
- `PlayNext/PlayPrevious`: 下一首/上一首
- `ToggleLoopMode`: 切换循环模式
- `UpdatePosition/UpdateDuration/UpdatePlayerStatus`: 状态更新

### 3. 音频播放 (player_service.dart)
- 封装 just_audio 播放器
- 提供播放、暂停、停止、定位等基础功能
- 监听播放状态、位置、时长变化

### 4. 用户界面

#### 首页 (home_screen.dart)
- 显示所有扫描到的歌曲
- 列表形式展示歌曲信息
- 点击歌曲跳转到播放页
- 支持重新扫描

#### 播放页 (player_screen.dart)
- 大型旋转专辑封面（播放时旋转）
- 播放进度条（可拖动）
- 播放控制按钮（上一首、播放/暂停、下一首）
- 循环模式切换
- 播放列表入口

#### 播放列表 (playlist_sheet.dart)
- 底部弹窗形式
- 显示当前播放队列
- 高亮当前播放的歌曲
- 点击切换播放

## 🔧 技术架构

### 架构模式
- **UI 层**: Flutter Widgets
- **状态管理**: BLoC Pattern
- **业务逻辑**: Service Classes
- **数据层**: Data Models

### 依赖关系
```
UI (Screens/Widgets)
    ↓
BLoC (PlayerBloc)
    ↓
Services (AudioService, PlayerService)
    ↓
External Packages (just_audio, permission_handler, etc.)
```

### 数据流
```
User Action → Event → BLoC → Service → State Update → UI Rebuild
```

## 📦 关键依赖

| 包名 | 版本 | 用途 |
|------|------|------|
| flutter_bloc | ^8.1.3 | 状态管理 |
| just_audio | ^0.9.36 | 音频播放 |
| audio_service | ^0.18.12 | 后台播放 |
| permission_handler | ^11.0.1 | 权限管理 |
| path_provider | ^2.1.1 | 路径获取 |
| flutter_media_metadata | ^1.0.0 | 元数据提取 |
| equatable | ^2.0.5 | 对象比较 |

## 🚀 快速开始

### 1. 设置项目
```bash
# 方式一：使用批处理脚本
setup.bat

# 方式二：手动执行
flutter pub get
```

### 2. 准备音乐文件
将 MP3 文件放入：
- Windows: `C:\Users\你的用户名\Music\`
- Android: `/storage/emulated/0/Music/`

### 3. 运行应用
```bash
# Windows
run_windows.bat
# 或
flutter run -d windows

# Android
run_android.bat
# 或
flutter run -d android
```

## 📱 平台支持状态

| 平台 | 状态 | 说明 |
|------|------|------|
| ✅ Windows | 已实现 | 优先开发平台 |
| ✅ Android | 已实现 | 需要权限配置 |
| ⏳ iOS | 部分实现 | 需要 Info.plist 配置 |
| ❌ Web | 未实现 | 文件系统访问受限 |

## 🔐 权限说明

### Android (AndroidManifest.xml)
- `READ_EXTERNAL_STORAGE`: 读取音乐文件（Android 12 及以下）
- `READ_MEDIA_AUDIO`: 读取音频（Android 13+）
- `FOREGROUND_SERVICE`: 后台播放服务
- `WAKE_LOCK`: 锁屏播放

### iOS (Info.plist - 待添加)
- `NSAppleMusicUsageDescription`: 访问媒体库说明

## 🎨 UI/UX 特性

- ✅ 简洁的网易云音乐风格
- ✅ 流畅的动画效果（专辑封面旋转）
- ✅ 直观的手势操作（进度条拖动）
- ✅ 友好的错误提示和空状态
- ✅ 响应式设计

## 📈 性能优化

- ✅ 单例模式管理服务
- ✅ 流式监听减少重建
- ✅ 图片缓存（封面显示）
- ✅ 异步文件扫描
- ✅ 错误边界处理

## 🐛 已知问题和限制

1. **元数据提取**: 某些格式可能无法正确读取元数据
2. **大文件扫描**: 文件数量过多时扫描可能较慢
3. **专辑封面**: 嵌入式封面提取可能失败
4. **iOS 权限**: 需要额外配置 Info.plist

## 🔮 待实现功能

- [ ] 搜索和过滤
- [ ] 自定义播放列表
- [ ] 收藏功能
- [ ] 歌词显示（LRC 格式）
- [ ] 均衡器
- [ ] 睡眠定时器
- [ ] 主题切换（深色模式）
- [ ] 设置页面
- [ ] 扫描进度显示
- [ ] 手动选择文件夹

## 📞 技术支持

如遇到问题，请检查：

1. **Flutter 环境**
   ```bash
   flutter doctor
   ```

2. **依赖安装**
   ```bash
   flutter pub get
   ```

3. **设备连接**
   ```bash
   flutter devices
   ```

4. **日志查看**
   ```bash
   flutter run -v
   ```

## 📝 代码规范

- 使用 `flutter_lints` 进行代码检查
- 遵循 Dart 官方代码风格
- 优先使用 `const` 构造函数
- 清晰的注释和文档

## 🤝 贡献指南

1. Fork 项目
2. 创建特性分支
3. 提交更改
4. 推送到分支
5. 创建 Pull Request

---

**版本**: 1.0.0  
**最后更新**: 2024年11月8日  
**开发状态**: MVP 完成 ✅
