@echo off
setlocal
cd /d "%~dp0"

if not exist "run.bat" (
  echo ERROR: NeoForge server is not installed. Run install-windows.ps1 first.
  pause
  exit /b 1
)

if not exist "eula.txt" (
  echo EULA file not found. Run run.bat once to generate eula.txt, read the EULA, then decide whether to accept it.
  pause
  exit /b 1
)

findstr /i /r /c:"^eula=true$" "eula.txt" >nul
if errorlevel 1 (
  echo EULA has not been accepted. Read eula.txt and set eula=true only if you agree.
  pause
  exit /b 1
)

call "run.bat" nogui
exit /b %ERRORLEVEL%
