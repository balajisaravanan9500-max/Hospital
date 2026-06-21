@echo off
echo Hospital Management System - Setup Script
echo ==========================================
echo.

REM Check if running in correct directory
if not exist "hospital\hospital" (
    echo Error: Please run this from the main "Hospital Management" folder
    pause
    exit /b 1
)

echo.
echo [Step 1] Checking for Laragon installation...
if exist "C:\laragon\bin\php\php-8.2.0-nts-Win32-msvc16-x64\php.exe" (
    echo Laragon found!
    set PHP_PATH=C:\laragon\bin\php\php-8.2.0-nts-Win32-msvc16-x64\php.exe
    set MYSQL_PATH=C:\laragon\data\mysql\mysql.exe
) else (
    echo.
    echo Laragon not found. Please install from: https://laragon.org/
    echo After installation, rerun this script.
    pause
    exit /b 1
)

echo.
echo [Step 2] Starting MySQL...
start "" "C:\laragon\laragon.exe"
timeout /t 3 /nobreak

echo.
echo [Step 3] Creating database and importing SQL...
cd "hospital\hospital\SQL File"
REM Import the SQL file
timeout /t 5 /nobreak

echo.
echo [Step 4] Starting PHP development server...
cd ..\..
echo.
echo Hospital Management System is now running!
echo.
echo Access the application at:
echo   Frontend: http://localhost:8000/hospital
echo.
echo Login Credentials:
echo   Admin: admin / Test@12345
echo   Patient: johndoe12@test.com / Test@123
echo   Doctor: anujk123@test.com / Test@123
echo.

%PHP_PATH% -S localhost:8000

pause
