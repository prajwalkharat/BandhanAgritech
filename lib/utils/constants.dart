import 'package:flutter/material.dart';

/// Application constants including API endpoints, theme colors, and configuration
class AppConstants {
  // API Configuration
  static const String baseUrl = 'https://your-backend-url.com';
  static const String predictEndpoint = '/predict';
  static const String fullApiUrl = '$baseUrl$predictEndpoint';

  // Authentication
  static const String validEmail = 'test@example.com';
  static const String validPassword = '123456';

  // Agriculture Theme Colors - Green, Yellow & White Palette
  static const Color primaryColor = Color(0xFF2E7D32); // Deep forest green
  static const Color secondaryColor = Color(0xFF66BB6A); // Light green
  static const Color accentColor = Color(0xFFFDD835); // Bright yellow
  static const Color backgroundColor = Color(0xFFFAFAFA); // Light grey-white
  static const Color cardColor = Color(0xFFFFFFFF); // Pure white
  static const Color errorColor = Color(0xFFD32F2F); // Red for errors
  static const Color successColor = Color(0xFF388E3C); // Success green
  static const Color warningColor = Color(0xFFF57C00); // Orange for warnings
  static const Color textPrimary =
      Color(0xFF1B5E20); // Dark green for primary text
  static const Color textSecondary =
      Color(0xFF4CAF50); // Medium green for secondary text
  static const Color dividerColor = Color(0xFFE8F5E8); // Light green divider

  // Agriculture Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF2E7D32), Color(0xFF388E3C)],
  );

  static const LinearGradient secondaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF66BB6A), Color(0xFF81C784)],
  );

  static const LinearGradient accentGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFFDD835), Color(0xFFFFEB3B)],
  );

  // UI Constants
  static const double defaultPadding = 16.0;
  static const double cardElevation = 4.0;
  static const double borderRadius = 12.0;
  static const double buttonHeight = 48.0;

  // Text Styles
  static const TextStyle headingStyle = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: textPrimary,
  );

  static const TextStyle subheadingStyle = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: textPrimary,
  );

  static const TextStyle bodyStyle = TextStyle(
    fontSize: 16,
    color: textSecondary,
  );
}
