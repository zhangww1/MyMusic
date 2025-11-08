@echo off
echo ========================================
echo Melody Box 项目设置
echo ========================================
echo.

echo 正在检查 Flutter 环境...
flutter doctor
echo.

echo 正在获取项目依赖...
flutter pub get
echo.

echo ========================================
echo 设置完成！
echo ========================================
echo.
echo 接下来你可以：
echo 1. 将音乐文件放入 Music 文件夹
echo 2. 运行 run_windows.bat 启动应用
echo.
pause
