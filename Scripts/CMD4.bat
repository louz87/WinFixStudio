@echo off
chcp 65001 >nul
title Ultimate Windows Cleaner & Optimizer

:: ====================================================================
:: AUTO RUN AS ADMINISTRATOR
:: ====================================================================
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo [!] Requesting Administrative Privileges for deep cleaning...
    powershell -Command "Start-Process '%~f0' -Verb RunAs"
    exit /b
)

color 0A
echo ====================================================================
echo         🚀 ULTIMATE SYSTEM CLEANER (Temp, Prefetch & Recycle Bin)
echo ====================================================================
echo.

echo [1/5] Emptying Recycle Bin...
powershell -Command "Clear-RecycleBin -Force -ErrorAction SilentlyContinue"
echo      ✓ Done.

echo [2/5] Cleaning User Temp Files (%%TEMP%%)...
del /s /f /q "%temp%\*.*" 2>nul
for /d %%i in ("%temp%\*") do rmdir /s /q "%%i" 2>nul
echo      ✓ Done.

echo [3/5] Cleaning Local AppData Temp Files...
del /s /f /q "%localappdata%\Temp\*.*" 2>nul
for /d %%i in ("%localappdata%\Temp\*") do rmdir /s /q "%%i" 2>nul
echo      ✓ Done.

echo [4/5] Cleaning Windows Prefetch & System Temp...
del /s /f /q "C:\Windows\Temp\*.*" 2>nul
for /d %%i in ("C:\Windows\Temp\*") do rmdir /s /q "%%i" 2>nul
del /s /f /q "C:\Windows\Prefetch\*.*" 2>nul
echo      ✓ Done.

echo [5/5] Running Windows Disk Cleanup (Cleanmgr) silently...
:: إعداد أداة تنظيف الويندوز تلقائياً لحذف ملفات النظام المؤقتة وملفات التحديثات القديمة
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\Active Setup Temp Files" /v StateFlags0001 /t REG_DWORD /d 2 /f >nul 2>&1
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\Downloaded Program Files" /v StateFlags0001 /t REG_DWORD /d 2 /f >nul 2>&1
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\Internet Cache Files" /v StateFlags0001 /t REG_DWORD /d 2 /f >nul 2>&1
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\Old Chkdsk Files" /v StateFlags0001 /t REG_DWORD /d 2 /f >nul 2>&1
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\Previous Installations" /v StateFlags0001 /t REG_DWORD /d 2 /f >nul 2>&1
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\Recycle Bin" /v StateFlags0001 /t REG_DWORD /d 2 /f >nul 2>&1
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\Setup Log Files" /v StateFlags0001 /t REG_DWORD /d 2 /f >nul 2>&1
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\System error memory dump files" /v StateFlags0001 /t REG_DWORD /d 2 /f >nul 2>&1
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\Temporary Files" /v StateFlags0001 /t REG_DWORD /d 2 /f >nul 2>&1
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\Thumbnail Cache" /v StateFlags0001 /t REG_DWORD /d 2 /f >nul 2>&1
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\Update Cleanup" /v StateFlags0001 /t REG_DWORD /d 2 /f >nul 2>&1
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\Upgrade Discarded Files" /v StateFlags0001 /t REG_DWORD /d 2 /f >nul 2>&1
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\User file history" /v StateFlags0001 /t REG_DWORD /d 2 /f >nul 2>&1
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\VolumeCaches\Windows Error Reporting Files" /v StateFlags0001 /t REG_DWORD /d 2 /f >nul 2>&1

:: تشغيل الأداة في الخلفية لتنظيف القرص صامتاً
start /wait cleanmgr /sagerun:1
echo      ✓ Done.

echo.
echo ====================================================================
echo ✨ All junk files and system caches have been cleaned successfully!
echo ====================================================================
echo.
pause