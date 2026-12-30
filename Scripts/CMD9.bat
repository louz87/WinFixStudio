cls
echo [9] Generate Battery Health Report
powercfg /batteryreport /output "C:\battery_report.html"
echo Report created at C:\battery_report.html
start C:\battery_report.html
pause
goto MENU