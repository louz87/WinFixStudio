cls
echo [28] Optimize Network Latency for Gaming (Disable Nagle)
reg add "HKLM\SOFTWARE\Microsoft\MSMQ\Parameters" /v "TCPNoDelay" /t REG_DWORD /d 1 /f
echo Nagle's Algorithm disabled for reduced network latency.
pause
goto MENU