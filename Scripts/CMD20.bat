cls
echo [20] Restart Print Spooler Service
net stop spooler
net start spooler
echo Print Spooler service restarted.
pause
goto MENU