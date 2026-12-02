@echo off
rem Windowless entry point for RecompLauncher: %1 is the player's disc image.
rem After an update it is run without one, and setup.ps1 only checks the game is set up.
if "%~1"=="" (
  powershell.exe -NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File "%~dp0setup.ps1" -Prepare
) else (
  powershell.exe -NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -File "%~dp0setup.ps1" -Prepare -Iso %1
)
exit /b %ERRORLEVEL%
