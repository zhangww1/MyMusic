# Melody Box 部署检查清单

## ✅ 开发前准备

- [ ] 安装 Flutter SDK (3.0+)
- [ ] 配置环境变量 (flutter 命令可用)
- [ ] 安装开发 IDE (VS Code / Android Studio)
- [ ] 运行 `flutter doctor` 检查环境

## ✅ 项目设置

- [ ] 克隆/下载项目到 `E:\melody_box`
- [ ] 运行 `flutter pub get` 安装依赖
- [ ] 检查 `pubspec.yaml` 依赖版本

## ✅ Windows 平台

### 开发环境
- [ ] 安装 Visual Studio 2022（包含 C++ 桌面开发工作负载）
- [ ] 运行 `flutter config --enable-windows-desktop`

### 构建和运行
- [ ] 运行 `flutter run -d windows` 测试
- [ ] 检查音乐文件扫描功能
- [ ] 测试播放功能

### 发布
- [ ] 运行 `flutter build windows --release`
- [ ] 测试发布版本（在 `build\windows\runner\Release\`）
- [ ] 创建安装包（可选，使用 Inno Setup 或 NSIS）

## ✅ Android 平台

### 开发环境
- [ ] 安装 Android Studio
- [ ] 安装 Android SDK (API 21+)
- [ ] 配置 Android 模拟器或连接真机

### 权限配置
- [ ] 检查 `AndroidManifest.xml` 权限声明
  - [ ] READ_EXTERNAL_STORAGE
  - [ ] READ_MEDIA_AUDIO (Android 13+)
  - [ ] FOREGROUND_SERVICE
  - [ ] WAKE_LOCK

### 构建和测试
- [ ] 运行 `flutter run -d android` 测试
- [ ] 测试权限请求
- [ ] 测试音乐扫描（将测试 MP3 放入 Music 文件夹）
- [ ] 测试播放、暂停、切换等功能
- [ ] 测试后台播放
- [ ] 测试锁屏控制

### 发布
- [ ] 生成签名密钥
  ```bash
  keytool -genkey -v -keystore melody-box-key.jks -keyalg RSA -keysize 2048 -validity 10000 -alias melody-box
  ```
- [ ] 配置 `android/key.properties`
- [ ] 更新 `android/app/build.gradle` 签名配置
- [ ] 运行 `flutter build apk --release`
- [ ] 或运行 `flutter build appbundle --release` (用于 Play Store)
- [ ] 测试发布版 APK

## ✅ iOS 平台

### 开发环境
- [ ] macOS 系统
- [ ] 安装 Xcode 14+
- [ ] 安装 CocoaPods (`sudo gem install cocoapods`)
- [ ] 配置 Apple Developer 账号

### 权限配置
- [ ] 在 `ios/Runner/Info.plist` 添加：
  ```xml
  <key>NSAppleMusicUsageDescription</key>
  <string>我们需要访问您的音乐库以播放本地音乐</string>
  ```

### 构建和测试
- [ ] 运行 `flutter run -d ios` 测试
- [ ] 测试权限请求
- [ ] 测试播放功能

### 发布
- [ ] 配置 App ID 和证书
- [ ] 更新 `ios/Runner/Info.plist`
- [ ] 运行 `flutter build ios --release`
- [ ] 使用 Xcode 归档并上传到 App Store

## ✅ 功能测试清单

### 基础功能
- [ ] 启动应用
- [ ] 请求并获得存储权限
- [ ] 扫描本地音乐文件
- [ ] 显示歌曲列表

### 播放功能
- [ ] 点击歌曲开始播放
- [ ] 播放/暂停按钮正常工作
- [ ] 上一首/下一首切换
- [ ] 进度条拖动定位
- [ ] 显示播放时间和总时长

### 播放模式
- [ ] 列表循环模式
- [ ] 单曲循环模式
- [ ] 随机播放模式

### UI 功能
- [ ] 专辑封面显示
- [ ] 播放时封面旋转动画
- [ ] 暂停时停止旋转
- [ ] 播放列表显示
- [ ] 高亮当前播放歌曲

### 元数据
- [ ] 正确显示歌曲标题
- [ ] 正确显示艺术家
- [ ] 正确显示专辑
- [ ] 正确显示专辑封面（如果有）
- [ ] 元数据缺失时显示默认值

### 后台播放（移动端）
- [ ] 应用切换到后台继续播放
- [ ] 锁屏状态继续播放
- [ ] 通知栏显示播放控制
- [ ] 来电时自动暂停

### 错误处理
- [ ] 无音乐文件时显示提示
- [ ] 权限被拒绝时显示提示
- [ ] 播放失败时显示错误
- [ ] 网络断开不影响本地播放

## ✅ 性能测试

- [ ] 扫描 100+ 歌曲性能
- [ ] 播放切换流畅度
- [ ] 内存占用合理
- [ ] 电池消耗正常
- [ ] 无明显卡顿

## ✅ 兼容性测试

### Windows
- [ ] Windows 10 (64-bit)
- [ ] Windows 11

### Android
- [ ] Android 5.0 (API 21)
- [ ] Android 8.0 (API 26)
- [ ] Android 10 (API 29)
- [ ] Android 11 (API 30)
- [ ] Android 12 (API 31)
- [ ] Android 13+ (API 33+)

### iOS
- [ ] iOS 12+
- [ ] iOS 14+
- [ ] iOS 15+
- [ ] iOS 16+
- [ ] iOS 17+

## ✅ 文档完善

- [x] README.md
- [x] QUICK_START.md
- [x] PROJECT_OVERVIEW.md
- [x] DEPLOYMENT_CHECKLIST.md
- [ ] API 文档（如需要）
- [ ] 用户手册（如需要）

## ✅ 代码质量

- [ ] 运行 `flutter analyze` 无错误
- [ ] 运行 `flutter test` 单元测试通过
- [ ] 代码格式化 `flutter format .`
- [ ] 移除调试代码和 print 语句
- [ ] 优化图片资源大小

## ✅ 发布准备

- [ ] 更新版本号（pubspec.yaml）
- [ ] 更新 CHANGELOG.md
- [ ] 准备应用图标（各尺寸）
- [ ] 准备启动画面
- [ ] 准备应用截图
- [ ] 准备商店描述文案
- [ ] 准备隐私政策
- [ ] 准备用户协议

## 📝 发布后

- [ ] 监控崩溃报告
- [ ] 收集用户反馈
- [ ] 规划下一版本功能
- [ ] 定期更新依赖包
- [ ] 修复已知 Bug

---

**提示**: 
- 在每个阶段完成后勾选对应的复选框
- 遇到问题请参考 QUICK_START.md 和 PROJECT_OVERVIEW.md
- 保持文档与代码同步更新
