@echo off
chcp 65001 >nul
cd /d "%~dp0"

echo 正在清理 node_modules...
if exist node_modules (
    rmdir /s /q node_modules 2>nul
    timeout /t 2 /nobreak >nul
)

echo 正在安装依赖...
call "C:\Program Files\nodejs\npm.cmd" install

if %errorlevel% equ 0 (
    echo.
    echo 安装成功！正在构建 EXE...
    call "C:\Program Files\nodejs\npm.cmd" run build
)

pause
