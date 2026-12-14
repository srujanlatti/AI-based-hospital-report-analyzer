@echo off
title ClinaxAI - Frontend Development Server
echo ===================================================
echo Starting ClinaxAI Frontend (Vite on Port 5173)
echo URL: http://clinaxai.com:5173 or http://localhost:5173
echo ===================================================
cd /d "%~dp0frontend"
npm.cmd run dev -- --host 0.0.0.0
pause
