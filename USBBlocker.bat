@echo off
setlocal

:: Auto-elevation: if not admin, relaunch with UAC
net session >nul 2>&1
if %errorLevel% neq 0 (
    powershell -Command "Start-Process '%~f0' -Verb RunAs"
    exit /b
)

set "PS_SCRIPT=%~dp0USBBlocker.ps1"

if not exist "%PS_SCRIPT%" (
    echo [ERROR] Cannot find USBBlocker.ps1 in %~dp0
    pause
    exit /b 1
)

:menu
cls
echo ============================================
echo        USB Blocker - Launcher
echo ============================================
echo.
echo  Blocks USB sticks / external HDDs / MTP phones
echo  Leaves mouse, keyboard, audio, etc. working
echo.
echo  --------------------------------------------
echo   [1] Show current status
echo   [2] BLOCK USB storage
echo   [3] UNBLOCK USB storage
echo   [4] Open log
echo   [0] Exit
echo  --------------------------------------------
echo.
set /p choice="Choice: "

if "%choice%"=="1" goto status
if "%choice%"=="2" goto block
if "%choice%"=="3" goto unblock
if "%choice%"=="4" goto log
if "%choice%"=="0" exit /b 0
goto menu

:status
cls
powershell -NoProfile -ExecutionPolicy Bypass -File "%PS_SCRIPT%" -Status
echo.
pause
goto menu

:block
cls
echo.
echo [!] You are about to BLOCK all USB sticks and external drives.
echo.
set /p confirm="Confirm? (y/n): "
if /i not "%confirm%"=="y" goto menu
powershell -NoProfile -ExecutionPolicy Bypass -File "%PS_SCRIPT%" -Block
echo.
pause
goto menu

:unblock
cls
echo.
echo [!] You are about to UNBLOCK USB sticks and external drives.
echo.
set /p confirm="Confirm? (y/n): "
if /i not "%confirm%"=="y" goto menu
powershell -NoProfile -ExecutionPolicy Bypass -File "%PS_SCRIPT%" -Unblock
echo.
pause
goto menu

:log
set "LOGFILE=%~dp0usbblocker.log"
if exist "%LOGFILE%" (
    notepad "%LOGFILE%"
) else (
    echo No log present yet.
    pause
)
goto menu
