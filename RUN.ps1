# Hospital Management System - Quick Start Script
# Run this to automatically start the project

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Hospital Management System - Quick Run" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Check if PHP is available
$phpFound = $false
$phpPath = ""

# Check PATH
try {
    $phpVersion = php --version 2>$null
    if ($phpVersion) {
        $phpFound = $true
        $phpPath = "php"
        Write-Host "[✓] PHP found in PATH" -ForegroundColor Green
        Write-Host "$phpVersion" -ForegroundColor Green
    }
}
catch { }

# Check common paths
$commonPaths = @(
    "C:\xampp\php\php.exe",
    "C:\wamp\bin\php\*\php.exe",
    "C:\laragon\bin\php\*\php.exe",
    "C:\php\php.exe"
)

if (!$phpFound) {
    foreach ($path in $commonPaths) {
        $found = Get-Item $path -ErrorAction SilentlyContinue
        if ($found) {
            $phpPath = $found[0].FullName
            $phpFound = $true
            Write-Host "[✓] PHP found at: $phpPath" -ForegroundColor Green
            & $phpPath --version
            break
        }
    }
}

if (!$phpFound) {
    Write-Host "[✗] PHP is not installed" -ForegroundColor Red
    Write-Host ""
    Write-Host "Quick install options:" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "Option 1: XAMPP (Easiest - all-in-one)" -ForegroundColor Cyan
    Write-Host "  Download: https://www.apachefriends.org/download.html" -ForegroundColor White
    Write-Host "  Then: Add C:\xampp\php to Windows PATH" -ForegroundColor White
    Write-Host ""
    Write-Host "Option 2: Windows Store (Quick)" -ForegroundColor Cyan
    Write-Host "  Search 'PHP' in Microsoft Store and install" -ForegroundColor White
    Write-Host ""
    Write-Host "Option 3: Standalone PHP" -ForegroundColor Cyan
    Write-Host "  Download: https://www.php.net/downloads" -ForegroundColor White
    Write-Host ""
    Write-Host "After installing, run this script again." -ForegroundColor Yellow
    Write-Host ""
    pause
    exit 1
}

# Start the server
Write-Host ""
Write-Host "[→] Starting PHP Development Server..." -ForegroundColor Cyan
Write-Host ""
Write-Host "Server Details:" -ForegroundColor Green
Write-Host "  URL: http://localhost:8000/" -ForegroundColor White
Write-Host "  Project: $PSScriptRoot\hospital\hospital" -ForegroundColor White
Write-Host ""
Write-Host "Login Credentials:" -ForegroundColor Green
Write-Host "  Admin: admin / Test@12345" -ForegroundColor White
Write-Host "  Patient: johndoe12@test.com / Test@123" -ForegroundColor White
Write-Host "  Doctor: anujk123@test.com / Test@123" -ForegroundColor White
Write-Host ""
Write-Host "Press CTRL+C to stop the server" -ForegroundColor Yellow
Write-Host ""

# Start server
if ($phpPath -eq "php") {
    php -S localhost:8000 -t "$PSScriptRoot\hospital\hospital"
}
else {
    & $phpPath -S localhost:8000 -t "$PSScriptRoot\hospital\hospital"
}
