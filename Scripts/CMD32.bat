cls
echo [32] Exporting Installed Drivers...
if not exist "C:\DriversBackup" mkdir "C:\DriversBackup"
dism /online /export-driver /destination:"C:\DriversBackup"
echo Drivers exported successfully to C:\DriversBackup
pause
goto MENU