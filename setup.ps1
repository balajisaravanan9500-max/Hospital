# Hospital Management System - Automated Setup Script for XAMPP
# Run this in PowerShell as Administrator

param(
    [string]$XamppPath = "C:\xampp",
    [string]$ProjectPath = (Get-Location),
    [string]$DatabaseName = "hms",
    [string]$MySQLUser = "root",
    [string]$MySQLPassword = ""
)

Write-Host "=====================================" -ForegroundColor Cyan
Write-Host "Hospital Management System Setup" -ForegroundColor Cyan
Write-Host "=====================================" -ForegroundColor Cyan
Write-Host ""

# Check XAMPP installation
if (!(Test-Path "$XamppPath\htdocs")) {
    Write-Host "ERROR: XAMPP not found at $XamppPath" -ForegroundColor Red
    Write-Host "Please download XAMPP from: https://www.apachefriends.org/download.html" -ForegroundColor Yellow
    exit 1
}

Write-Host "[✓] XAMPP found at: $XamppPath" -ForegroundColor Green

# Copy project to htdocs
$SourcePath = Join-Path $ProjectPath "hospital"
$DestPath = Join-Path $XamppPath "htdocs\hospital"

if (Test-Path $SourcePath\hospital) {
    Write-Host ""
    Write-Host "[→] Copying project files to XAMPP..."
    
    if (Test-Path $DestPath) {
        Remove-Item $DestPath -Recurse -Force -ErrorAction SilentlyContinue
    }
    
    Copy-Item -Path (Join-Path $SourcePath "hospital") -Destination $DestPath -Recurse -Force
    Write-Host "[✓] Project copied successfully" -ForegroundColor Green
} else {
    Write-Host "ERROR: Hospital project not found in: $SourcePath" -ForegroundColor Red
    exit 1
}

# Check if MySQL is running
Write-Host ""
Write-Host "[→] Checking MySQL status..."

$MySQLPath = Join-Path $XamppPath "mysql\bin\mysql.exe"
if (!(Test-Path $MySQLPath)) {
    Write-Host "WARNING: MySQL executable not found" -ForegroundColor Yellow
    Write-Host "Please start MySQL in XAMPP Control Panel manually" -ForegroundColor Yellow
} else {
    Write-Host "[✓] MySQL found" -ForegroundColor Green
}

# Create database and import SQL
Write-Host ""
Write-Host "[→] Setting up database..."

$SqlFile = Join-Path $ProjectPath "hospital\hospital\SQL File\hms.sql"
if (Test-Path $SqlFile) {
    try {
        # Create database
        & $MySQLPath -u $MySQLUser -p$MySQLPassword -e "CREATE DATABASE IF NOT EXISTS $DatabaseName;"
        Write-Host "[✓] Database '$DatabaseName' created" -ForegroundColor Green
        
        # Import SQL
        Get-Content $SqlFile | & $MySQLPath -u $MySQLUser -p$MySQLPassword $DatabaseName
        Write-Host "[✓] Database imported successfully" -ForegroundColor Green
    } catch {
        Write-Host "[!] Could not import database automatically" -ForegroundColor Yellow
        Write-Host "Please import manually using phpMyAdmin:" -ForegroundColor Yellow
        Write-Host "  1. Open http://localhost/phpmyadmin" -ForegroundColor Yellow
        Write-Host "  2. Create database 'hms'" -ForegroundColor Yellow
        Write-Host "  3. Import: $SqlFile" -ForegroundColor Yellow
    }
} else {
    Write-Host "WARNING: SQL file not found at: $SqlFile" -ForegroundColor Yellow
}

# Display completion message
Write-Host ""
Write-Host "=====================================" -ForegroundColor Cyan
Write-Host "Setup Complete!" -ForegroundColor Green
Write-Host "=====================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "Next Steps:" -ForegroundColor Cyan
Write-Host "1. Start Apache & MySQL in XAMPP Control Panel" -ForegroundColor White
Write-Host "2. Open browser and visit: http://localhost/hospital/" -ForegroundColor White
Write-Host ""
Write-Host "Login Credentials:" -ForegroundColor Cyan
Write-Host "  Admin:  admin / Test@12345" -ForegroundColor White
Write-Host "  Patient: johndoe12@test.com / Test@123" -ForegroundColor White
Write-Host "  Doctor: anujk123@test.com / Test@123" -ForegroundColor White
Write-Host ""
Write-Host "Documentation: See SETUP_GUIDE.md" -ForegroundColor Cyan
Write-Host ""
