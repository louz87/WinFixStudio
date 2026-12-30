@echo off
title Quarantine 0-Byte Files and Broken Shortcuts
color 0E

set "TARGET_DIR=%USERPROFILE%\Downloads"
set "QUARANTINE_DIR=%USERPROFILE%\Desktop\Broken_Files_Quarantine"

if not exist "%QUARANTINE_DIR%" mkdir "%QUARANTINE_DIR%"

echo [*] Scanning "%TARGET_DIR%" for 0-byte files...
for /r "%TARGET_DIR%" %%F in (*) do (
    if %%~zF EQU 0 (
        echo [QUARANTINE] %%F
        move /y "%%F" "%QUARANTINE_DIR%\" >nul
    )
)

echo [*] Scanning for broken .lnk shortcuts...
powershell -NoProfile -ExecutionPolicy Bypass -Command ^
  "$shell = New-Object -ComObject WScript.Shell; " ^
  "Get-ChildItem -Path '%TARGET_DIR%' -Filter '*.lnk' -Recurse -ErrorAction SilentlyContinue | ForEach-Object { " ^
  "  $target = $shell.CreateShortcut($_.FullName).TargetPath; " ^
  "  if ($target -and -not (Test-Path -LiteralPath $target)) { " ^
  "    Write-Host '[BROKEN LNK]' $_.FullName; " ^
  "    Move-Item -LiteralPath $_.FullName -Destination '%QUARANTINE_DIR%' -Force -ErrorAction SilentlyContinue; " ^
  "  } " ^
  "}"

echo.
echo [+] Done. Review "%QUARANTINE_DIR%" before permanent deletion.
pause