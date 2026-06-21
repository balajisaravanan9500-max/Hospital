@echo off
REM Hospital Management System - Quick Start Script
REM This script will install PHP and start the server

cls
echo.
echo ========================================
echo  Hospital Management System - Quick Run
echo ========================================
echo.

REM Check if PHP is installed
where php >nul 2>nul
if %errorlevel% equ 0 (
    echo [✓] PHP is installed
    goto START_SERVER
)

REM Try common installation paths
if exist "C:\xampp\php\php.exe" (
    set PHP_PATH=C:\xampp\php\php.exe
    echo [✓] Found XAMPP PHP
    goto START_SERVER
)

if exist "C:\wamp\bin\php\php.exe" (
    set PHP_PATH=C:\wamp\bin\php\php.exe
    echo [✓] Found WAMP PHP
    goto START_SERVER
)

if exist "C:\laragon\bin\php\php.exe" (
    set PHP_PATH=C:\laragon\bin\php\php.exe
    echo [✓] Found Laragon PHP
    goto START_SERVER
)

REM If no PHP found, show error
echo.
echo [✗] PHP is not installed!
echo.
echo Quick solutions:
echo.
echo 1. Install XAMPP (Easiest - includes Apache, MySQL, PHP)
echo    Download: https://www.apachefriends.org/download.html
echo.
echo 2. Install PHP from Windows Store
echo    Search "PHP" in Microsoft Store
echo.
echo 3. Install from php.net
echo    Download: https://www.php.net/downloads
echo.
echo After installation, run this script again.
echo.
pause
exit /b 1

:START_SERVER
echo.
echo [→] Starting PHP Development Server...
echo.
echo Server Details:
echo   URL: http://localhost:8000/
echo   Project: %cd%\hospital\hospital
echo.
echo Press CTRL+C to stop the server
echo.

if defined PHP_PATH (
    "%PHP_PATH%" -S localhost:8000 -t "%cd%\hospital\hospital"
) else (
    php -S localhost:8000 -t "%cd%\hospital\hospital"
)
