# Quick Start Guide

## Prerequisites Check
- ✅ Node.js installed? Run: `node --version`
- ✅ Python installed? Run: `python --version`
- ✅ MySQL installed and running? Check MySQL service status

## Quick Setup (5 minutes)

### 1. Database (One-time setup)
```sql
CREATE DATABASE bakery_demand;
```
Then run: `database/schema.sql` and optionally `database/seed.sql`

### 2. Configuration Files

**Backend** (`backend/.env`):
```
DB_HOST=localhost
DB_USER=root
DB_PASSWORD=your_password_here
DB_NAME=bakery_demand
PORT=5000
ML_SERVICE_URL=http://localhost:5001
```

**ML Service** (`ml-service/.env`):
```
DB_HOST=localhost
DB_USER=root
DB_PASSWORD=your_password_here
DB_NAME=bakery_demand
PORT=5001
```

### 3. Install Dependencies

**Terminal 1:**
```bash
cd backend && npm install
```

**Terminal 2:**
```bash
cd ml-service && pip install -r requirements.txt
```

**Terminal 3:**
```bash
cd frontend && npm install
```

### 4. Run All Services

**Terminal 1 (Backend):**
```bash
cd backend && npm start
```

**Terminal 2 (ML Service):**
```bash
cd ml-service && python app.py
```

**Terminal 3 (Frontend):**
```bash
cd frontend && npm start
```

### 5. Access Application
- Frontend: http://localhost:3000
- Backend API: http://localhost:5000/api
- ML Service: http://localhost:5001

## First Steps After Launch

1. Go to **Items** page and verify sample items are loaded
2. Go to **Sales** page and add a few sale records
3. Go to **Predictions** page and generate a prediction
4. Check **Dashboard** to see analytics

## Common Issues

**"Cannot connect to MySQL"**
→ Check MySQL is running and password in .env is correct

**"Port already in use"**
→ Change PORT in .env files

**"Module not found"**
→ Run `npm install` or `pip install -r requirements.txt` again

**"CORS error"**
→ Make sure backend is running on port 5000
