cls
echo [31] Optimizing Pagefile / Virtual Memory Management...
wmic computersystem where name="%computername%" set AutomaticManagedPagefile=True
echo Virtual memory management set to automatic system control.
pause
goto MENU