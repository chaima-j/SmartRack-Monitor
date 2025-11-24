class AppConstants {
  static const String appName = 'SmartRack Monitor';
  static const String appVersion = '1.0.0';

  // API Configuration
  static const String baseUrl = 'http://192.168.1.100:3000/api';
  static const int apiTimeout = 30;

  // API Endpoints
  static const String loginEndpoint = 'auth/login';
  static const String registerEndpoint = 'auth/register';
  static const String logoutEndpoint = 'auth/logout';
  static const String refreshTokenEndpoint = 'auth/refresh-token';
  static const String forgotPasswordEndpoint = 'auth/forgot-password';
  static const String resetPasswordEndpoint = 'auth/reset-password';
  static const String verifyTokenEndpoint = 'auth/verify';
  static const String profileEndpoint = 'auth/profile';
  static const String changePasswordEndpoint = 'auth/change-password';

  static const String sensorsEndpoint = 'sensors/data';
  static const String alertsEndpoint = 'alerts';
  static const String equipmentEndpoint = 'equipment';
  static const String interventionsEndpoint = 'interventions';
  static const String statisticsEndpoint = 'dashboard/statistics';

  // Shared Preferences Keys
  static const String tokenKey = 'auth_token';
  static const String refreshTokenKey = 'refresh_token';
  static const String userKey = 'user_data';
  static const String themeKey = 'app_theme';
  static const String languageKey = 'app_language';

  // Sensor Thresholds
  static const double maxTemperature = 35.0;
  static const double minTemperature = 18.0;
  static const double maxHumidity = 60.0;
  static const double minHumidity = 30.0;
  static const double maxVibration = 1.0;
  static const double minVoltage = 220.0;
  static const double maxVoltage = 240.0;

  // App Settings
  static const double defaultBorderRadius = 16.0;
  static const double defaultPadding = 16.0;
  static const double defaultMargin = 16.0;
  static const Duration defaultAnimationDuration = Duration(milliseconds: 300);

  // Validation Rules
  static const int minPasswordLength = 6;
  static const int maxNameLength = 50;
  static const int maxEmailLength = 100;
}

class AppColors {
  // Primary Colors
  static const int primaryColor = 0xFF2E5BFF;
  static const int secondaryColor = 0xFF00D4AA;
  static const int accentColor = 0xFFFFB946;

  // Semantic Colors
  static const int successColor = 0xFF00D4AA;
  static const int warningColor = 0xFFFFB946;
  static const int errorColor = 0xFFFF6B6B;
  static const int infoColor = 0xFF2E5BFF;

  // Neutral Colors - Light Mode
  static const int lightBackground = 0xFFF8F9FC;
  static const int lightSurface = 0xFFFFFFFF;
  static const int lightTextPrimary = 0xFF1A1F36;
  static const int lightTextSecondary = 0xFF8F9BB3;
  static const int lightBorder = 0xFFE4E9F2;

  // Neutral Colors - Dark Mode
  static const int darkBackground = 0xFF0F1424;
  static const int darkSurface = 0xFF1A1F36;
  static const int darkTextPrimary = 0xFFFFFFFF;
  static const int darkTextSecondary = 0xFF8F9BB3;
  static const int darkBorder = 0xFF2E384D;

  // Status Colors
  static const int criticalStatus = 0xFFFF6B6B;
  static const int warningStatus = 0xFFFFB946;
  static const int normalStatus = 0xFF00D4AA;
  static const int infoStatus = 0xFF2E5BFF;

  // Gradient Colors
  static const List<int> primaryGradient = [0xFF2E5BFF, 0xFF00D4AA];
  static const List<int> successGradient = [0xFF00D4AA, 0xFF2E5BFF];
  static const List<int> warningGradient = [0xFFFFB946, 0xFFFF6B6B];
}

class AppStrings {
  // App Strings
  static const String welcomeTitle = 'Welcome to Smart Server Room Monitoring';
  static const String welcomeSubtitle =
      'Real-time surveillance for your critical infrastructure.';
  static const String roleSelectionSubtitle =
      'Surveillance en temps réel de votre salle serveur.';

  // Auth Strings
  static const String loginTitle = 'Connexion';
  static const String registerTitle = 'Créer un compte';
  static const String forgotPassword = 'Mot de passe oublié?';
  static const String noAccount = 'Pas de compte?';
  static const String haveAccount = 'Déjà un compte?';
  static const String rememberMe = 'Se souvenir de moi';
  static const String acceptTerms = 'J\'accepte les conditions d\'utilisation';

  // Error Messages
  static const String networkError = 'Problème de connexion internet';
  static const String serverError = 'Erreur de connexion au serveur';
  static const String unexpectedError = 'Erreur inattendue';
  static const String invalidCredentials = 'Email ou mot de passe incorrect';
  static const String emailAlreadyExists = 'Cet email est déjà utilisé';
  static const String weakPassword = 'Le mot de passe est trop faible';
  static const String invalidEmail = 'Email invalide';

  // Success Messages
  static const String loginSuccess = 'Connexion réussie';
  static const String registerSuccess = 'Compte créé avec succès';
  static const String logoutSuccess = 'Déconnexion réussie';
  static const String profileUpdated = 'Profil mis à jour';
  static const String passwordChanged = 'Mot de passe modifié';
}

class AppAssets {
  // Image paths
  static const String logo = 'assets/images/logo.png';
  static const String background = 'assets/images/background.jpg';
  static const String placeholder = 'assets/images/placeholder.png';

  // Icon paths
  static const String googleIcon = 'assets/icons/google.png';
  static const String appleIcon = 'assets/icons/apple.png';
  static const String notificationIcon = 'assets/icons/notification.png';
  static const String profileIcon = 'assets/icons/profile.png';

  // Animation paths
  static const String loadingAnimation = 'assets/animations/loading.json';
  static const String successAnimation = 'assets/animations/success.json';
  static const String errorAnimation = 'assets/animations/error.json';
}
