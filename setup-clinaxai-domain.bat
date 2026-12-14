@echo off
title ClinaxAI - Map Domain clinaxai.com
echo ================================================================
echo   ClinaxAI - Local Domain Setup (clinaxai.com)
echo ================================================================
echo.

:: Check for Administrator privileges
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo Administrator permissions required. Prompting for elevation...
    powershell -Command "Start-Process '%~dpnx0' -Verb RunAs"
    exit /b
)

:: Check if clinaxai.com already exists in hosts file
findstr /i "clinaxai.com" "%WINDIR%\System32\drivers\etc\hosts" >nul
if %errorLevel% equ 0 (
    echo [OK] clinaxai.com is already mapped in your Windows hosts file!
) else (
    echo Mapping clinaxai.com and www.clinaxai.com to 127.0.0.1...
    echo. >> "%WINDIR%\System32\drivers\etc\hosts"
    echo # ClinaxAI Local Domain Mapping >> "%WINDIR%\System32\drivers\etc\hosts"
    echo 127.0.0.1 clinaxai.com >> "%WINDIR%\System32\drivers\etc\hosts"
    echo 127.0.0.1 www.clinaxai.com >> "%WINDIR%\System32\drivers\etc\hosts"
    echo [SUCCESS] Domain successfully added to hosts file!
)

echo.
echo ================================================================
echo Setup Complete!
echo You can now browse ClinaxAI at: http://clinaxai.com:5173
echo ================================================================
echo.
pause
