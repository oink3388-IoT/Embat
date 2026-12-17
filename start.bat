@echo off
setlocal
cd /d "%~dp0"
title EMBA Thesis Platform
echo ============================================
echo   EMBA Thesis Platform - one-click start
echo   by STEVE IOT WORKSHOP
echo ============================================
echo.

where docker >nul 2>nul
if errorlevel 1 goto nodocker

echo [1/4] Checking Docker engine...
docker info >nul 2>nul
if not errorlevel 1 goto dockerready
echo Docker Desktop is not running yet. Starting it for you...
start "" "C:\Program Files\Docker\Docker\Docker Desktop.exe"
set /a tries=0
:waitdocker
timeout /t 3 /nobreak >nul
docker info >nul 2>nul
if not errorlevel 1 goto dockerready
set /a tries+=1
if %tries% GEQ 40 goto dockertimeout
echo   still waiting for Docker engine... (%tries%/40)
goto waitdocker
:dockerready
echo Docker engine is ready.
echo.

echo [2/4] Checking platform image...
docker image inspect emba-thesis-platform:1.4.9 >nul 2>nul
if not errorlevel 1 goto imageready
if not exist "emba-thesis-platform-1.4.9.tar" goto imageready
echo First run: importing emba-thesis-platform-1.4.9.tar ...
echo This can take a few minutes. Please wait.
docker load -i emba-thesis-platform-1.4.9.tar
if errorlevel 1 goto loadfail
:imageready
echo Image is ready.
echo.

rem Remove leftover container from another folder/project (data stays in volume)
docker rm -f emba-thesis >nul 2>nul
docker volume create emba-data >nul 2>nul
echo [3/4] Starting the platform...
docker compose up -d
if errorlevel 1 goto upfail
echo.

echo [4/4] Waiting for the website to respond...
set /a tries=0
:waitweb
curl -s -o nul http://localhost:8000/
if not errorlevel 1 goto webready
set /a tries+=1
if %tries% GEQ 30 goto webtimeout
timeout /t 2 /nobreak >nul
goto waitweb
:webready
echo.
echo ============================================
echo   Done! Opening http://localhost:8000
echo   First login:  admin / admin
echo   You will be asked to change the password.
echo ============================================
start http://localhost:8000
timeout /t 8 /nobreak >nul
exit /b 0

:nodocker
echo [ERROR] Docker was not found on this computer.
echo Please install Docker Desktop first:
echo   https://www.docker.com/products/docker-desktop/
echo Then double-click this file again.
pause
exit /b 1

:dockertimeout
echo [ERROR] Docker engine did not start within 2 minutes.
echo Please open Docker Desktop manually, wait until it shows
echo "Engine running", then double-click this file again.
pause
exit /b 1

:loadfail
echo [ERROR] Importing the tar file failed.
echo Make sure emba-thesis-platform-1.4.9.tar is complete
echo and in the same folder as this file, then try again.
pause
exit /b 1

:upfail
echo [ERROR] The platform failed to start.
echo Possible causes:
echo   1. Port 8000 is already used by another program.
echo   2. emba-thesis-platform-1.4.9.tar is missing from this folder.
echo Fix the cause above, then double-click this file again.
pause
exit /b 1

:webtimeout
echo [WARNING] The platform started but the website is not
echo responding yet. Wait a moment, then open:
echo   http://localhost:8000
pause
exit /b 1
