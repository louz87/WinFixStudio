@echo off
title Enable Windows God Mode
color 0A

set "godmode_path=%userprofile%\Desktop\GodMode.{ED7BA470-8E54-465E-825C-99712043E01C}"

if exist "%godmode_path%" (
    echo [i] God Mode folder already exists on your Desktop.
) else (
    mkdir "%godmode_path%"
    echo [+] SUCCESS: God Mode folder has been created on your Desktop!
)

pause