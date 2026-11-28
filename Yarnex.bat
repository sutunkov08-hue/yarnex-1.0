@echo off
rem ЯРНЕКС 1.0 — запуск как программы: окно приложения Chromium без адресной строки
setlocal
set "DIR=%~dp0"
set "PAGE=file:///%DIR:\=/%index.html"

set "CHROME="
for %%P in (
  "%ProgramFiles%\Google\Chrome\Application\chrome.exe"
  "%ProgramFiles(x86)%\Google\Chrome\Application\chrome.exe"
  "%LocalAppData%\Google\Chrome\Application\chrome.exe"
  "%ProgramFiles%\Microsoft\Edge\Application\msedge.exe"
  "%ProgramFiles(x86)%\Microsoft\Edge\Application\msedge.exe"
  "%LocalAppData%\Microsoft\Edge\Application\msedge.exe"
) do (
  if exist %%P set "CHROME=%%~P"
)

if defined CHROME (
  start "" "%CHROME%" --app="%PAGE%" --window-size=1280,800
) else (
  rem Браузер не найден — открываем index.html обычным способом
  start "" "%DIR%index.html"
)
endlocal
