cls
echo Running Full Essential Maintenance Suite...
sfc /scannow
DISM /Online /Cleanup-Image /RestoreHealth
ipconfig /flushdns
echo Full Maintenance Complete!
pause
goto MENU