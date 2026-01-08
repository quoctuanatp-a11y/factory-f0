@echo off
setlocal
cd /d %~dp0
echo [1] PREflight...
node engine\f0_run.js --payload test_payload_F0_preflight.json
echo.
echo [2] LAYOUT (impose)...
node engine\f0_run.js --payload test_payload_F0_impose.json
echo.
echo [3] EXPORT (PASS leader=123456 admin=tuan)...
node engine\f0_run.js --payload test_payload_F0_export.json
echo.
echo DONE. Check output\files and rip\
pause
