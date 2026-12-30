cls
echo [21] Clear Print Queue & Pending Jobs
net stop spooler
del /Q /F /S "%systemroot%\System32\Spool\Printers\*.*"
net start spooler
echo Print Queue cleared successfully.
pause
goto MENU