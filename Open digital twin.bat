@echo off
rem Opens the UB North Campus Digital Twin from this folder in your web browser.
rem A browser does not let a page opened straight from disk (file://) read its data files, so this
rem starts a small web server for this computer only (http://localhost:8766) and opens the page there.
rem Keep this window open while you use the page. Close it to stop the server.
setlocal
cd /d "%~dp0"
set PORT=8766
set PY=
if exist "C:\Program Files\ladybug_tools\python\python.exe" set PY="C:\Program Files\ladybug_tools\python\python.exe"
if not defined PY if exist "%USERPROFILE%\ladybug_tools\python\python.exe" set PY="%USERPROFILE%\ladybug_tools\python\python.exe"
if not defined PY if exist "%USERPROFILE%\.rhinocode\py39-rh8\python.exe" set PY="%USERPROFILE%\.rhinocode\py39-rh8\python.exe"
if not defined PY (
  where py >nul 2>nul && set PY=py -3
)
if not defined PY (
  for /f "delims=" %%P in ('where python 2^>nul ^| findstr /v /i "WindowsApps"') do if not defined PY set PY="%%P"
)
if not defined PY (
  echo No Python was found on this computer, so the page cannot be opened from this folder.
  echo Use the online version instead, or put this folder on a web host as README.md explains.
  pause
  exit /b 1
)
echo UB North Campus Digital Twin: http://localhost:%PORT%/index.html
echo Keep this window open while you use it. Close it to stop.
echo.
start "" powershell -NoProfile -WindowStyle Hidden -Command "Start-Sleep -Seconds 2; Start-Process 'http://localhost:%PORT%/index.html'"
%PY% -m http.server %PORT% --bind 127.0.0.1
echo.
echo The server stopped. If it said the address is already in use, the page is probably open already:
echo http://localhost:%PORT%/index.html
pause
