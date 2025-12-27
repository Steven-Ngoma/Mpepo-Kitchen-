# 🍽️ Mpepo Kitchen POS System

A complete Point-of-Sale system for restaurants with integrated e-invoicing and tax compliance.

## 🚀 Features

- **Flutter Mobile App** - Cross-platform POS interface
- **FastAPI Backend** - High-performance REST API
- **E-Invoicing Integration** - Tax Authority compliance
- **Real-time Calculations** - Automatic tax and total computation
- **Offline Support** - Queue transactions when offline
- **Sales Reporting** - Daily sales and tax reports

## 🛠️ Tech Stack

### Backend
- **FastAPI** - Modern Python web framework
- **SQLAlchemy** - Database ORM
- **SQLite** - Lightweight database
- **Pydantic** - Data validation

### Frontend
- **Flutter** - Cross-platform mobile framework
- **Dart** - Programming language
- **Provider** - State management
- **Material Design** - UI components

## 📱 Screenshots

*Mobile POS interface with product catalog, cart management, and checkout process*

## 🏃‍♂️ Quick Start

### Backend Setup
```bash
# Install dependencies
pip install -r requirements.txt

# Initialize database
python seed_db.py

# Start server
python main.py
```

### Flutter App Setup
```bash
cd flutter_files
flutter pub get
flutter run
```

## 📚 API Documentation

Interactive API documentation available at: `http://localhost:8000/docs`

### Key Endpoints
- `GET /products` - Product catalog
- `POST /transactions` - Process sales
- `POST /tax-authority/submit-invoice` - E-invoicing
- `GET /reports/daily-sales` - Sales reports

## 🏗️ Architecture

```
├── models/          # Database models
├── routes/          # API endpoints
├── schemas/         # Data validation
├── crud/           # Database operations
└── flutter_files/   # Mobile application
    ├── lib/
    │   ├── models/     # Data models
    │   ├── screens/    # UI screens
    │   └── services/   # Business logic
    └── pubspec.yaml
```

## 💼 Business Features

### Point of Sale
- Product catalog with categories
- Shopping cart management
- Tax calculations (16% VAT)
- Receipt generation

### E-Invoicing
- Tax Authority integration
- Invoice submission with retry logic
- Compliance with local tax regulations
- Status tracking and confirmations

### Reporting
- Daily sales summaries
- Tax collection reports
- Transaction history
- Revenue analytics

## 🔧 Configuration

### Environment Variables
```bash
DATABASE_URL=sqlite:///./mpepo_pos.db
API_HOST=localhost
API_PORT=8000
```

### Tax Settings
- Default tax rate: 16% (Zambian VAT)
- Business ID: MPK001
- Currency: Zambian Kwacha (K)

## 🧪 Testing

```bash
# Backend tests
pytest

# Flutter tests
cd flutter_files
flutter test
```

## 📦 Deployment

### Backend
```bash
# Production server
uvicorn main:app --host 0.0.0.0 --port 8000

# Docker deployment
docker build -t mpepo-pos-backend .
docker run -p 8000:8000 mpepo-pos-backend
```

### Mobile App
```bash
# Build APK
flutter build apk

# Build for iOS
flutter build ios
```

## 🤝 Contributing

1. Fork the repository
2. Create feature branch (`git checkout -b feature/amazing-feature`)
3. Commit changes (`git commit -m 'Add amazing feature'`)
4. Push to branch (`git push origin feature/amazing-feature`)
5. Open Pull Request

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🎯 Future Enhancements

- [ ] Multi-restaurant support
- [ ] Payment gateway integration
- [ ] Inventory management
- [ ] Customer loyalty program
- [ ] Advanced analytics dashboard
- [ ] Cloud synchronization

## 📞 Contacts
Email:stevenngoma697@gmail.com
Phone Number: 0776987839

For questions or support, please open an issue in this repository.

---

**Built with ❤️ for the restaurant industry**
