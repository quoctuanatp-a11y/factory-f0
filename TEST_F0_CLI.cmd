@echo off
setlocal
cd /d %~dp0

set JOB=FOUNDER_TEST_001

REM 1) Preflight (no PASS needed)
node engine\f0_run.js --mode preflight --jobId %JOB% --file input\LINKS-KIDO-22-10-25.pdf --material Coated --cmyk "40 40 40 40" --sheet "650x940" --trim "210x297" --bleed 3 --gap 5 --printMode STEP_REPEAT
if errorlevel 1 goto :fail

REM 2) Layout (impose = layout-only in commercial v1)
node engine\f0_run.js --mode impose --jobId %JOB% --file input\LINKS-KIDO-22-10-25.pdf --material Coated --cmyk "40 40 40 40" --sheet "650x940" --trim "210x297" --bleed 3 --gap 5 --printMode STEP_REPEAT
if errorlevel 1 goto :fail

REM 3) Export (PASS gate)
node engine\f0_run.js --mode export --jobId %JOB% --file input\LINKS-KIDO-22-10-25.pdf --material Coated --cmyk "40 40 40 40" --sheet "650x940" --trim "210x297" --bleed 3 --gap 5 --printMode STEP_REPEAT --leader_code 123456 --admin_code tuan
if errorlevel 1 goto :fail

echo.
echo OK. Check:
echo   output\files\%JOB%.pdf
echo   output\files\%JOB%.json
echo   output\logs\audit.log
echo   rip\%JOB%.layout.svg
echo   rip\%JOB%.pdf
echo   rip\%JOB%.rip.txt
exit /b 0

:fail
echo.
echo FAILED. Check output\files\%JOB%.json and output\logs\audit.log
exit /b 1
