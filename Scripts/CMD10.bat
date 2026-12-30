cls
echo [10] Clearing All Windows Event Logs...
powershell -Command "Get-EventLog -LogName * | ForEach-Object { Clear-EventLog -LogName $_.Log }"
echo Event Logs cleared successfully.
pause
goto MENU