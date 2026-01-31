# Matrimonial App - Flutter Registration

A Flutter application with Firebase Authentication and PostgreSQL database integration for user registration.

## Features

- User registration with Firebase Authentication
- Form fields for Name, Email, Password, and Date of Birth
- Lifestyle Preferences selection using Chips
- PostgreSQL integration to store user data as JSON
- Beautiful, modern UI with Material Design 3

## Prerequisites

- Flutter SDK (3.0.0 or higher)
- Firebase project set up
- PostgreSQL database server running
- Dart SDK

## Setup Instructions

### 1. Firebase Setup

1. Create a Firebase project at [Firebase Console](https://console.firebase.google.com/)
2. Enable Email/Password authentication in Firebase Console
3. Install FlutterFire CLI:
   ```bash
   dart pub global activate flutterfire_cli
   ```
4. Configure Firebase for your project:
   ```bash
   flutterfire configure
   ```
   This will generate the `firebase_options.dart` file with your Firebase credentials.

### 2. PostgreSQL Setup

1. Install PostgreSQL on your server or local machine
2. Create a database:
   ```sql
   CREATE DATABASE matrimonial_db;
   ```
3. Run the database setup script:
   ```bash
   psql -U your_username -d matrimonial_db -f database_setup.sql
   ```
4. Update PostgreSQL connection details in `lib/postgres_service.dart`:
   - Replace `_host` with your PostgreSQL host
   - Replace `_port` with your PostgreSQL port (default: 5432)
   - Replace `_database` with your database name
   - Replace `_username` with your PostgreSQL username
   - Replace `_password` with your PostgreSQL password

### 3. Install Dependencies

```bash
flutter pub get
```

### 4. Run the App

```bash
flutter run
```

## Project Structure

```
lib/
├── main.dart                 # App entry point
├── registration_page.dart    # Registration UI and logic
├── postgres_service.dart     # PostgreSQL connection and operations
└── firebase_options.dart     # Firebase configuration (generated)

database_setup.sql            # PostgreSQL table creation script
```

## Database Schema

The app uses a `users` table with the following structure:
- `user_id` (VARCHAR): Primary key, Firebase Auth UID
- `user_data` (JSONB): Complete user registration data as JSON
- `created_at` (TIMESTAMP): Account creation timestamp
- `updated_at` (TIMESTAMP): Last update timestamp

## Registration Flow

1. User fills in the registration form (Name, Email, Password, DOB)
2. User selects lifestyle preferences using chips
3. On submit:
   - Firebase Auth creates the user account
   - User data is converted to JSON
   - JSON data is inserted into PostgreSQL using the `postgres` package

## Lifestyle Preferences

The app includes the following lifestyle preferences:
- Vegetarian, Non-Vegetarian, Vegan
- Fitness Enthusiast, Yoga Practitioner
- Travel Lover, Book Reader
- Music Lover, Sports Fan
- Art & Culture, Tech Enthusiast
- Foodie, Pet Lover
- Nature Lover, Meditation

## Security Notes

- Never commit Firebase credentials or PostgreSQL passwords to version control
- Use environment variables or secure configuration files for sensitive data
- Ensure your PostgreSQL server is properly secured with firewall rules
- Use SSL connections for PostgreSQL in production

## Troubleshooting

### Firebase Connection Issues
- Ensure `firebase_options.dart` is properly generated
- Verify Firebase project settings
- Check internet connectivity

### PostgreSQL Connection Issues
- Verify PostgreSQL server is running
- Check connection credentials in `postgres_service.dart`
- Ensure database and table are created
- Check firewall settings if connecting remotely

## References

- [Flutter PostgreSQL Integration Guide](https://www.dhiwise.com/post/how-to-connect-your-flutter-app-to-a-postgresql-database)
- [Firebase Data Connect](https://firebase.google.com/products/data-connect)
- [Postgres Package Documentation](https://pub.dev/packages/postgres)
