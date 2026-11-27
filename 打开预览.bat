@echo off
chcp 65001 >nul
cd /d "%~dp0"
echo ============================================
echo  Ivy Manor 静态镜像 - 本地预览
echo  浏览器会自动打开 http://localhost:8000
echo  看完后直接关掉这个黑窗口即可
echo ============================================
start "" "http://localhost:8000"
python -m http.server 8000
pause
