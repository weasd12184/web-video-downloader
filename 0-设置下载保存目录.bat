@echo off
chcp 65001 >nul
title 设置下载保存目录
powershell -NoProfile -ExecutionPolicy Bypass -STA -File "%~dp0set-folder.ps1"
pause
