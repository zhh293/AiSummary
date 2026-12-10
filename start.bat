@echo off
chcp 65001 >nul
setlocal
set "PYTHONIOENCODING=utf-8"
cd /d "%~dp0"

set "PY=python"
if exist "%~dp0.venv\Scripts\python.exe" set "PY=%~dp0.venv\Scripts\python.exe"

"%PY%" -c "import sys" >nul 2>nul
if errorlevel 1 (
  echo.
  echo   没有找到 Python。请先安装 Python 3.10 或更新版本：
  echo   https://www.python.org/downloads/
  echo.
  pause
  exit /b 1
)

"%PY%" -c "import winsdk.windows.media.control" >nul 2>nul
if errorlevel 1 (
  echo.
  echo   首次启动需要安装系统媒体会话依赖 winsdk。
  echo   它负责读取播放器 / 浏览器里的歌曲信息，Windows 下为必需依赖。
  echo   正在安装，请稍候...
  echo.
  "%PY%" -m pip install --disable-pip-version-check -r "%~dp0requirements.txt"
  if errorlevel 1 (
    echo.
    echo   winsdk 安装失败。请检查网络后手动运行：
    echo   "%PY%" -m pip install -r "%~dp0requirements.txt"
    echo.
    pause
    exit /b 1
  )
)

echo.
echo   浮生手账 · 正在启动
echo   你的今天，值得被温柔记住。
echo.
"%PY%" -m auto_journal run %*
if errorlevel 1 (
  echo.
  echo   启动失败。可以运行以下命令查看体检信息：
  echo   "%PY%" -m auto_journal doctor
  echo.
  pause
)
