@echo off
setlocal EnableExtensions EnableDelayedExpansion
cd /d "%~dp0"
set "PYTHONUTF8=1"

rem 直接启动：跳过依赖检查与安装，依赖就绪时无需等待即可进入服务.
rem 首次使用，或 requirements.txt / package.json / package-lock.json 变更后，请先运行 start.cmd 完成安装.
rem 额外参数原样透传，例如: start-direct.cmd --no-open  /  start-direct.cmd --reload.
if exist ".venv\Scripts\python.exe" (
    ".venv\Scripts\python.exe" creatorhub.py --skip-install %*
    exit /b !errorlevel!
)

echo [CreatorHub] Runtime not found. Run start.cmd once to install dependencies, then start with this script.
pause
exit /b 1
