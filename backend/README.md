# V4Career Backend API

A comprehensive REST API built with **Node.js**, **Express**, and **Firebase Firestore** for the V4Career application.

## 🚀 Features

- **Authentication & Authorization**: JWT-based auth with role-based access control (User/Admin)
- **Student Management**: Full CRUD operations for student records
- **Session Management**: Handle service registration sessions
- **Service Management**: Manage available career services
- **Announcements**: Broadcast updates to users
- **Dashboard Analytics**: Aggregated stats for admin overview
- **Reports**: Generate engagement and performance analytics

## 📁 Project Structure

```
backend/
├── config/
│   └── db.js                    # Firebase Firestore connection
├── controllers/
│   ├── authController.js        # Authentication logic
│   ├── userController.js        # User profile management
│   ├── studentController.js     # Student CRUD operations
│   ├── sessionController.js     # Session management
│   ├── announcementController.js # Announcements
│   ├── serviceController.js     # Service management
│   ├── dashboardController.js   # Admin dashboard stats
│   └── reportController.js      # Analytics reports
├── middleware/
│   ├── authMiddleware.js        # JWT verification & role checks
│   └── errorMiddleware.js       # Centralized error handling
├── models/
│   ├── User.js                  # User schema documentation
│   ├── Student.js               # Student schema documentation
│   ├── Session.js               # Session schema documentation
│   ├── Announcement.js          # Announcement schema documentation
│   └── Service.js               # Service schema documentation
├── routes/
│   ├── authRoutes.js            # /api/auth
│   ├── userRoutes.js            # /api/users
│   ├── studentRoutes.js         # /api/students
│   ├── sessionRoutes.js         # /api/sessions
│   ├── announcementRoutes.js    # /api/announcements
│   ├── serviceRoutes.js         # /api/services
│   ├── adminRoutes.js           # /api/admin
│   └── reportRoutes.js          # /api/reports
├── .env                         # Environment variables
├── .gitignore                   # Git ignore rules
├── package.json                 # Dependencies
├── server.js                    # Main entry point
├── seeds_firebase.js            # Database seeding script
└── FIREBASE_SETUP.md            # Firebase setup instructions
```

## 🛠️ Setup Instructions

### Prerequisites

- Node.js (v14 or higher)
- npm or yarn
- Firebase project with Firestore enabled

### Installation

1. **Install dependencies**:
   ```bash
   npm install
   ```

2. **Configure Firebase**:
   - Download your Firebase Service Account Key from the [Firebase Console](https://console.firebase.google.com/)
   - Save it as `serviceAccountKey.json` in the `backend/` directory
   - See `FIREBASE_SETUP.md` for detailed instructions

3. **Set environment variables**:
   - The `.env` file is already configured with:
     ```
     NODE_ENV=development
     PORT=5005
     JWT_SECRET=secret_key_123
     ```
   - **Important**: Change `JWT_SECRET` to a secure random string in production

4. **Seed the database** (optional):
   ```bash
   node seeds_firebase.js
   ```
   This creates:
   - Admin user: `admin@v4career.com` / `admin123`
   - Initial services (Resume Building, Mock Interviews, etc.)

5. **Start the server**:
   ```bash
   npm start
   ```
   Server will run on `http://localhost:5005`

## 📡 API Endpoints

### Authentication (`/api/auth`)
- `POST /api/auth/register` - Register new user
- `POST /api/auth/login` - Login user

### Users (`/api/users`)
- `GET /api/users/profile` - Get current user profile (Protected)
- `PUT /api/users/profile` - Update user profile (Protected)

### Students (`/api/students`)
- `GET /api/students` - Get all students (Admin only)
- `POST /api/students` - Add new student (Admin only)
- `PUT /api/students/:id` - Update student (Admin only)
- `DELETE /api/students/:id` - Delete student (Admin only)

### Sessions (`/api/sessions`)
- `GET /api/sessions` - Get all sessions (Protected)
- `POST /api/sessions` - Create new session (Protected)
- `PUT /api/sessions/:id` - Update session (Protected)
- `DELETE /api/sessions/:id` - Delete session (Protected)

### Announcements (`/api/announcements`)
- `GET /api/announcements` - Get all announcements (Public)
- `POST /api/announcements` - Create announcement (Admin only)
- `PUT /api/announcements/:id` - Update announcement (Admin only)
- `DELETE /api/announcements/:id` - Delete announcement (Admin only)

### Services (`/api/services`)
- `GET /api/services` - Get all services (Public)
- `POST /api/services` - Add service (Admin only)
- `PUT /api/services/:id` - Update service (Admin only)

### Admin (`/api/admin`)
- `GET /api/admin/stats` - Get dashboard statistics (Admin only)

### Reports (`/api/reports`)
- `GET /api/reports/engagement` - Get engagement report (Admin only)
- `GET /api/reports/performance` - Get performance report (Admin only)

## 🔐 Authentication

All protected routes require a JWT token in the Authorization header:

```
Authorization: Bearer <your_jwt_token>
```

Admin-only routes additionally check for `role: 'admin'` in the user document.

## 🗄️ Database Collections

### `users`
- name, email, password (hashed), role, createdAt, imageUrl, phone

### `students`
- id, name, course, email, phone, status, statusInfo, image, dob, gender, location, qualification, university, passingYear, interests, completionPercentage, createdAt

### `sessions`
- id, studentName, role, interviewer, round, platform, duration, time, date, status, statusColor, imageUrl, notes, meetingLink, createdAt

### `announcements`
- title, content, author, timeText, createdAt, isPinned, isDraft

### `services`
- name, description, icon, category, price, duration, isAvailable, createdAt

## 🚨 Error Handling

The API uses centralized error handling middleware. All errors return JSON in the format:

```json
{
  "message": "Error description",
  "stack": "Stack trace (development only)"
}
```

## 🔧 Development

Run with auto-reload using nodemon:

```bash
npm run dev
```

## 📝 Notes

- Port 5005 is used to avoid conflicts with other services
- The `serviceAccountKey.json` file is gitignored for security
- All timestamps are stored as ISO strings
- Password hashing uses bcrypt with 10 salt rounds
- JWT tokens expire after 30 days

## 🤝 Contributing

1. Ensure all new routes have proper authentication middleware
2. Document new endpoints in this README
3. Update model documentation files when schema changes
4. Test all endpoints before committing

## 📄 License

ISC
