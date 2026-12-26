@echo off
chcp 65001 >nul
title yt-dlp 下载播放列表
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0download.ps1" -Mode playlist
pause
