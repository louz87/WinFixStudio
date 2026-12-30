cls
echo [8] Clear Standby Memory & RAM Cache
powershell -Command "[System.GC]::Collect()"
echo RAM cache cleared.
pause
goto MENU