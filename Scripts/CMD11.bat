cls
echo [11] Resetting Windows Search Indexer...
net stop "wsearch" 2>nul
powershell -Command "Set-Service -Name 'wsearch' -StartupType Automatic"
net start "wsearch" 2>nul
echo Search Index service reset.
pause
goto MENU