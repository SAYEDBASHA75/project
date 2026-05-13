@echo off
REM Run Digital Chit Fund App - Automated Script
REM This script will install dependencies and start the dev server

echo.
echo =====================================
echo  Digital Chit Fund App - Auto Run
echo =====================================
echo.

REM Check if node_modules exists
if not exist "node_modules" (
    echo 📦 Installing dependencies...
    call npm install
    if errorlevel 1 (
        echo ❌ Error installing dependencies
        pause
        exit /b 1
    )
    echo ✅ Dependencies installed successfully
    echo.
)

REM Start dev server
echo ▶️ Starting development server...
echo.
echo 🌐 App will be available at: http://localhost:5173/
echo.
call npm run dev

pause
