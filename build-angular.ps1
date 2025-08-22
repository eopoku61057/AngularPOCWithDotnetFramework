Write-Host "Building Angular application..." -ForegroundColor Green
Set-Location "angular-poc"
npm run build:dotnet
Write-Host "Angular build completed!" -ForegroundColor Green
Write-Host "The application is now ready to run from the .NET project." -ForegroundColor Yellow
Set-Location ".."
Read-Host "Press Enter to continue" 