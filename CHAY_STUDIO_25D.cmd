@echo off
chcp 65001 >nul
setlocal
cd /d "%~dp0"
attrib -R "%~dp0Studio-25D-Agent-Muse.exe" >nul 2>&1
del /f /q "%~dp0.old_running_*" >nul 2>&1
powershell -NoProfile -Command "Get-ChildItem -LiteralPath '%~dp0' -File | Unblock-File -ErrorAction SilentlyContinue" >nul 2>&1
if not exist "%~dp0data" mkdir "%~dp0data"
if not exist "%~dp0output" mkdir "%~dp0output"
if not exist "%~dp0workspace_data" mkdir "%~dp0workspace_data"
set "MUSE_STUDIO_DATA=%~dp0data"
set "MUSE_STUDIO_OUTPUT=%~dp0output"
start "" "%~dp0Studio-25D-Agent-Muse.exe"
