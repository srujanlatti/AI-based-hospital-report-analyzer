@echo off
title ClinaxAI - Backend Server
echo ===================================================
echo Starting ClinaxAI Backend (FastAPI on Port 8000)
echo API Docs: http://localhost:8000/docs
echo ===================================================
cd /d "%~dp0backend"
call .\venv\Scripts\activate.bat
python -m uvicorn app.main:app --reload --host 127.0.0.1 --port 8000
pause
