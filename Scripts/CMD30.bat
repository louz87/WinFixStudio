cls
echo [30] Clear GPU Shader Cache
rmdir /s /q "%LocalAppData%\D3DSCache" 2>nul
rmdir /s /q "%LocalAppData%\NVIDIA\DXCache" 2>nul
rmdir /s /q "%LocalAppData%\AMD\DxCache" 2>nul
echo Shader Cache cleared successfully.
pause
goto MENU