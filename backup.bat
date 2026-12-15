@echo off
setlocal
cd /d "%~dp0"
title EMBA Thesis Platform - backup
for /f %%i in ('powershell -NoProfile -Command "Get-Date -Format yyyyMMdd-HHmm"') do set stamp=%%i
set file=emba-backup-%stamp%.tar.gz
echo Backing up all platform data to:
echo   %file%
echo.
docker run --rm -v emba-data:/data -v "%CD%:/backup" alpine tar czf /backup/%file% -C /data .
if errorlevel 1 goto fail
echo.
echo Backup done: %file%
echo Please copy this file to your cloud drive for safekeeping.
pause
exit /b 0

:fail
echo [ERROR] Backup failed.
echo Make sure Docker Desktop is running and the platform
echo has been started at least once, then try again.
pause
exit /b 1
