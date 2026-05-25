# ==============================================================
#   Robo Learn - PowerShell Server Startup Script
#   Automatically starts the Flask server with network access
# ==============================================================

Write-Host ""
Write-Host "================================================================" -ForegroundColor Cyan
Write-Host "   ROBO LEARN - START SERVER" -ForegroundColor Cyan
Write-Host "================================================================" -ForegroundColor Cyan
Write-Host ""

# Check if Python is installed
try {
    $pythonVersion = python --version 2>&1
    Write-Host "✅ Python found: $pythonVersion" -ForegroundColor Green
} catch {
    Write-Host "❌ ERROR: Python is not installed or not in PATH!" -ForegroundColor Red
    Write-Host "   Please install Python from https://www.python.org" -ForegroundColor Yellow
    Read-Host "Press Enter to exit"
    exit 1
}

# Check if pip requirements are installed
Write-Host ""
Write-Host "Checking dependencies..." -ForegroundColor Yellow
$depsCheck = python -c "import flask, flask_cors" 2>&1
if ($LASTEXITCODE -ne 0) {
    Write-Host "⚠️  Missing dependencies. Installing..." -ForegroundColor Yellow
    pip install -r requirements.txt
}

Write-Host ""
Write-Host "================================================================" -ForegroundColor Cyan
Write-Host "   Starting Server..." -ForegroundColor Cyan
Write-Host "================================================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "💡 The server is starting. When ready, it will show:" -ForegroundColor Magenta
Write-Host "   - Your local IP address" -ForegroundColor Magenta
Write-Host "   - Access URLs for your devices" -ForegroundColor Magenta
Write-Host ""

# Run Python server
python app.py

Write-Host ""
Write-Host "Server stopped. Press Enter to close..." -ForegroundColor Yellow
Read-Host
