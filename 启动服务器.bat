@echo off
chcp 65001 >nul
echo ========================================
echo    文字游戏 Demo - 本地服务器
echo ========================================
echo.
echo 正在启动服务器...
echo.
echo 在电脑浏览器访问: http://localhost:9000
echo.
for /f "tokens=2 delims=:" %%a in ('ipconfig ^| findstr /c:"IPv4"') do (
    for /f "tokens=1" %%b in ("%%a") do (
        echo 在手机浏览器访问: http://%%b:9000
    )
)
echo.
echo 按 Ctrl+C 停止服务器
echo ========================================
echo.
python -m http.server 9000

