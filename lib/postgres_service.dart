import 'package:postgres/postgres.dart';
import 'dart:convert';

class PostgresService {
  // Replace these with your actual PostgreSQL connection details
  static const String _host = 'your-postgres-host';
  static const int _port = 5432;
  static const String _database = 'your-database-name';
  static const String _username = 'your-username';
  static const String _password = 'your-password';

  PostgreSQLConnection? _connection;

  /// Initialize and open PostgreSQL connection
  Future<void> _ensureConnection() async {
    if (_connection == null || _connection!.isClosed) {
      _connection = PostgreSQLConnection(
        _host,
        _port,
        _database,
        username: _username,
        password: _password,
        timeoutInSeconds: 30,
      );
      await _connection!.open();
    }
  }

  /// Close the PostgreSQL connection
  Future<void> close() async {
    if (_connection != null && !_connection!.isClosed) {
      await _connection!.close();
    }
  }

  /// Insert user data into PostgreSQL database
  /// The data is stored as JSON in the database
  Future<void> insertUserData(Map<String, dynamic> userData) async {
    try {
      await _ensureConnection();

      // Convert the user data map to JSON string
      final String jsonData = jsonEncode(userData);

      // SQL query to insert user data
      // Assuming you have a table named 'users' with columns:
      // - user_id (VARCHAR/UUID)
      // - user_data (JSONB or JSON)
      // - created_at (TIMESTAMP)
      
      // Option 1: Using JSONB column (recommended for PostgreSQL)
      await _connection!.execute(
        '''
        INSERT INTO users (user_id, user_data, created_at)
        VALUES (@user_id, @user_data::jsonb, @created_at)
        ON CONFLICT (user_id) DO UPDATE
        SET user_data = @user_data::jsonb,
            updated_at = @created_at
        ''',
        parameters: {
          'user_id': userData['user_id'],
          'user_data': jsonData,
          'created_at': DateTime.now(),
        },
      );

      // Alternative Option 2: If you want to store individual fields
      // Uncomment and modify this if you prefer separate columns
      /*
      await _connection!.execute(
        '''
        INSERT INTO users (
          user_id, name, email, dob, 
          lifestyle_preferences, created_at
        )
        VALUES (
          @user_id, @name, @email, @dob,
          @lifestyle_preferences::jsonb, @created_at
        )
        ON CONFLICT (user_id) DO UPDATE
        SET name = @name,
            email = @email,
            dob = @dob,
            lifestyle_preferences = @lifestyle_preferences::jsonb,
            updated_at = @created_at
        ''',
        parameters: {
          'user_id': userData['user_id'],
          'name': userData['name'],
          'email': userData['email'],
          'dob': userData['dob'],
          'lifestyle_preferences': jsonEncode(userData['lifestyle_preferences']),
          'created_at': DateTime.now(),
        },
      );
      */
    } catch (e) {
      throw Exception('Failed to insert user data: $e');
    }
  }

  /// Get user data from PostgreSQL
  Future<Map<String, dynamic>?> getUserData(String userId) async {
    try {
      await _ensureConnection();

      final List<List<dynamic>> results = await _connection!.query(
        'SELECT user_data FROM users WHERE user_id = @user_id',
        parameters: {'user_id': userId},
      );

      if (results.isEmpty) {
        return null;
      }

      final String jsonData = results[0][0].toString();
      return jsonDecode(jsonData) as Map<String, dynamic>;
    } catch (e) {
      throw Exception('Failed to get user data: $e');
    }
  }

  /// Update user data in PostgreSQL
  Future<void> updateUserData(String userId, Map<String, dynamic> userData) async {
    try {
      await _ensureConnection();

      final String jsonData = jsonEncode(userData);

      await _connection!.execute(
        '''
        UPDATE users
        SET user_data = @user_data::jsonb,
            updated_at = @updated_at
        WHERE user_id = @user_id
        ''',
        parameters: {
          'user_id': userId,
          'user_data': jsonData,
          'updated_at': DateTime.now(),
        },
      );
    } catch (e) {
      throw Exception('Failed to update user data: $e');
    }
  }
}
