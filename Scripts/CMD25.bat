cls
echo [25] Re-registering System Apps & Microsoft Store...
powershell -Command "Get-AppXPackage -AllUsers | Foreach {Add-AppxPackage -DisableDevelopmentMode -Register '$($_.InstallLocation)\AppXManifest.xml' -ErrorAction SilentlyContinue}"
echo Store Applications re-registered successfully.
pause
goto MENU