@echo off
rem Launches Gamepad Sax as a standalone app window with sound enabled immediately
set "HTML=%~dp0index.html"
set "URL=file:///%HTML:\=/%"
set "PROFILE=%LOCALAPPDATA%\tfy-gamepad-sax\profile"
set "BR="
if exist "%ProgramFiles%\Google\Chrome\Application\chrome.exe" set "BR=%ProgramFiles%\Google\Chrome\Application\chrome.exe"
if not defined BR if exist "%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe" set "BR=%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe"
if not defined BR if exist "%ProgramFiles%\Microsoft\Edge\Application\msedge.exe" set "BR=%ProgramFiles%\Microsoft\Edge\Application\msedge.exe"
if not defined BR (
  start "" "%HTML%"
  exit /b
)
start "" "%BR%" --app="%URL%" --user-data-dir="%PROFILE%" --autoplay-policy=no-user-gesture-required --window-size=1400,880 --no-first-run --no-default-browser-check
