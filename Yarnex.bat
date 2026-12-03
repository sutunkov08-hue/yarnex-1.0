@echo off
chcp 65001 >nul
rem ЯРНЕКС 1.0 — запуск как программы: отдельное окно без вкладок и адресной строки
setlocal EnableExtensions
set "DIR=%~dp0"
set "RUNDIR=%DIR%"

rem Запуск из временной папки архива? Архиватор удалит файлы сразу после
rem закрытия окна архива — поэтому ставим стабильную копию в LocalAppData
set "FROMTEMP="
echo "%DIR%" | find /i "%TEMP%" >nul 2>&1 && set "FROMTEMP=1"
if defined FROMTEMP (
  set "RUNDIR=%LOCALAPPDATA%\Yarnex\"
  if not exist "%LOCALAPPDATA%\Yarnex" mkdir "%LOCALAPPDATA%\Yarnex"
  copy /y "%DIR%index.html" "%RUNDIR%" >nul 2>&1
  copy /y "%DIR%yarnex.ico" "%RUNDIR%" >nul 2>&1
  copy /y "%DIR%Yarnex.bat" "%RUNDIR%" >nul 2>&1
)

rem Файл системы не найден — чаще всего архив не распакован целиком
if not exist "%RUNDIR%index.html" (
  echo.
  echo   ЯРНЕКС 1.0 — файл index.html не найден рядом с Yarnex.bat
  echo.
  echo   Если ты запускал прямо из архива: сначала извлеки ВСЮ папку
  echo   из архива — правый клик по архиву, "Извлечь все...", потом
  echo   открой распакованную папку и запусти Yarnex.bat там.
  echo.
  pause
  endlocal
  exit /b 1
)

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

set "PAGE=file:///%RUNDIR:\=/%index.html"

rem Ярлык «Yarnex 1.0» на рабочем столе — создаём один раз, с иконкой Клаудика
set "PS1=%TEMP%\yarnex-shortcut.ps1"
> "%PS1%" echo $ws = New-Object -ComObject WScript.Shell
>> "%PS1%" echo $d = [Environment]::GetFolderPath('Desktop')
>> "%PS1%" echo $p = "$d\Yarnex 1.0.lnk"
>> "%PS1%" echo if (-not (Test-Path $p)) {
>> "%PS1%" echo   $s = $ws.CreateShortcut($p)
>> "%PS1%" echo   $s.TargetPath = '%RUNDIR%Yarnex.bat'
>> "%PS1%" echo   $s.WorkingDirectory = '%RUNDIR%'
>> "%PS1%" echo   $s.IconLocation = '%RUNDIR%yarnex.ico'
>> "%PS1%" echo   $s.Save()
>> "%PS1%" echo }
powershell -NoProfile -ExecutionPolicy Bypass -File "%PS1%" >nul 2>&1
del "%PS1%" >nul 2>&1

if defined CHROME (
  rem Режим --app: окно программы — без вкладок, адресной строки и панелей браузера
  start "" "%CHROME%" --app="%PAGE%" --window-size=1280,800
) else (
  rem Chrome/Edge не найдены — открываем в браузере по умолчанию
  start "" "%RUNDIR%index.html"
)
endlocal
