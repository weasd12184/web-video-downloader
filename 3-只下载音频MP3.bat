@echo off
chcp 65001 >nul
title yt-dlp 下载音频
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0download.ps1" -Mode audio
pause
