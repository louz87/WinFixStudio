cls
echo [19] Reset Audio Configuration
powershell -Command "Get-Service Audiosrv | Restart-Service -Force"
echo Audio system re-initialized.
pause
goto MENU