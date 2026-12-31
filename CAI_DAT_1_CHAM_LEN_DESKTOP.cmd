@echo off
chcp 65001 >nul
setlocal
cd /d "%~dp0"
set "APP_DIR=%LOCALAPPDATA%\Studio-25D-Agent-Muse"
echo [*] Dang cai dat Studio 2.5D & Agent Muse vao may...
if not exist "%APP_DIR%" mkdir "%APP_DIR%"
xcopy /E /I /Y "%~dp0*" "%APP_DIR%\" >nul
powershell -NoProfile -Command "Get-ChildItem -LiteralPath '%APP_DIR%' -File | Unblock-File -ErrorAction SilentlyContinue" >nul 2>&1
powershell -NoProfile -Command "$s=(New-Object -ComObject WScript.Shell); $d=[Environment]::GetFolderPath('Desktop'); $l=$s.CreateShortcut($d+'\Studio 2.5D - Agent Muse.lnk'); $l.TargetPath='%APP_DIR%\Studio-25D-Agent-Muse.exe'; $l.WorkingDirectory='%APP_DIR%'; $l.Save(); $sm=$env:APPDATA+'\Microsoft\Windows\Start Menu\Programs\Studio 2.5D - Agent Muse.lnk'; $l2=$s.CreateShortcut($sm); $l2.TargetPath='%APP_DIR%\Studio-25D-Agent-Muse.exe'; $l2.WorkingDirectory='%APP_DIR%'; $l2.Save()"
echo [OK] Da cai dat xong va tao icon ngoai Desktop! Dang mo Tool...
start "" "%APP_DIR%\Studio-25D-Agent-Muse.exe"
