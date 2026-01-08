@echo off
title Factory Brain V4.5

echo ==============================
echo   FACTORY BRAIN V4.5 START
echo ==============================

set ROOT=%~dp0
set NODE=node

set CONFIG=%ROOT%core\engine.config.json
set INPUT=%ROOT%input
set OUTPUT=%ROOT%output

echo Running worker...
echo.

%NODE% "%ROOT%worker\worker.js" ^
  --config "%CONFIG%" ^
  --input "%INPUT%" ^
  --output "%OUTPUT%"

IF ERRORLEVEL 1 (
  echo.
  echo !!! PIPELINE FAIL – CHECK LOG !!!
  pause
  exit /b 1
)

echo.
echo DONE - CHECK OUTPUT FILES
pause
