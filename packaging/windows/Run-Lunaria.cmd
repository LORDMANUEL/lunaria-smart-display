@echo off
title Lunaria Smart Display - localhost
echo Starting Lunaria at http://127.0.0.1:8787/
start "Lunaria Smart Display" "%~dp0Lunaria.exe" --listen 127.0.0.1:8787
timeout /t 2 /nobreak >nul
start "" http://127.0.0.1:8787/
echo Close the Lunaria server window or press Ctrl+C there to stop.
