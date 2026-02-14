# Windows Setup Script for Bakery Demand Prediction Project
# Run this script in PowerShell (as Administrator if needed)

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "Bakery Demand Prediction - Setup Script" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Check Node.js
Write-Host "Checking Node.js..." -ForegroundColor Yellow
try {
    $nodeVersion = node --version
    Write-Host "✓ Node.js found: $nodeVersion" -ForegroundColor Green
} catch {
    Write-Host "✗ Node.js not found. Please install from https://nodejs.org/" -ForegroundColor Red
    exit 1
}

# Check Python
Write-Host "Checking Python..." -ForegroundColor Yellow
try {
    $pythonVersion = python --version
    Write-Host "✓ Python found: $pythonVersion" -ForegroundColor Green
} catch {
    Write-Host "✗ Python not found. Please install from https://www.python.org/" -ForegroundColor Red
    exit 1
}

# Check MySQL (optional check)
Write-Host "Checking MySQL..." -ForegroundColor Yellow
Write-Host "Note: Make sure MySQL is installed and running" -ForegroundColor Yellow
Write-Host ""

# Install Backend Dependencies
Write-Host "Installing Backend Dependencies..." -ForegroundColor Yellow
Set-Location backend
if (Test-Path "node_modules") {
    Write-Host "Backend node_modules already exists, skipping..." -ForegroundColor Yellow
} else {
    npm install
    if ($LASTEXITCODE -ne 0) {
        Write-Host "✗ Backend installation failed" -ForegroundColor Red
        exit 1
    }
}
Set-Location ..

# Create Backend .env if it doesn't exist
if (-not (Test-Path "backend\.env")) {
    Copy-Item "backend\.env.example" "backend\.env" -ErrorAction SilentlyContinue
    Write-Host "✓ Created backend\.env file. Please update it with your MySQL credentials." -ForegroundColor Green
}

# Install Frontend Dependencies
Write-Host "Installing Frontend Dependencies..." -ForegroundColor Yellow
Set-Location frontend
if (Test-Path "node_modules") {
    Write-Host "Frontend node_modules already exists, skipping..." -ForegroundColor Yellow
} else {
    npm install
    if ($LASTEXITCODE -ne 0) {
        Write-Host "✗ Frontend installation failed" -ForegroundColor Red
        exit 1
    }
}
Set-Location ..

# Install Python Dependencies
Write-Host "Installing Python Dependencies..." -ForegroundColor Yellow
Set-Location ml-service
pip install -r requirements.txt
if ($LASTEXITCODE -ne 0) {
    Write-Host "✗ Python dependencies installation failed" -ForegroundColor Red
    exit 1
}
Set-Location ..

# Create ML Service .env if it doesn't exist
if (-not (Test-Path "ml-service\.env")) {
    Copy-Item "ml-service\.env.example" "ml-service\.env" -ErrorAction SilentlyContinue
    Write-Host "✓ Created ml-service\.env file. Please update it with your MySQL credentials." -ForegroundColor Green
}

# Create models directory
New-Item -ItemType Directory -Force -Path "ml-service\models" | Out-Null

Write-Host ""
Write-Host "========================================" -ForegroundColor Green
Write-Host "Setup Complete!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""
Write-Host "Next Steps:" -ForegroundColor Cyan
Write-Host "1. Set up MySQL database (see SETUP.md)" -ForegroundColor White
Write-Host "2. Update backend\.env with your MySQL credentials" -ForegroundColor White
Write-Host "3. Update ml-service\.env with your MySQL credentials" -ForegroundColor White
Write-Host "4. Run the database schema: database\schema.sql" -ForegroundColor White
Write-Host "5. (Optional) Seed sample data: database\seed.sql" -ForegroundColor White
Write-Host ""
Write-Host "To start the project, open 3 terminals:" -ForegroundColor Cyan
Write-Host "  Terminal 1: cd backend && npm start" -ForegroundColor White
Write-Host "  Terminal 2: cd ml-service && python app.py" -ForegroundColor White
Write-Host "  Terminal 3: cd frontend && npm start" -ForegroundColor White
Write-Host ""
