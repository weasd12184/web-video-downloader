@echo off
chcp 65001 >nul
if exist "%~dp0tools\yt-dlp.exe" ("%~dp0tools\yt-dlp.exe" -U) else (echo 还没下载过，先运行 1 号下载器)
pause
