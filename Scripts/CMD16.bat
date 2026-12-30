cls
echo [16] Reset Network Adapters
netsh interface set interface name="Wi-Fi" admin=disabled 2>nul
netsh interface set interface name="Wi-Fi" admin=enabled 2>nul
netsh interface set interface name="Ethernet" admin=disabled 2>nul
netsh interface set interface name="Ethernet" admin=enabled 2>nul
echo Network Adapters restarted.
pause
goto MENU