@echo off
title Delete Empty Files (0KB) - allinonefree.com
chcp 65001 >nul
color 0B

:: Check for administrator privileges and auto-elevate
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo [!] Requesting administrator privileges...
    powershell -Command "Start-Process '%~f0' -Verb RunAs"
    exit /b
)

:MENU
cls
echo =====================================================================
echo                 Empty Files (0 KB) Cleaner Utility
echo                         allinonefree.com
echo =====================================================================
echo.
echo   [1] Scan & Preview 0KB Files (Safe Mode - No Deletion)
echo   [2] Scan & Delete 0KB Files in a Specific Folder or Drive
echo   [3] Exit
echo.
echo =====================================================================
set "choice="
set /p choice="Select an option (1-3): "

if "%choice%"=="1" goto SCAN_ONLY
if "%choice%"=="2" goto SCAN_DELETE
if "%choice%"=="3" exit /b
goto MENU

:SCAN_ONLY
cls
set "target_path="
set /p target_path="Enter folder or drive path (e.g., D:\ or C:\Users\Name\Downloads): "
if "%target_path%"=="" goto MENU
if not exist "%target_path%" (
    color 0C
    echo [ERROR] Path does not exist!
    pause
    color 0B
    goto SCAN_ONLY
)

echo.
echo Scanning "%target_path%" for 0KB files...
echo ---------------------------------------------------------------------
set count=0
for /r "%target_path%" %%F in (*) do (
    if %%~zF equ 0 (
        echo [0 KB] %%F
        set /a count+=1
    )
)
echo ---------------------------------------------------------------------
echo Total empty (0 KB) files found: %count%
echo.
pause
goto MENU

:SCAN_DELETE
cls
set "target_path="
set /p target_path="Enter folder or drive path to clean (e.g., D:\ or C:\Temp): "
if "%target_path%"=="" goto MENU
if not exist "%target_path%" (
    color 0C
    echo [ERROR] Path does not exist!
    pause
    color 0B
    goto SCAN_DELETE
)

echo.
echo [WARNING] Avoid scanning "C:\" directly to protect system files.
set "confirm="
set /p confirm="Are you sure you want to DELETE all 0KB files in "%target_path%"? (Y/N): "
if /I not "%confirm%"=="Y" goto MENU

echo.
echo Deleting 0KB files...
echo ---------------------------------------------------------------------
set count=0
for /r "%target_path%" %%F in (*) do (
    if %%~zF equ 0 (
        del /f /q "%%F" >nul 2>&1
        if not exist "%%F" (
            echo [DELETED] %%F
            set /a count+=1
        ) else (
            echo [SKIPPED - IN USE] %%F
        )
    )
)
echo ---------------------------------------------------------------------
color 0A
echo Total empty (0 KB) files deleted: %count%
echo.
pause
color 0B
goto MENU