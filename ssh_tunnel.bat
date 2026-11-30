@echo off
REM ================================================================
REM  SSH Tunnel Script (Passwordless version)
REM  Requires setup_ssh_key.bat to be run first.
REM ================================================================

echo [INFO] Establishing SSH tunnel (background)...
ssh -fN -L 6443:10.158.128.2:6443 root@10.168.128.46

if errorlevel 1 (
    echo [ERROR] Tunnel failed.
    echo If prompted for password, run setup_ssh_key.bat first.
    pause
    exit /b 1
)

echo [OK] Tunnel established: localhost:6443 --> 10.158.128.2:6443
echo.
echo Check tunnel: tasklist ^| findstr ssh
echo Close tunnel: taskkill /F /IM ssh.exe
timeout /t 3