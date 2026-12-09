@echo off
cd /d "%~dp0"
start "Cradle Archive" http://localhost:8080
py -3 -m http.server 8080
if errorlevel 1 python -m http.server 8080
