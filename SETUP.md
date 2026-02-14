# Setup Instructions for AI-Based Demand Prediction for Bakery Items

## Step-by-Step Setup Guide

### 1. Prerequisites Installation

Make sure you have installed:
- **Node.js** (v14 or higher): Download from https://nodejs.org/
- **Python** (v3.8 or higher): Download from https://www.python.org/
- **MySQL** (v8.0 or higher): Download from https://dev.mysql.com/downloads/

### 2. Database Setup

1. Start MySQL server
2. Open MySQL command line or MySQL Workbench
3. Create the database:
```sql
CREATE DATABASE bakery_demand;
```

4. Run the schema script:
   - In MySQL Workbench: File → Run SQL Script → Select `database/schema.sql`
   - Or via command line:
```bash
mysql -u root -p bakery_demand < database/schema.sql
```

5. (Optional) Seed sample data:
```bash
mysql -u root -p bakery_demand < database/seed.sql
```

### 3. Backend Setup

1. Navigate to backend directory:
```bash
cd backend
```

2. Install dependencies:
```bash
npm install
```

3. Create `.env` file (copy from `.env.example`):
```bash
# Windows (PowerShell)
Copy-Item .env.example .env

# Or manually create .env with:
DB_HOST=localhost
DB_USER=root
DB_PASSWORD=your_mysql_password
DB_NAME=bakery_demand
PORT=5000
ML_SERVICE_URL=http://localhost:5001
```

4. Edit `.env` file and update:
   - `DB_PASSWORD` with your MySQL password

### 4. ML Service Setup

1. Navigate to ml-service directory:
```bash
cd ml-service
```

2. Install Python dependencies:
```bash
pip install -r requirements.txt
```

3. Create `.env` file:
```bash
# Windows (PowerShell)
Copy-Item .env.example .env

# Or manually create .env with:
DB_HOST=localhost
DB_USER=root
DB_PASSWORD=your_mysql_password
DB_NAME=bakery_demand
PORT=5001
```

4. Edit `.env` file and update:
   - `DB_PASSWORD` with your MySQL password

### 5. Frontend Setup

1. Navigate to frontend directory:
```bash
cd frontend
```

2. Install dependencies:
```bash
npm install
```

### 6. Running the Project

Open **three separate terminal windows** in VS Code:

#### Terminal 1 - Backend Server
```bash
cd backend
npm start
```
You should see: `Backend server running on http://localhost:5000`

#### Terminal 2 - ML Service
```bash
cd ml-service
python app.py
```
You should see: `Starting ML Service on port 5001...`

#### Terminal 3 - Frontend
```bash
cd frontend
npm start
```
The browser should automatically open to `http://localhost:3000`

### 7. Verify Installation

1. Backend health check: Visit http://localhost:5000/api/health
2. ML Service health check: Visit http://localhost:5001/health
3. Frontend: Should load at http://localhost:3000

## Troubleshooting

### Port Already in Use
- Change ports in `.env` files if 5000, 5001, or 3000 are already in use

### MySQL Connection Error
- Verify MySQL server is running
- Check username and password in `.env` files
- Ensure database `bakery_demand` exists

### Python Module Not Found
- Make sure you're using the correct Python version (3.8+)
- Try: `pip3 install -r requirements.txt`
- On Windows, you might need: `python -m pip install -r requirements.txt`

### CORS Errors
- Ensure backend is running on port 5000
- Check that CORS is enabled in backend/server.js

### React App Won't Start
- Delete `node_modules` and `package-lock.json`
- Run `npm install` again
- Try `npm cache clean --force`

## Project Structure

```
demand-bakery/
├── frontend/          # React.js application
│   ├── src/
│   │   ├── components/
│   │   ├── services/
│   │   └── App.js
│   └── package.json
├── backend/           # Node.js/Express API
│   ├── routes/
│   ├── config/
│   └── server.js
├── ml-service/        # Python ML service
│   ├── app.py
│   ├── model.py
│   └── requirements.txt
├── database/          # Database scripts
│   ├── schema.sql
│   └── seed.sql
└── README.md
```

## Next Steps

1. Add more bakery items via the Items page
2. Add sales records via the Sales page
3. Generate predictions via the Predictions page
4. View dashboard analytics

## Support

For issues or questions, check:
- Backend logs in Terminal 1
- ML Service logs in Terminal 2
- Browser console (F12) for frontend errors
