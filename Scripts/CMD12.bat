cls
echo [12] Flushing DNS & NetBIOS Cache...
ipconfig /flushdns
nbtstat -R
nbtstat -RR
echo DNS and NetBIOS cache flushed.
pause
goto MENU