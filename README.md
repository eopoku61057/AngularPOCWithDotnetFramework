# WebApplication2 - .NET + Angular Integration

This project integrates a .NET Web API backend with an Angular frontend application.

## Project Structure

- **Root**: .NET Web API application
- **angular-poc/**: Angular frontend application
- **dist/**: Built Angular application (created after build)

## Setup Instructions

### Prerequisites

1. .NET Framework 4.8
2. Node.js and npm
3. Angular CLI (`npm install -g @angular/cli`)

### Building the Angular Application

1. **Option 1: Using the batch file (Windows)**
   ```
   build-angular.bat
   ```

2. **Option 2: Using PowerShell**
   ```
   .\build-angular.ps1
   ```

3. **Option 3: Manual build**
   ```bash
   cd angular-poc
   npm install
   npm run build:dotnet
   ```

### Installing NuGet Packages

The project requires the MVC package. In Visual Studio:
1. Right-click on the project in Solution Explorer
2. Select "Manage NuGet Packages"
3. Install `Microsoft.AspNet.Mvc` version 5.2.9

### Running the Application

1. Build the Angular application using one of the methods above
2. Open the solution in Visual Studio
3. Press F5 or click "Start Debugging"
4. The application will open in your browser

## How It Works

1. **Routing**: The .NET application uses Web API routing to serve the Angular application for all non-API requests
2. **API Calls**: Angular can make HTTP requests to `/api/*` endpoints which are handled by the .NET Web API controllers
3. **Static Files**: The built Angular application is served from the `dist/angular-poc` folder

## Development Workflow

### 🚀 **Quick Start (Recommended)**

1. **Run the full-stack startup script:**
   ```bash
   # PowerShell (Windows) - Full monitoring
   .\start-fullstack.ps1
   
   # Or simple startup
   .\start-dev.ps1
   ```

2. **Open Visual Studio** and press F5 to start the .NET application

3. **Check status anytime:**
   ```bash
   .\check-status.ps1
   ```

### 🔧 **Manual Development**

1. **Frontend Development**: 
   ```bash
   cd angular-poc
   npm start
   ```
   Angular will be available at `http://localhost:4200`

2. **Backend Development**: 
   - Open `WebApplication2.sln` in Visual Studio
   - Press F5 to start debugging
   - .NET will run at `https://localhost:44351`

3. **Integration Testing**: 
   ```bash
   npm run build:dotnet
   ```
   Then test the full integration through the .NET application

### 📱 **Development URLs**

- **Angular Dev Server**: `http://localhost:4200` (for frontend development)
- **.NET Application**: `https://localhost:44351` (for full-stack testing)
- **API Test**: `https://localhost:44351/api/test`

## API Endpoints

- **GET /**: Serves the Angular application
- **GET /api/test**: Test endpoint that returns a hello message
- **GET /api/test/hello/{name}**: Test endpoint with parameter
- **GET /api/{controller}/{id}**: Web API endpoints
- All other routes are handled by Angular routing

## Troubleshooting

- **Angular app not found**: Make sure you've built the Angular application using `npm run build:dotnet`
- **404 errors**: Check that the Web API routing is properly configured
- **HTTP 500.19 errors**: This usually indicates a configuration issue - the simplified setup should resolve this
- **CORS issues**: The Angular app and .NET API run on the same domain, so CORS shouldn't be an issue 