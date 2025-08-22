# Full-Stack Development Startup Script
Write-Host "🚀 Starting Full-Stack Development Environment..." -ForegroundColor Green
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

# Step 1: Check and install Angular dependencies
if (-not (Test-Path "angular-poc/node_modules")) {
    Write-Host "📦 Installing Angular dependencies..." -ForegroundColor Yellow
    Set-Location "angular-poc"
    npm install
    Set-Location ".."
    Write-Host "✅ Dependencies installed!" -ForegroundColor Green
    Write-Host ""
}

# Step 2: Build Angular for .NET integration
Write-Host "🔨 Building Angular for .NET integration..." -ForegroundColor Yellow
Set-Location "angular-poc"
npm run build:dotnet
Set-Location ".."
Write-Host "✅ Angular built for .NET!" -ForegroundColor Green
Write-Host ""

# Step 3: Check current status
Write-Host "🔍 Checking current application status..." -ForegroundColor Cyan
Write-Host ""

# Check Angular dev server
$angularRunning = Test-Port -Port 4200
if ($angularRunning) {
    Write-Host "✅ Angular Dev Server: RUNNING on port 4200" -ForegroundColor Green
} else {
    Write-Host "❌ Angular Dev Server: NOT RUNNING on port 4200" -ForegroundColor Red
}

# Check .NET application
$dotnetRunning = Test-DotNetApp
if ($dotnetRunning) {
    Write-Host "✅ .NET Application: RUNNING on https://localhost:44351" -ForegroundColor Green
} else {
    Write-Host "❌ .NET Application: NOT RUNNING on https://localhost:44351" -ForegroundColor Red
}

Write-Host ""

# Step 4: Start Angular dev server if not running
if (-not $angularRunning) {
    Write-Host "🌐 Starting Angular development server..." -ForegroundColor Yellow
    Write-Host "📱 Angular will be available at: http://localhost:4200" -ForegroundColor White
    Write-Host ""
    
    # Start Angular in background
    Start-Process powershell -ArgumentList "-NoExit", "-Command", "cd '$PWD\angular-poc'; npm start"
    
    Write-Host "✅ Angular dev server started in new terminal!" -ForegroundColor Green
    Write-Host ""
} else {
    Write-Host "ℹ️  Angular dev server is already running" -ForegroundColor Blue
    Write-Host ""
}

# Step 5: Instructions for .NET
Write-Host "🔧 For .NET Application:" -ForegroundColor Magenta
Write-Host "   1. Open WebApplication2.sln in Visual Studio" -ForegroundColor White
Write-Host "   2. Press F5 or click 'Start Debugging'" -ForegroundColor White
Write-Host "   3. .NET will run on: https://localhost:44351" -ForegroundColor White
Write-Host ""

Write-Host "🎯 Development URLs:" -ForegroundColor Green
Write-Host "   Angular Dev Server: http://localhost:4200" -ForegroundColor Cyan
Write-Host "   .NET Application:  https://localhost:44351" -ForegroundColor Cyan
Write-Host "   .NET API Test:     https://localhost:44351/api/test" -ForegroundColor Cyan
Write-Host ""

Write-Host "💡 Tips:" -ForegroundColor Yellow
Write-Host "   - Use Angular dev server for frontend development" -ForegroundColor White
Write-Host "   - Use .NET app for full-stack testing" -ForegroundColor White
Write-Host "   - Changes to Angular will auto-reload at localhost:4200" -ForegroundColor White
Write-Host ""

# Step 6: Monitor status
Write-Host "🔄 Monitoring application status..." -ForegroundColor Cyan
Write-Host "Press Ctrl+C to stop monitoring" -ForegroundColor Gray
Write-Host ""

while ($true) {
    $angularRunning = Test-Port -Port 4200
    $dotnetRunning = Test-DotNetApp
    
    $status = @()
    if ($angularRunning) { $status += "✅ Angular" } else { $status += "❌ Angular" }
    if ($dotnetRunning) { $status += "✅ .NET" } else { $status += "❌ .NET" }
    
    $statusText = $status -join " | "
    Write-Host "Status: $statusText" -NoNewline
    Write-Host "`r" -NoNewline
    
    Start-Sleep -Seconds 5
} 