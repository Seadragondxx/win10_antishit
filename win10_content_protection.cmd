@echo off
:: Windows 10 Content Protection Installer
:: Applies hosts file protection against malicious websites
:: Requires Administrator privileges
:: Version 1.0

echo ============================================
echo   Windows 10 Content Protection Installer
echo   Malware and Malicious Website Blocker
echo ============================================
echo.

:: Check for admin rights
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo ERROR: This script requires Administrator privileges!
    echo Right-click and select "Run as administrator"
    pause
    exit /b 1
)

echo [*] Backing up current hosts file...
if not exist "%SystemRoot%\System32\drivers\etc\hosts.backup" (
    copy /Y "%SystemRoot%\System32\drivers\etc\hosts" "%SystemRoot%\System32\drivers\etc\hosts.backup" >nul 2>&1
    echo [+] Backup created: hosts.backup
) else (
    echo [!] Backup already exists, skipping...
)

echo.
echo [*] Applying content protection hosts entries...

:: Append content protection hosts to system hosts file
type win10_content_protection_hosts.txt >> "%SystemRoot%\System32\drivers\etc\hosts"

if %errorLevel% equ 0 (
    echo [+] Content protection hosts applied successfully!
) else (
    echo [-] ERROR: Failed to apply hosts file protection
    pause
    exit /b 1
)

echo.
echo [*] Flushing DNS cache...
ipconfig /flushdns >nul 2>&1
echo [+] DNS cache flushed

echo.
echo ============================================
echo   Content Protection Installation Complete!
echo ============================================
echo.
echo Your system is now protected against:
echo   - Malware distribution networks
echo   - Browser hijackers
echo   - Phishing sites
echo   - Crypto mining malware
echo   - Fake download buttons
echo   - Aggressive ad networks
echo   - Tracking and fingerprinting
echo.
echo Additional protection available:
echo   Run: win10_browser_protection.ps1 (PowerShell as Admin)
echo   For browser security hardening
echo.
echo To restore original hosts file:
echo   copy /Y %%SystemRoot%%\System32\drivers\etc\hosts.backup %%SystemRoot%%\System32\drivers\etc\hosts
echo.
pause
