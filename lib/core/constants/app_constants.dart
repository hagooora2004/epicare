class AppConstants {
  AppConstants._();

  // API
  static const String baseUrl = 'https://api.epiccare.com';
  static const String apiVersion = '/api/v1';

  // Storage Keys
  static const String tokenKey = 'auth_token';
  static const String userKey = 'user_data';
  static const String themeKey = 'app_theme';
  static const String languageKey = 'app_language';
  static const String onboardingKey = 'onboarding_completed';

  // Timeouts
  static const int connectionTimeout = 30000; // milliseconds
  static const int receiveTimeout = 30000;

  // Pagination
  static const int pageSize = 20;

  // Animation
  static const int animationDuration = 300; // milliseconds
  static const int splashDuration = 2000;
}
