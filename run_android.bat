@echo off
echo ========================================
echo 启动 Melody Box (Android)
echo ========================================
echo.

echo 正在检查连接的设备...
flutter devices
echo.

echo 正在启动应用...
flutter run -d android

pause
