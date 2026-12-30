cls
echo [35] Restoring Drivers from Backup...
if not exist "C:\DriversBackup" (
    echo Error: Backup folder "C:\DriversBackup" was not found!
    echo Please run option [32] first to export your drivers.
) else (
    echo Restoring drivers, please wait...
    pnputil /add-driver "C:\DriversBackup\*.inf" /subdirs /install
    echo All drivers from C:\DriversBackup have been restored successfully!
)
pause
goto MENU