# V4Career - Complete Setup Guide

## 🎯 Quick Start Commands

### Backend Server
```bash
cd backend
npm start
```
Server runs on: `http://localhost:5005`

### Flutter App

**Important**: Use the Flutter installation at `D:\flutter\bin\flutter.bat` (not the one in PATH)

#### Run on Android Device:
```bash
D:\flutter\bin\flutter.bat run -d d4b82c9e
```

#### Run on Chrome (Web):
```bash
D:\flutter\bin\flutter.bat run -d chrome
```

#### Check Available Devices:
```bash
D:\flutter\bin\flutter.bat devices
```

## 🔐 Default Admin Credentials

After running the seed script (`node backend/seeds_firebase.js`):
- **Email**: `admin@v4career.com`
- **Password**: `admin123`

## 🛠️ Troubleshooting

### Flutter Command Not Found
If `flutter` command shows Git error, use the full path:
```bash
D:\flutter\bin\flutter.bat [command]
```

### Backend Database Connection Failed
1. Ensure `serviceAccountKey.json` exists in `backend/` folder
2. Download from [Firebase Console](https://console.firebase.google.com/) → Project Settings → Service Accounts
3. Restart the backend server

### Port Already in Use
If port 5005 is busy, change in `backend/.env`:
```
PORT=5006
```
Also update `lib/services/api_service.dart` to match the new port.

## 📱 Running on Physical Device

1. **Enable USB Debugging** on your Android device
2. **Connect via USB** and allow debugging
3. **Verify connection**: `D:\flutter\bin\flutter.bat devices`
4. **Run**: `D:\flutter\bin\flutter.bat run -d [device-id]`

## 🌐 API Base URLs

- **Android Emulator**: `http://10.0.2.2:5005/api`
- **Physical Device**: Update to your PC's IP (e.g., `http://192.168.1.5:5005/api`)
- **Web/Desktop**: `http://localhost:5005/api`

Current setting in `lib/services/api_service.dart`:
```dart
static const String baseUrl = 'http://10.0.2.2:5005/api';
```

## 📂 Project Structure

```
V4career/
├── backend/              # Node.js + Firebase backend
│   ├── controllers/      # Business logic
│   ├── routes/          # API endpoints
│   ├── middleware/      # Auth & error handling
│   ├── models/          # Schema documentation
│   └── README.md        # Backend documentation
├── lib/
│   ├── features/        # Feature modules
│   │   ├── admin/       # Admin dashboard & management
│   │   └── user/        # User-facing features
│   ├── services/        # API & Firebase services
│   ├── state/           # State management (Provider)
│   └── main.dart        # App entry point
└── README.md            # This file
```

## 🔄 Common Development Workflow

1. **Start Backend**:
   ```bash
   cd backend
   npm start
   ```

2. **Run Flutter App**:
   ```bash
   D:\flutter\bin\flutter.bat run -d d4b82c9e
   ```

3. **Hot Reload**: Press `r` in the Flutter terminal
4. **Hot Restart**: Press `R` in the Flutter terminal
5. **Quit**: Press `q` in the Flutter terminal

## 🧪 Testing

### Test Backend API
```bash
# Get all services (public endpoint)
curl http://localhost:5005/api/services

# Login
curl -X POST http://localhost:5005/api/auth/login \
  -H "Content-Type: application/json" \
  -d '{"email":"admin@v4career.com","password":"admin123"}'
```

### Test Flutter Build
```bash
# Check for errors
D:\flutter\bin\flutter.bat analyze

# Run tests
D:\flutter\bin\flutter.bat test
```

## 📦 Dependencies

### Backend
- express
- firebase-admin
- bcryptjs
- jsonwebtoken
- cors
- dotenv

### Flutter
- provider (state management)
- firebase_core
- firebase_auth
- cloud_firestore
- google_fonts
- http / dio (API calls)

## 🚀 Deployment Checklist

- [ ] Change `JWT_SECRET` in backend `.env`
- [ ] Update Firebase security rules
- [ ] Set `NODE_ENV=production` in backend
- [ ] Build Flutter release: `D:\flutter\bin\flutter.bat build apk --release`
- [ ] Update API base URL for production
- [ ] Test all user flows
- [ ] Backup Firestore data

## 📝 Notes

- Backend uses **port 5005** (changed from 5000 to avoid conflicts)
- Flutter SDK at `D:\flutter` is the working installation
- `C:\flutter` in PATH is broken - avoid using plain `flutter` command
- All timestamps stored as ISO strings
- JWT tokens expire after 30 days

## 🤝 Support

For issues:
1. Check backend logs in terminal
2. Check Flutter logs with `D:\flutter\bin\flutter.bat logs`
3. Review `backend/README.md` for API documentation
4. Ensure Firebase is properly configured

---

**Last Updated**: February 2, 2026
