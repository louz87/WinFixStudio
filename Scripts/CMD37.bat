cls
echo [37] Creating System Restore Point...
powershell -Command "Enable-ComputerRestore -Drive 'C:\'; Checkpoint-Computer -Description 'Manual Restore Point' -RestorePointType 'MODIFY_SETTINGS'"
echo System Restore Point created successfully.
pause
goto MENU