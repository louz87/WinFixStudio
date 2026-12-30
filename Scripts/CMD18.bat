cls
echo [18] Restart Windows Audio Services
net stop AudioSrv
net stop AudioEndpointBuilder
net start AudioEndpointBuilder
net start AudioSrv
echo Audio Services restarted successfully.
pause
goto MENU