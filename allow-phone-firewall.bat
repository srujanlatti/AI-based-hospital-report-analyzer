@echo off
title Clinex - Allow Phone Access (Local Network Only)
echo ================================================================
echo   Clinex - Windows Firewall Configuration for Phone Access
echo ================================================================
echo.

:: Check for Administrator privileges
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo Administrator permissions required. Prompting for elevation...
    powershell -Command "Start-Process '%~dpnx0' -Verb RunAs"
    exit /b
)

echo Allowing frontend access only from devices on the local subnet...
netsh advfirewall firewall delete rule name="Clinex Frontend (Port 5173)" >nul 2>&1
netsh advfirewall firewall delete rule name="Clinex Backend (Port 8000)" >nul 2>&1
netsh advfirewall firewall add rule name="Clinex Frontend (Port 5173)" dir=in action=allow protocol=TCP localport=5173 remoteip=LocalSubnet profile=any
if %errorLevel% neq 0 (
    echo.
    echo [ERROR] Could not add the local-subnet firewall rule.
    pause
    exit /b 1
)

echo.
echo [SUCCESS] Only local-subnet access to the frontend port is allowed.
echo Connect your phone to the same Wi-Fi and scan the QR code shown in Clinex.
echo The API remains private on this PC and is accessed through the frontend proxy.
echo.
echo ================================================================
pause
