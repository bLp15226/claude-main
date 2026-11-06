@echo off
setlocal
title Claude phone link - BACKUP (leave this window open)
cd /d "%~dp0"

REM ================================================================
REM  BACKUP phone link: the Claude Code command-line Remote Control
REM  server for this folder. The everyday way is the Claude desktop
REM  app - see docs\phone-remote-control.md. Use this only as a backup.
REM
REM  Double-click this file in File Explorer. Leave the window open
REM  while Ben is away. Close the window to stop it.
REM
REM  Notes (verified 2026-11-05 on this machine, CLI 2.1.268):
REM  - "claude" is claude.cmd, itself a batch file, so it MUST be run
REM    with CALL. The old version ran it without CALL, so this script
REM    ended the moment claude exited: "pause" never ran and the
REM    window vanished on any error.
REM  - "claude rc" needs the command-line tool's OWN claude.ai sign-in,
REM    separate from the desktop app's. That sign-in had silently
REM    expired (refresh token ran out around 2026-10-01), which is why
REM    "You must be logged in to use Remote Control" every time.
REM  - "claude rc --help" does NOT print help in 2.1.268; it starts rc.
REM ================================================================

where claude >nul 2>nul
if errorlevel 1 goto :no_cli

:check_login
call claude auth status 2>nul | findstr /r /c:"loggedIn.: *true" >nul
if errorlevel 1 goto :signed_out

:run
cls
echo.
echo   PHONE LINK (BACKUP) IS RUNNING on %COMPUTERNAME%
echo   Folder: %CD%
echo.
echo   - Leave this window open while Ben is away.
echo   - If it asks "Enable Remote Control? (y/n)", type y and press Enter.
echo   - If it asks you to choose 1 or 2, just press Enter.
echo   - To stop it: close this window.
echo.
call claude rc --spawn=same-dir --remote-control-session-name-prefix=phone-link
echo.
echo   The phone link stopped at %TIME%.
echo   It restarts by itself in 30 seconds. To stop for good, close this window.
timeout /t 30
goto :check_login

:signed_out
echo.
echo   ================================================================
echo    The BACKUP phone link is signed out, so it can't start.
echo   ================================================================
echo.
echo   Easiest fix: close this window and use the Claude app instead.
echo   The steps are in docs\phone-remote-control.md (the printed page).
echo.
echo   To sign this backup in (Ben's Claude account, about 1 minute):
echo     1. Press any key. A sign-in page opens in the web browser.
echo     2. Sign in to Ben's Claude account and click Authorize.
echo     3. Come back to this window. It starts by itself.
echo.
pause
call claude auth login --claudeai
call claude auth status 2>nul | findstr /r /c:"loggedIn.: *true" >nul
if errorlevel 1 goto :still_signed_out
goto :run

:still_signed_out
echo.
echo   Still signed out. Close this window and use the Claude app steps
echo   instead (docs\phone-remote-control.md).
echo.
pause
exit /b 1

:no_cli
echo.
echo   This computer can't find the "claude" command. Close this window
echo   and use the Claude app steps instead (docs\phone-remote-control.md).
echo.
pause
exit /b 1
