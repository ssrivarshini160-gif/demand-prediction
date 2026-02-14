# Complete Dependency Installation Guide

## Full Path Commands for Installing Dependencies

### Prerequisites Check

First, verify you have the required tools installed:

```powershell
# Check Node.js (should show version like v18.x.x or higher)
node --version

# Check npm (comes with Node.js)
npm --version

# Check Python (should show version like Python 3.8.x or higher)
python --version

# Check pip (Python package manager)
pip --version
```

---

## Step-by-Step Installation

### Step 1: Navigate to Project Root

Open PowerShell or Command Prompt and navigate to your project directory:

```powershell
# Example path - adjust to your actual location
cd "C:\Users\Srivarshini S\Downloads\demand bakery"
```

---

### Step 2: Install Backend Dependencies (Node.js)

```powershell
# Navigate to backend folder
cd backend

# Install all Node.js packages
npm install

# Verify installation (should show installed packages)
npm list --depth=0

# Return to project root
cd ..
```

**Expected Output:**
- Creates `node_modules` folder in `backend` directory
- Installs: express, mysql2, cors, dotenv, axios, nodemon

**Full Path Example:**
```
C:\Users\Srivarshini S\Downloads\demand bakery\backend> npm install
```

---

### Step 3: Install Frontend Dependencies (Node.js)

```powershell
# Navigate to frontend folder
cd frontend

# Install all Node.js packages
npm install

# Verify installation
npm list --depth=0

# Return to project root
cd ..
```

**Expected Output:**
- Creates `node_modules` folder in `frontend` directory
- Installs: react, react-dom, react-scripts, axios, react-router-dom, chart.js, react-chartjs-2, date-fns

**Full Path Example:**
```
C:\Users\Srivarshini S\Downloads\demand bakery\frontend> npm install
```

---

### Step 4: Install ML Service Dependencies (Python)

```powershell
# Navigate to ml-service folder
cd ml-service

# Install all Python packages
pip install -r requirements.txt

# Alternative if pip doesn't work:
python -m pip install -r requirements.txt

# Or if you have Python 3 specifically:
pip3 install -r requirements.txt

# Verify installation
pip list

# Return to project root
cd ..
```

**Expected Output:**
- Installs: flask, flask-cors, pymysql, python-dotenv, scikit-learn, pandas, numpy, joblib

**Full Path Example:**
```
C:\Users\Srivarshini S\Downloads\demand bakery\ml-service> pip install -r requirements.txt
```

---

## Complete Installation Script (All at Once)

You can run all installations in sequence:

```powershell
# Make sure you're in the project root
cd "C:\Users\Srivarshini S\Downloads\demand bakery"

# Backend
Write-Host "Installing Backend Dependencies..." -ForegroundColor Yellow
cd backend
npm install
cd ..

# Frontend
Write-Host "Installing Frontend Dependencies..." -ForegroundColor Yellow
cd frontend
npm install
cd ..

# ML Service
Write-Host "Installing Python Dependencies..." -ForegroundColor Yellow
cd ml-service
pip install -r requirements.txt
cd ..

Write-Host "All dependencies installed!" -ForegroundColor Green
```

---

## Alternative: Using the Setup Script

You can also use the provided setup script:

```powershell
# Navigate to project root
cd "C:\Users\Srivarshini S\Downloads\demand bakery"

# Run the setup script
.\setup-windows.ps1
```

---

## Verification Commands

After installation, verify everything is installed correctly:

```powershell
# Check backend dependencies
cd backend
npm list --depth=0
cd ..

# Check frontend dependencies
cd frontend
npm list --depth=0
cd ..

# Check Python dependencies
cd ml-service
pip list
cd ..
```

---

## Troubleshooting

### If npm install fails:

```powershell
# Clear npm cache
npm cache clean --force

# Delete node_modules and package-lock.json, then reinstall
cd backend
Remove-Item -Recurse -Force node_modules
Remove-Item package-lock.json
npm install
```

### If pip install fails:

```powershell
# Upgrade pip first
python -m pip install --upgrade pip

# Then install requirements
cd ml-service
pip install -r requirements.txt
```

### If you get permission errors:

```powershell
# Run PowerShell as Administrator, then:
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

### If Python packages fail to install:

```powershell
# Try with user flag
pip install --user -r requirements.txt

# Or use python -m pip
python -m pip install -r requirements.txt
```

---

## Directory Structure After Installation

After successful installation, your project should have:

```
demand bakery/
├── backend/
│   ├── node_modules/          ← Created after npm install
│   ├── package-lock.json      ← Created after npm install
│   └── package.json
├── frontend/
│   ├── node_modules/          ← Created after npm install
│   ├── package-lock.json      ← Created after npm install
│   └── package.json
├── ml-service/
│   ├── models/                ← Created automatically
│   └── requirements.txt
└── ...
```

---

## Expected Installation Time

- Backend: ~30-60 seconds
- Frontend: ~2-5 minutes (React has many dependencies)
- ML Service: ~1-3 minutes

**Total: ~5-10 minutes**

---

## Next Steps After Installation

1. **Set up environment files:**
   ```powershell
   # Copy example files
   Copy-Item backend\.env.example backend\.env
   Copy-Item ml-service\.env.example ml-service\.env
   ```

2. **Edit .env files** with your MySQL credentials

3. **Set up database** (see SETUP.md)

4. **Run the project** (see README.md)

---

## Quick Reference Commands

```powershell
# Project root
cd "C:\Users\Srivarshini S\Downloads\demand bakery"

# Backend install
cd backend && npm install && cd ..

# Frontend install
cd frontend && npm install && cd ..

# ML Service install
cd ml-service && pip install -r requirements.txt && cd ..
```
