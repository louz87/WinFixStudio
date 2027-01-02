@echo off
title Adult Sites Blocker (DNS Family Shield) - allinonefree.com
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
echo               Adult Sites Blocker (Family Safe DNS)
echo                        allinonefree.com
echo =====================================================================
echo.
echo   [1] Enable Adult Content Blocking (Cloudflare Family DNS)
echo   [2] Enable Adult Content Blocking (OpenDNS FamilyShield)
echo   [3] Disable Blocking (Reset DNS to Automatic / Default)
echo   [4] Flush DNS Cache & Check Current Status
echo   [5] Exit
echo.
echo =====================================================================
set "choice="
set /p choice="Select an option (1-5): "

if "%choice%"=="1" goto ENABLE_CF
if "%choice%"=="2" goto ENABLE_OPENDNS
if "%choice%"=="3" goto DISABLE_DNS
if "%choice%"=="4" goto STATUS_DNS
if "%choice%"=="5" exit /b
goto MENU

:ENABLE_CF
cls
echo Applying Cloudflare Family DNS (1.1.1.3 / 1.0.0.3)...
powershell -Command "Get-NetAdapter | Where-Object {$_.Status -eq 'Up'} | ForEach-Object { Set-DnsClientServerAddress -InterfaceIndex $_.ifIndex -ServerAddresses ('1.1.1.3','1.0.0.3') }"
ipconfig /flushdns >nul
color 0A
echo.
echo [SUCCESS] Adult content blocking is now ENABLED via Cloudflare Family!
echo.
pause
color 0B
goto MENU

:ENABLE_OPENDNS
cls
echo Applying OpenDNS FamilyShield (208.67.222.123 / 208.67.220.123)...
powershell -Command "Get-NetAdapter | Where-Object {$_.Status -eq 'Up'} | ForEach-Object { Set-DnsClientServerAddress -InterfaceIndex $_.ifIndex -ServerAddresses ('208.67.222.123','208.67.220.123') }"
ipconfig /flushdns >nul
color 0A
echo.
echo [SUCCESS] Adult content blocking is now ENABLED via OpenDNS FamilyShield!
echo.
pause
color 0B
goto MENU

:DISABLE_DNS
cls
echo Resetting DNS settings to automatic (DHCP)...
powershell -Command "Get-NetAdapter | Where-Object {$_.Status -eq 'Up'} | ForEach-Object { Set-DnsClientServerAddress -InterfaceIndex $_.ifIndex -ResetServerAddresses }"
ipconfig /flushdns >nul
color 0E
echo.
echo [DONE] DNS has been reset to default automatic settings.
echo.
pause
color 0B
goto MENU

:STATUS_DNS
cls
ipconfig /flushdns >nul
echo Current DNS settings for active network adapters:
echo.
powershell -Command "Get-NetAdapter | Where-Object {$_.Status -eq 'Up'} | ForEach-Object { Write-Host ('Adapter: ' + $_.Name); (Get-DnsClientServerAddress -InterfaceIndex $_.ifIndex -AddressFamily IPv4).ServerAddresses }"
echo.
pause
goto MENU