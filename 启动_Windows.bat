@echo off
rem 路书工作台 · Windows 一键启动（路径无关）
cd /d "%~dp0"
set PY=python
where python >nul 2>nul || set PY=py
echo 正在启动路书工作台，浏览器打开 http://127.0.0.1:3000
"%PY%" app.py
pause
