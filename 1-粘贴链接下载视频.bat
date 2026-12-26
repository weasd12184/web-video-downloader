@echo off
chcp 65001 >nul
title yt-dlp 满速下载
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0download.ps1" -Mode video
pause
