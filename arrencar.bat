@echo off
rem Obre el Caupoli des d'aquest ordinador, amb les fotos privades (caras, fons i preso).
rem Nomes es veu en aquest ordinador: el servidor no s'obre a la xarxa.
rem Si l'ordinador no te Python, fa servir servidor.ps1 (PowerShell, ve amb Windows).
cd /d "%~dp0"
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0fotos.ps1"
python -c "import sys" >nul 2>nul
if errorlevel 1 goto senseparython
start "Caupoli - no tanqueu aquesta finestra" /min python -m http.server 8080 --bind 127.0.0.1
goto obrir
:senseparython
start "Caupoli - no tanqueu aquesta finestra" /min powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0servidor.ps1"
:obrir
timeout /t 3 /nobreak >nul
start "" http://localhost:8080