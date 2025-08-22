# Application Status Checker
Write-Host "🔍 Checking Application Status..." -ForegroundColor Cyan
Write-Host ""

# Function to check if port is in use
function Test-Port {
    param([int]$Port)
    try {
        $connection = Get-NetTCPConnection -LocalPort $Port -ErrorAction SilentlyContinue
        return $connection -ne $null
    }
    catch {
        return $false
    }
}

# Function to check .NET application status
function Test-DotNetApp {
    try {
        $response = Invoke-WebRequest -Uri "https://localhost:44351/api/test" -UseBasicParsing -TimeoutSec 5 -ErrorAction SilentlyContinue
        return $response.StatusCode -eq 200
    }
    catch {
        return $false
    }
}

# Check Angular dev server
$angularRunning = Test-Port -Port 4200
if ($angularRunning) {
    Write-Host "✅ Angular Dev Server: RUNNING on port 4200" -ForegroundColor Green
    Write-Host "   📱 URL: http://localhost:4200" -ForegroundColor White
} else {
    Write-Host "❌ Angular Dev Server: NOT RUNNING on port 4200" -ForegroundColor Red
    Write-Host "   💡 Start with: cd angular-poc && npm start" -ForegroundColor Gray
}

Write-Host ""

# Check .NET application
$dotnetRunning = Test-DotNetApp
if ($dotnetRunning) {
    Write-Host "✅ .NET Application: RUNNING on https://localhost:44351" -ForegroundColor Green
    Write-Host "   🔧 URL: https://localhost:44351" -ForegroundColor White
    Write-Host "   📡 API Test: https://localhost:44351/api/test" -ForegroundColor White
} else {
    Write-Host "❌ .NET Application: NOT RUNNING on https://localhost:44351" -ForegroundColor Red
    Write-Host "   💡 Start with: Open Visual Studio and press F5" -ForegroundColor Gray
}

Write-Host ""

# Summary
if ($angularRunning -and $dotnetRunning) {
    Write-Host "🎉 FULL-STACK ENVIRONMENT IS RUNNING!" -ForegroundColor Green
    Write-Host "   Both Angular and .NET applications are active" -ForegroundColor White
} elseif ($angularRunning -or $dotnetRunning) {
    Write-Host "⚠️  PARTIAL ENVIRONMENT RUNNING" -ForegroundColor Yellow
    Write-Host "   Some applications are running, others need to be started" -ForegroundColor White
} else {
    Write-Host "🚫 NO APPLICATIONS RUNNING" -ForegroundColor Red
    Write-Host "   Start your development environment" -ForegroundColor White
}

Write-Host ""
Write-Host "💡 Quick Commands:" -ForegroundColor Cyan
Write-Host "   Check Status: .\check-status.ps1" -ForegroundColor White
Write-Host "   Start Full-Stack: .\start-fullstack.ps1" -ForegroundColor White
Write-Host "   Start Angular Only: cd angular-poc && npm start" -ForegroundColor White 