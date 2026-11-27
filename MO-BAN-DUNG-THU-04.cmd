@echo off
setlocal
cd /d "%~dp0"
title Ban tin - kho dung thu 0.4
set "PILOT_DATA_DIR=%USERPROFILE%\AppData\Local\BanTinLocal-Pilot-04"
if not exist "%PILOT_DATA_DIR%\bantin.sqlite3" (
    echo Khong tim thay kho dung thu tai: %PILOT_DATA_DIR%
    echo Kiem tra du lieu truoc khi tao kho moi. Khong tu tao kho rong.
    pause
    exit /b 1
)
where python >nul 2>nul
if not errorlevel 1 (
    python -m newsroom --data-dir "%PILOT_DATA_DIR%" --port 8879 --no-refresh
) else (
    py -3 -m newsroom --data-dir "%PILOT_DATA_DIR%" --port 8879 --no-refresh
)
if errorlevel 1 (
    echo.
    echo Khong mo duoc kho dung thu. Kiem tra cong, Python va huong dan.
    pause
)
