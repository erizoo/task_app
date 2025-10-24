import 'dart:developer' as developer;
import '../models/user_model.dart';

/// Repository for handling authentication operations.
///
/// This repository provides mock authentication for development.
/// Can be easily replaced with real API implementation.
class AuthRepository {
  /// Creates an [AuthRepository] instance.
  AuthRepository();

  // Mock credentials
  static const String _mockUsername = 'admin';
  static const String _mockPassword = '1234';

  /// Authenticates user with provided credentials.
  ///
  /// Returns [UserModel] if authentication is successful.
  /// Throws an exception if credentials are invalid.
  Future<UserModel> login({
    required String username,
    required String password,
  }) async {
    developer.log(
      'Attempting login for user: $username',
      name: 'AuthRepository',
    );

    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 800));

    // Mock authentication logic
    if (username == _mockUsername && password == _mockPassword) {
      developer.log(
        'Login successful for user: $username',
        name: 'AuthRepository',
      );

      return const UserModel(
        id: '1',
        username: _mockUsername,
        email: 'admin@taskmanager.com',
      );
    }

    developer.log(
      'Login failed for user: $username',
      name: 'AuthRepository',
      level: 900,
    );

    throw Exception('Invalid credentials');
  }

  /// Logs out the current user.
  Future<void> logout() async {
    developer.log('User logged out', name: 'AuthRepository');
    await Future.delayed(const Duration(milliseconds: 300));
  }

  /// Validates if user session is still active.
  ///
  /// This method can be used to check token validity in real API.
  Future<bool> validateSession() async {
    await Future.delayed(const Duration(milliseconds: 200));
    // Mock implementation always returns true
    // In real API, this would validate JWT token or session cookie
    return true;
  }
}

