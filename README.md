# AI-Based Demand Prediction for Bakery Items

A comprehensive final year project that uses AI/ML to predict demand for bakery items, built with React.js frontend, Node.js/Express backend, Python ML service, and MySQL database.

## Project Architecture

- **Frontend**: React.js
- **Backend**: Node.js with Express
- **AI/ML Service**: Python (Flask)
- **Database**: MySQL

## Prerequisites

Before running this project, ensure you have the following installed:

1. **Node.js** (v14 or higher) - [Download](https://nodejs.org/)
2. **Python** (v3.8 or higher) - [Download](https://www.python.org/)
3. **MySQL** (v8.0 or higher) - [Download](https://dev.mysql.com/downloads/)
4. **npm** (comes with Node.js)
5. **pip** (comes with Python)

## Installation Steps

### 1. Clone/Download the Project

Navigate to the project directory in VS Code.

### 2. Install Dependencies

#### Frontend Dependencies
```bash
cd frontend
npm install
```

#### Backend Dependencies
```bash
cd backend
npm install
```

#### Python ML Service Dependencies
```bash
cd ml-service
pip install -r requirements.txt
```

### 3. Database Setup

1. Start your MySQL server
2. Open MySQL command line or MySQL Workbench
3. Create a new database:
```sql
CREATE DATABASE bakery_demand;
```

4. Run the database schema script:
```bash
mysql -u root -p bakery_demand < database/schema.sql
```

5. (Optional) Seed sample data:
```bash
mysql -u root -p bakery_demand < database/seed.sql
```

### 4. Configuration

#### Backend Configuration
Edit `backend/.env` file:
```
DB_HOST=localhost
DB_USER=root
DB_PASSWORD=your_mysql_password
DB_NAME=bakery_demand
PORT=5000
ML_SERVICE_URL=http://localhost:5001
```

#### ML Service Configuration
Edit `ml-service/.env` file:
```
DB_HOST=localhost
DB_USER=root
DB_PASSWORD=your_mysql_password
DB_NAME=bakery_demand
PORT=5001
```

## Running the Project

You need to run three services simultaneously. Open three terminal windows in VS Code:

### Terminal 1 - Backend Server
```bash
cd backend
npm start
```
Backend will run on `http://localhost:5000`

### Terminal 2 - ML Service
```bash
cd ml-service
python app.py
```
ML Service will run on `http://localhost:5001`

### Terminal 3 - Frontend
```bash
cd frontend
npm start
```
Frontend will run on `http://localhost:3000`

## Project Features

1. **Dashboard**: View bakery items and their demand predictions
2. **Demand Prediction**: Get AI-powered demand predictions for bakery items
3. **Historical Data**: View past sales and demand data
4. **Item Management**: Add, edit, and manage bakery items
5. **Analytics**: Visualize demand trends and predictions

## API Endpoints

### Backend API (Port 5000)
- `GET /api/items` - Get all bakery items
- `POST /api/items` - Add new bakery item
- `GET /api/items/:id` - Get specific item
- `POST /api/predict` - Get demand prediction
- `GET /api/sales` - Get sales history
- `POST /api/sales` - Add sales record

### ML Service API (Port 5001)
- `POST /predict` - Predict demand for items
- `GET /train` - Retrain the ML model
- `GET /health` - Health check

## Database Schema

- **items**: Stores bakery items information
- **sales**: Stores historical sales data
- **predictions**: Stores demand predictions

## Technologies Used

- React.js
- Node.js & Express
- Python (Flask, scikit-learn, pandas, numpy)
- MySQL
- Axios (for API calls)
- Chart.js (for data visualization)

## Project Structure

```
demand-bakery/
├── frontend/          # React.js frontend
├── backend/           # Node.js/Express backend
├── ml-service/        # Python ML service
├── database/          # Database scripts
└── README.md          # This file
```

## Troubleshooting

1. **Port already in use**: Change ports in `.env` files
2. **MySQL connection error**: Verify MySQL is running and credentials are correct
3. **Python module not found**: Run `pip install -r requirements.txt` in ml-service directory
4. **CORS errors**: Ensure backend CORS is configured correctly

## License

This project is created for educational purposes as a final year project.
