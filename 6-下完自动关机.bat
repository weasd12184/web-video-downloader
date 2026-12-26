@echo off
chcp 65001 >nul
title 下完自动关机
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0shutdown-monitor.ps1"
pause
