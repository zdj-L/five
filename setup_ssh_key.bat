@echo off
REM ================================================================
REM  SSH Key Passwordless Login Setup
REM  Run ONCE, then all future ssh/tunnel commands need no password.
REM ================================================================

set "REMOTE_USER=root"
set "REMOTE_HOST=10.168.128.46"
set "KEY_PATH=%USERPROFILE%\.ssh\id_rsa"

echo ========================================================
echo   SSH Passwordless Login Setup Wizard
echo ========================================================
echo.

if not exist "%KEY_PATH%" (
    echo [1/3] Generating SSH key pair (skipped if exists)...
    ssh-keygen -t rsa -b 4096 -f "%KEY_PATH%" -N ""
    if errorlevel 1 (
        echo [ERROR] Key generation failed.
        pause
        exit /b 1
    )
) else (
    echo [1/3] Key pair already exists, skipping.
)

echo.
echo [2/3] Uploading public key to %REMOTE_USER%@%REMOTE_HOST% ...
echo       You need to enter password "xzxxxx" ONE TIME only.
echo.

type "%KEY_PATH%.pub" | ssh %REMOTE_USER%@%REMOTE_HOST% "mkdir -p ~/.ssh && cat >> ~/.ssh/authorized_keys && chmod 600 ~/.ssh/authorized_keys"

if errorlevel 1 (
    echo.
    echo [ERROR] Public key upload failed. Check password or network.
    pause
    exit /b 1
)

echo.
echo [3/3] Verifying passwordless login...
ssh -o BatchMode=yes %REMOTE_USER%@%REMOTE_HOST% "echo SUCCESS: Passwordless login works!"

if errorlevel 1 (
    echo.
    echo [WARN] Verification failed. Check remote authorized_keys permissions.
) else (
    echo.
    echo ========================================================
    echo   Setup complete! No more password prompts.
    echo   Tunnel command: ssh -fN -L 6443:10.158.128.2:6443 %REMOTE_USER%@%REMOTE_HOST%
    echo ========================================================
)

pause