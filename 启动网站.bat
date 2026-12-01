@echo off
setlocal
cd /d "%~dp0"
set PORT=8766

where py >nul 2>nul
if not errorlevel 1 goto usepy
where python >nul 2>nul
if not errorlevel 1 goto usepython
echo.
echo   [ERROR] Python 3 not found. Please install Python 3 first.
echo.
pause
exit /b 1

:usepy
set PY=py -3
goto run

:usepython
set PY=python
goto run

:run
echo.
echo   资本主义现实主义 · 电子书展示站
echo   ------------------------------------
echo   地址: http://127.0.0.1:%PORT%/
echo   关闭本窗口即停止服务。
echo.
start "" cmd /c "timeout /t 2 >nul & start http://127.0.0.1:%PORT%/index.html"
%PY% -m http.server %PORT% --bind 127.0.0.1
echo.
echo   服务已停止。
pause
