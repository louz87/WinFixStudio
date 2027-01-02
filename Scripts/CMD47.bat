@echo off
title Reboot to UEFI BIOS
color 0C

:: Check for Administrator privileges
net session >nul 2>&1
if %errorlevel% neq 0 (
    echo [!] Administrator privileges are required.
    echo [*] Requesting elevation...
    powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
    exit /b
)

echo ========================================================
echo    Reboot Directly into UEFI BIOS Firmware
echo ========================================================
echo [!] Save all open work before continuing.
echo [*] System will restart into BIOS in 10 seconds...
echo [*] Press Ctrl+C to cancel.
echo.

timeout /t 10

shutdown /r /fw /t 0
if %errorlevel% neq 0 (
    echo.
    echo [X] Failed to trigger UEFI firmware reboot.
    echo     Possible causes: Legacy BIOS/MBR system or restricted firmware.
    pause
)