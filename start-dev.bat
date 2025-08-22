@echo off
echo 🚀 Starting Development Environment...
echo.

REM Check if Angular dependencies are installed
if not exist "angular-poc\node_modules" (
    echo 📦 Installing Angular dependencies...
    cd angular-poc
    call npm install
    cd ..
    echo ✅ Dependencies installed!
    echo.
)

REM Build Angular for .NET integration
echo 🔨 Building Angular for .NET integration...
cd angular-poc
call npm run build:dotnet
cd ..
echo ✅ Angular built for .NET!
echo.

echo 🌐 Starting Angular development server on http://localhost:4200...
echo 📱 Angular will be available at: http://localhost:4200
echo.

echo 🔧 For .NET Application:
echo    1. Open WebApplication2.sln in Visual Studio
echo    2. Press F5 or click 'Start Debugging'
echo    3. .NET will run on: https://localhost:44351
echo.

echo 🎯 Development URLs:
echo    Angular Dev Server: http://localhost:4200
echo    .NET Application:  https://localhost:44351
echo    .NET API Test:     https://localhost:44351/api/test
echo.

echo 💡 Tips:
echo    - Use Angular dev server for frontend development
echo    - Use .NET app for full-stack testing
echo    - Changes to Angular will auto-reload at localhost:4200
echo.

REM Start Angular dev server
cd angular-poc
npm start 