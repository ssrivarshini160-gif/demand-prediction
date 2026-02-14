# AI-Based Demand Prediction for Bakery Items
## Final Year Project Documentation

### Project Overview

This project implements an AI-powered demand prediction system for bakery items using machine learning algorithms. The system helps bakery owners optimize inventory management, reduce waste, and improve profitability by accurately predicting future demand.

### Architecture

The project follows a microservices architecture with three main components:

1. **Frontend (React.js)**
   - User interface for interacting with the system
   - Dashboard for analytics and visualization
   - Components for managing items, sales, and predictions

2. **Backend (Node.js/Express)**
   - RESTful API for handling business logic
   - Database operations and data management
   - Communication bridge between frontend and ML service

3. **ML Service (Python/Flask)**
   - Machine learning model for demand prediction
   - Random Forest Regressor algorithm
   - Model training and prediction endpoints

4. **Database (MySQL)**
   - Stores items, sales history, and predictions
   - Relational database with proper indexing

### Technology Stack

#### Frontend
- **React.js 18.2.0**: Modern UI library
- **React Router**: Navigation
- **Chart.js**: Data visualization
- **Axios**: HTTP client
- **CSS3**: Styling with modern design

#### Backend
- **Node.js**: JavaScript runtime
- **Express.js**: Web framework
- **MySQL2**: Database driver
- **CORS**: Cross-origin resource sharing
- **Axios**: HTTP client for ML service communication

#### ML Service
- **Python 3.8+**: Programming language
- **Flask**: Web framework
- **scikit-learn**: Machine learning library
- **pandas**: Data manipulation
- **numpy**: Numerical computing
- **Random Forest Regressor**: ML algorithm

#### Database
- **MySQL 8.0+**: Relational database management system

### Features

#### 1. Item Management
- Add, edit, and delete bakery items
- Store item details (name, category, price, unit, description)
- View all items in a table format

#### 2. Sales Management
- Record historical sales data
- Track sales with contextual information (date, weather, holidays)
- View sales statistics and trends
- Visualize sales data with charts

#### 3. Demand Prediction
- AI-powered demand forecasting
- Generate predictions for specific items and dates
- View prediction history
- Confidence scores for predictions

#### 4. Dashboard & Analytics
- Overview statistics
- Visual charts comparing predictions vs actuals
- Quick access to key metrics
- Real-time data visualization

### Machine Learning Model

#### Algorithm: Random Forest Regressor

**Why Random Forest?**
- Handles non-linear relationships well
- Robust to outliers
- Provides feature importance
- Good performance with small datasets

#### Features Used
- Month, Year, Day of Month
- Day of Week (encoded)
- Season (encoded)
- Weather (encoded)
- Holiday flag

#### Model Training
- Trained on historical sales data
- Minimum 10 data points required
- Model saved for reuse
- Can be retrained with new data

#### Prediction Process
1. Collect historical sales data for the item
2. Prepare features (date, weather, season, etc.)
3. Apply trained model
4. Return predicted quantity with confidence score
5. Store prediction in database

### Database Schema

#### Tables

**items**
- Stores bakery item information
- Fields: id, name, category, price, unit, description

**sales**
- Stores historical sales records
- Fields: id, item_id, quantity, sale_date, day_of_week, month, year, season, weather, is_holiday

**predictions**
- Stores demand predictions
- Fields: id, item_id, predicted_quantity, prediction_date, confidence_score, model_version

### API Endpoints

#### Backend API (Port 5000)

**Items**
- `GET /api/items` - Get all items
- `GET /api/items/:id` - Get specific item
- `POST /api/items` - Create new item
- `PUT /api/items/:id` - Update item
- `DELETE /api/items/:id` - Delete item

**Sales**
- `GET /api/sales` - Get sales records
- `GET /api/sales/stats` - Get sales statistics
- `POST /api/sales` - Create sale record

**Predictions**
- `GET /api/predictions` - Get all predictions
- `GET /api/predictions/dashboard` - Get dashboard data
- `POST /api/predictions` - Generate prediction

#### ML Service API (Port 5001)

- `GET /health` - Health check
- `POST /predict` - Generate prediction
- `GET /train` - Train/retrain model
- `POST /predict/batch` - Batch predictions

### Project Structure

```
demand-bakery/
├── frontend/
│   ├── public/
│   ├── src/
│   │   ├── components/
│   │   │   ├── Dashboard.js
│   │   │   ├── Items.js
│   │   │   ├── Predictions.js
│   │   │   └── Sales.js
│   │   ├── services/
│   │   │   └── api.js
│   │   ├── App.js
│   │   ├── App.css
│   │   └── index.js
│   └── package.json
├── backend/
│   ├── config/
│   │   └── database.js
│   ├── routes/
│   │   ├── items.js
│   │   ├── sales.js
│   │   └── predictions.js
│   ├── server.js
│   └── package.json
├── ml-service/
│   ├── models/
│   ├── app.py
│   ├── model.py
│   ├── config.py
│   └── requirements.txt
├── database/
│   ├── schema.sql
│   └── seed.sql
├── README.md
├── SETUP.md
├── QUICK_START.md
└── PROJECT_DOCUMENTATION.md
```

### Installation & Setup

See `SETUP.md` for detailed installation instructions.

### Usage Flow

1. **Setup**: Install dependencies and configure database
2. **Data Entry**: Add bakery items and historical sales data
3. **Training**: ML model trains automatically on available data
4. **Prediction**: Generate demand predictions for future dates
5. **Analysis**: View predictions and analytics on dashboard

### Future Enhancements

1. **Advanced ML Models**: Implement LSTM, ARIMA, or Prophet
2. **Weather API Integration**: Real-time weather data for predictions
3. **Holiday Calendar**: Automatic holiday detection
4. **Multi-item Optimization**: Optimize inventory across all items
5. **Mobile App**: React Native mobile application
6. **Real-time Updates**: WebSocket for live updates
7. **Export Reports**: PDF/Excel export functionality
8. **User Authentication**: Multi-user support with roles

### Performance Considerations

- Database indexes on frequently queried columns
- Model caching to avoid retraining
- API response optimization
- Frontend code splitting for faster loads

### Security Considerations

- Environment variables for sensitive data
- SQL injection prevention (parameterized queries)
- CORS configuration
- Input validation on all endpoints

### Testing

Manual testing recommended:
- Test all CRUD operations
- Verify predictions accuracy
- Check data visualization
- Test error handling

### Conclusion

This project demonstrates a complete full-stack application with AI/ML integration. It showcases modern web development practices, machine learning implementation, and database design. The system is scalable and can be extended with additional features as needed.

### References

- React.js Documentation: https://react.dev/
- Express.js Documentation: https://expressjs.com/
- scikit-learn Documentation: https://scikit-learn.org/
- MySQL Documentation: https://dev.mysql.com/doc/

### Author

Final Year Project - AI-Based Demand Prediction for Bakery Items

### License

Educational Project - For Academic Purposes Only
