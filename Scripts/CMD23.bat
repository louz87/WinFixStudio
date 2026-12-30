cls
echo [23] Clear Windows Update Download Cache
net stop wuauserv
rmdir /s /q "%systemroot%\SoftwareDistribution\Download"
net start wuauserv
echo Windows Update cache cleared successfully.
pause
goto MENU