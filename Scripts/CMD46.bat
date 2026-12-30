@echo off
title Update All PC Applications - allinonefree.com

:: Check for administrator privileges and request them automatically if missing
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo Requesting Administrator privileges...
    powershell -Command "Start-Process '%~f0' -Verb RunAs"
    exit /b
)

echo ========================================================
echo         Starting Update for All Installed Apps
echo ========================================================
echo.

:: Check if winget is installed
where winget >nul 2>&1
if %errorLevel% neq 0 (
    echo [ERROR] winget is not installed on your system.
    echo Please install "App Installer" from the Microsoft Store first.
    pause
    exit /b
)

echo [1/2] Updating package sources...
winget source update

echo.
echo [2/2] Checking for updates and installing automatically...
winget upgrade --all --include-unknown --accept-package-agreements --accept-source-agreements --silent

echo.
echo ========================================================
echo          All updates completed successfully!
echo ========================================================
echo.
pause