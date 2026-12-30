cls
echo [22] Reset Windows Update Services
net stop wuauserv
net stop bits
net start wuauserv
net start bits
pause
goto MENU