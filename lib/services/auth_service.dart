import '../utils/constants.dart';

/// Service class for handling authentication logic
class AuthService {
  static final AuthService _instance = AuthService._internal();
  factory AuthService() => _instance;
  AuthService._internal();

  bool _isLoggedIn = false;
  String? _currentUserEmail;

  /// Check if user is currently logged in
  bool get isLoggedIn => _isLoggedIn;

  /// Get current user's email
  String? get currentUserEmail => _currentUserEmail;

  /// Authenticate user with email and password
  /// Returns true if authentication is successful, false otherwise
  Future<bool> login(String email, String password) async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));

    // Check against hardcoded credentials
    if (email.trim().toLowerCase() == AppConstants.validEmail.toLowerCase() &&
        password == AppConstants.validPassword) {
      _isLoggedIn = true;
      _currentUserEmail = email.trim().toLowerCase();
      return true;
    }

    return false;
  }

  /// Sign up new user (for future implementation)
  /// Currently uses same validation as login
  Future<bool> signUp(String email, String password) async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));

    // For now, just validate format and use same credentials
    if (email.trim().isNotEmpty && 
        password.isNotEmpty && 
        _isValidEmail(email)) {
      return await login(email, password);
    }

    return false;
  }

  /// Log out current user
  void logout() {
    _isLoggedIn = false;
    _currentUserEmail = null;
  }

  /// Validate email format
  bool _isValidEmail(String email) {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
  }

  /// Validate password strength (basic validation)
  bool isValidPassword(String password) {
    return password.length >= 6;
  }

  /// Check if email format is valid
  bool isValidEmailFormat(String email) {
    return _isValidEmail(email);
  }
}
