cls
echo [5] Restart Windows Shell (Explorer.exe)
taskkill /f /im explorer.exe
start explorer.exe
echo Explorer interface restarted successfully.
pause
goto MENU