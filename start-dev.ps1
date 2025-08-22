# Development Startup Script for .NET + Angular
Write-Host "🚀 Starting Development Environment..." -ForegroundColor Green
Write-Host ""

# Check if Angular dependencies are installed
if (-not (Test-Path "angular-poc/node_modules")) {
    Write-Host "📦 Installing Angular dependencies..." -ForegroundColor Yellow
    Set-Location "angular-poc"
    npm install
    Set-Location ".."
    Write-Host "✅ Dependencies installed!" -ForegroundColor Green
    Write-Host ""
}

# Build Angular for .NET integration
Write-Host "🔨 Building Angular for .NET integration..." -ForegroundColor Yellow
Set-Location "angular-poc"
npm run build:dotnet
Set-Location ".."
Write-Host "✅ Angular built for .NET!" -ForegroundColor Green
Write-Host ""

# Start Angular development server
Write-Host "🌐 Starting Angular development server on http://localhost:4200..." -ForegroundColor Cyan
Write-Host "📱 Angular will be available at: http://localhost:4200" -ForegroundColor White
Write-Host ""

# Instructions for .NET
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

# Start Angular dev server
Set-Location "angular-poc"
npm start 