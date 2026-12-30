cls
echo Running Full Network Repair Suite...
netsh winsock reset
netsh int ip reset
ipconfig /flushdns
ipconfig /release
ipconfig /renew
echo Network Repair Complete!
pause
goto MENU