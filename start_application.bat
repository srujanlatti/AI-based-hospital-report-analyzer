@echo off
title ClinaxAI - Master Launcher (clinaxai.com)
echo ===================================================================
echo   ClinaxAI - AI-Powered Clinical Report Analyser (clinaxai.com)
echo ===================================================================
echo.
echo [1/3] Launching FastAPI Backend on http://localhost:8000 ...
start "ClinaxAI Backend" cmd /c "%~dp0start_backend.bat"

echo [2/3] Launching React Vite Frontend on http://clinaxai.com:5173 ...
start "ClinaxAI Frontend" cmd /c "%~dp0start_frontend.bat"

echo.
echo [3/3] Waiting 4 seconds for servers to initialize...
timeout /t 4 /nobreak >nul

echo Checking if clinaxai.com is mapped...
findstr /i "clinaxai.com" "%WINDIR%\System32\drivers\etc\hosts" >nul
if %errorLevel% equ 0 (
    echo Opening browser at http://clinaxai.com:5173 ...
    start http://clinaxai.com:5173
) else (
    echo Opening browser at http://localhost:5173 (Run setup-clinaxai-domain.bat to use clinaxai.com) ...
    start http://localhost:5173
)

echo.
echo ===================================================================
echo ClinaxAI servers are running! Keep both command windows open.
echo Swagger API Docs: http://localhost:8000/docs
echo Web Application:  http://clinaxai.com:5173 (or http://localhost:5173)
echo ===================================================================
