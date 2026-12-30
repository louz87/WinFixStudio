cls
echo [38] Checking Hard Drive Health Status...
echo.
powershell -Command "Get-PhysicalDisk | Select-Object DeviceId, FriendlyName, MediaType, OperationalStatus, HealthStatus"
echo.
pause
goto MENU