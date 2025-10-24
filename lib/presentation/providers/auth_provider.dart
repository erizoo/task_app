import 'package:flutter/foundation.dart';
import 'dart:developer' as developer;

import '../../data/models/user_model.dart';
import '../../data/repositories/auth_repository.dart';

/// Provider for managing authentication state.
///
/// Uses [ChangeNotifier] to notify listeners of authentication changes.
class AuthProvider extends ChangeNotifier {
  /// Creates an [AuthProvider] with the given [AuthRepository].
  AuthProvider({required AuthRepository authRepository})
      : _authRepository = authRepository;

  final AuthRepository _authRepository;

  UserModel? _currentUser;
  bool _isLoading = false;
  String? _errorMessage;

  /// Returns the currently authenticated user, or null if not logged in.
  UserModel? get currentUser => _currentUser;

  /// Returns true if the user is authenticated.
  bool get isAuthenticated => _currentUser != null;

  /// Returns true if an authentication operation is in progress.
  bool get isLoading => _isLoading;

  /// Returns the last error message, or null if no error occurred.
  String? get errorMessage => _errorMessage;

  /// Attempts to log in with the provided credentials.
  ///
  /// Returns true if login was successful, false otherwise.
  Future<bool> login({
    required String username,
    required String password,
  }) async {
    _setLoading(true);
    _clearError();

    try {
      final user = await _authRepository.login(
        username: username,
        password: password,
      );

      _currentUser = user;
      _setLoading(false);

      developer.log(
        'User logged in successfully: ${user.username}',
        name: 'AuthProvider',
      );

      return true;
    } catch (e) {
      _setError(e.toString());
      _setLoading(false);

      developer.log(
        'Login failed: $e',
        name: 'AuthProvider',
        level: 1000,
        error: e,
      );

      return false;
    }
  }

  /// Logs out the current user.
  Future<void> logout() async {
    _setLoading(true);

    try {
      await _authRepository.logout();
      _currentUser = null;
      _clearError();

      developer.log('User logged out', name: 'AuthProvider');
    } catch (e) {
      developer.log(
        'Logout error: $e',
        name: 'AuthProvider',
        level: 900,
        error: e,
      );
    } finally {
      _setLoading(false);
    }
  }

  /// Clears the current error message.
  void clearError() {
    _clearError();
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  void _setError(String message) {
    _errorMessage = message;
    notifyListeners();
  }

  void _clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}

