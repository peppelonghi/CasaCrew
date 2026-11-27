@echo off
rem Scaffold di codice conforme all'architettura del progetto (brick Mason).
rem Stessi comandi di ./generate: generate feature|screen|repository ... [--json]
rem La logica sta in tool\generate.dart.
setlocal
set "PATH=%PATH%;%LOCALAPPDATA%\Pub\Cache\bin"
where dart >nul 2>nul
if errorlevel 1 (
  echo Dart non trovato: installalo da https://dart.dev/get-dart 1>&2
  exit /b 1
)
dart "%~dp0tool\generate.dart" %*
exit /b %ERRORLEVEL%
