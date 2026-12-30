cls
echo [29] Enable Hardware-Accelerated GPU Scheduling (HAGS)
reg add "HKLM\SYSTEM\CurrentControlSet\Control\GraphicsDrivers" /v "HwSchMode" /t REG_DWORD /d 2 /f
echo HAGS enabled. Please restart your PC.
pause
goto MENU