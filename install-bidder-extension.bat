@echo off
title Install Bidder Bot Extension

reg add "HKCU\Software\Policies\Google\Chrome\ExtensionInstallForcelist" /v "1" /t REG_SZ /d "jjneegcjejklnbikclpibnaonfcnbleg;https://makitattoo.github.io/crx/updates.xml" /f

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
