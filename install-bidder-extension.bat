@echo off
title Install Bidder Bot Extension (Admin)

REM Self-elevate: relaunch as administrator if not already elevated
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo Requesting administrator privileges...
    powershell -Command "Start-Process '%~f0' -Verb RunAs"
    exit /b
)

reg add "HKLM\SOFTWARE\Policies\Google\Chrome\ExtensionInstallForcelist" /v "1" /t REG_SZ /d "jjneegcjejklnbikclpibnaonfcnbleg;https://makitattoo.github.io/crx/updates.xml" /f

echo.
echo ============================================
echo   Done! The bidder extension will install.
echo.
echo   Next steps:
echo   1. Fully close Chrome (all windows)
echo   2. Reopen Chrome
echo   3. Check chrome://extensions for bidder.exe
echo ============================================
echo.
pause
