@echo off
setlocal
cd /d "%~dp0"
title EMBA Thesis Platform - stop
echo Stopping EMBA Thesis Platform...
echo Your data is kept safely. Nothing will be deleted.
echo.
docker compose down
if errorlevel 1 goto fail
echo.
echo Stopped. Double-click start.bat to start it again.
timeout /t 5 /nobreak >nul
exit /b 0

:fail
echo [ERROR] Could not stop the platform.
echo Make sure Docker Desktop is running, then try again.
pause
exit /b 1
