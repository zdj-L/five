@echo off
REM ================================================================
REM  SSH Tunnel Auto-Connect (plink)
REM  Usage: Double-click this file. Password is hardcoded below.
REM  Requirement: plink.exe in same folder (download from PuTTY site)
REM ================================================================

set "PLINK=%~dp0plink.exe"

if not exist "%PLINK%" (
    echo [ERROR] plink.exe not found in script folder.
    echo Please download from: https://the.earth.li/~sgtatham/putty/latest/w64/plink.exe
    echo.
    pause
    exit /b 1
)

echo [INFO] Establishing SSH tunnel...
echo [TUNNEL] localhost:6443 --> 10.168.128.46 --> 10.158.128.2:6443
echo.

"%PLINK%" -ssh root@10.168.128.46 -pw xzxxxx -N -L 6443:10.158.128.2:6443

pause