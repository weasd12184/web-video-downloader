@echo off
chcp 65001 >nul
title 下载当前页面全部视频
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0download.ps1" -Mode page
pause
