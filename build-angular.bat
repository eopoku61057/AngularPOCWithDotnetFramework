@echo off
echo Building Angular application...
cd angular-poc
call npm run build:dotnet
echo Angular build completed!
echo The application is now ready to run from the .NET project.
pause 