#!/usr/bin/env pwsh
# Run Digital Chit Fund App - PowerShell Automated Script

Write-Host ""
Write-Host "=====================================" -ForegroundColor Cyan
Write-Host " Digital Chit Fund App - Auto Run" -ForegroundColor Cyan
Write-Host "=====================================" -ForegroundColor Cyan
Write-Host ""

# Check if node_modules exists
if (-not (Test-Path "node_modules")) {
    Write-Host "📦 Installing dependencies..." -ForegroundColor Yellow
    Write-Host ""
    
    npm install
    
    if ($LASTEXITCODE -ne 0) {
        Write-Host "❌ Error installing dependencies" -ForegroundColor Red
        pause
        exit 1
    }
    
    Write-Host "✅ Dependencies installed successfully" -ForegroundColor Green
    Write-Host ""
}

# Start dev server
Write-Host "▶️ Starting development server..." -ForegroundColor Yellow
Write-Host ""
Write-Host "🌐 App will be available at: http://localhost:5173/" -ForegroundColor Green
Write-Host ""

npm run dev

pause
