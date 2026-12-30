cls
echo [36] Restarting Windows Defender Protection Services...
net start WinDefend 2>nul
powershell -Command "Set-MpPreference -DisableRealtimeMonitoring $false"
echo Windows Defender Services updated and active.
pause
goto MENU