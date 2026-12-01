@echo off
chcp 65001 >nul
cd /d "%~dp0"
if not exist "%~dp0WaterPet.exe" (
    call "%~dp0build_windows.bat"
    if errorlevel 1 exit /b 1
)
start "" "%~dp0WaterPet.exe"
