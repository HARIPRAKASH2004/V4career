# Login System Guide

## Overview
The login system has been implemented with role-based routing. Users are directed to different screens based on their role (admin or regular user).

## User Roles

### Admin User
- **Email**: `admin@v4career.com`
- **Password**: `admin123`
- **Redirects to**: Admin Dashboard Screen

### Regular User
- **Email**: Any valid email (e.g., `user@example.com`)
- **Password**: Any non-empty password
- **Redirects to**: User Home Screen

## Features

1. **Email & Password Validation**: The system checks if both fields are filled
2. **Loading State**: Shows a loading indicator during authentication
3. **Error Handling**: Displays error messages for invalid credentials
4. **Role-Based Routing**: 
   - Admin users go to `AdminDashboardScreen`
   - Regular users go to `HomeScreen`

## Files Modified/Created

### Created Files:
- `lib/models/user_model.dart` - User model with role enum
- `lib/services/auth_service.dart` - Authentication service
- `lib/features/admin/dashboard/dashboard_screen.dart` - Admin dashboard

### Modified Files:
- `lib/features/user/auth/login_screen.dart` - Added login logic and routing

## How to Test

1. Run the app: `flutter run`
2. Navigate to the Login Screen
3. Test with admin credentials:
   - Email: `admin@v4career.com`
   - Password: `admin123`
   - Should redirect to Admin Dashboard
4. Test with user credentials:
   - Email: `user@example.com`
   - Password: `password123`
   - Should redirect to User Home Screen

## Next Steps

To connect to a real backend:
1. Update `AuthService.login()` method in `lib/services/auth_service.dart`
2. Replace mock authentication with API calls
3. Store user session using shared_preferences or secure_storage
4. Add token management for authenticated requests
