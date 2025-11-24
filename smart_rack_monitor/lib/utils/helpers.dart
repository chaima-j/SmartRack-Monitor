import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class Helpers {
  // Color helpers
  static Color getSeverityColor(String severity) {
    switch (severity.toLowerCase()) {
      case 'critical':
      case 'critique':
        return const Color(AppColors.criticalStatus);
      case 'warning':
      case 'avertissement':
        return const Color(AppColors.warningStatus);
      case 'normal':
      case 'info':
        return const Color(AppColors.infoStatus);
      case 'success':
        return const Color(AppColors.successColor);
      default:
        return const Color(AppColors.lightTextSecondary);
    }
  }

  static IconData getSeverityIcon(String severity) {
    switch (severity.toLowerCase()) {
      case 'critical':
      case 'critique':
        return Icons.error_outline;
      case 'warning':
      case 'avertissement':
        return Icons.warning_amber_outlined;
      case 'normal':
      case 'info':
        return Icons.info_outline;
      case 'success':
        return Icons.check_circle_outline;
      default:
        return Icons.notifications_none;
    }
  }

  static Color getPriorityColor(String priority) {
    switch (priority.toLowerCase()) {
      case 'high':
      case 'haute':
      case 'critical':
      case 'critique':
        return const Color(AppColors.criticalStatus);
      case 'medium':
      case 'moyenne':
      case 'warning':
        return const Color(AppColors.warningStatus);
      case 'low':
      case 'basse':
      case 'normal':
        return const Color(AppColors.normalStatus);
      default:
        return const Color(AppColors.lightTextSecondary);
    }
  }

  static Color getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'completed':
      case 'terminé':
      case 'success':
        return const Color(AppColors.successColor);
      case 'in progress':
      case 'en cours':
      case 'pending':
        return const Color(AppColors.warningStatus);
      case 'scheduled':
      case 'planifié':
        return const Color(AppColors.infoColor);
      case 'cancelled':
      case 'annulé':
      case 'failed':
        return const Color(AppColors.errorColor);
      default:
        return const Color(AppColors.lightTextSecondary);
    }
  }

  // Date and time helpers
  static String formatDate(DateTime date, {String format = 'dd/MM/yyyy'}) {
    return DateFormat(format).format(date);
  }

  static String formatDateTime(DateTime date,
      {String format = 'dd/MM/yyyy HH:mm'}) {
    return DateFormat(format).format(date);
  }

  static String formatTime(DateTime date, {String format = 'HH:mm'}) {
    return DateFormat(format).format(date);
  }

  static String formatRelativeTime(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inSeconds < 60) {
      return 'À l\'instant';
    } else if (difference.inMinutes < 60) {
      return 'Il y a ${difference.inMinutes} min';
    } else if (difference.inHours < 24) {
      return 'Il y a ${difference.inHours} h';
    } else if (difference.inDays < 7) {
      return 'Il y a ${difference.inDays} j';
    } else {
      return formatDate(date);
    }
  }

  // String helpers
  static String capitalize(String text) {
    if (text.isEmpty) return text;
    return text[0].toUpperCase() + text.substring(1).toLowerCase();
  }

  static String truncateWithEllipsis(String text, int maxLength) {
    if (text.length <= maxLength) return text;
    return '${text.substring(0, maxLength)}...';
  }

  static String formatNumber(double number, {int decimals = 2}) {
    return NumberFormat.decimalPattern('fr_FR').format(number);
  }

  static String formatFileSize(int bytes) {
    if (bytes < 1024) return '$bytes B';
    if (bytes < 1048576) return '${(bytes / 1024).toStringAsFixed(1)} KB';
    if (bytes < 1073741824) return '${(bytes / 1048576).toStringAsFixed(1)} MB';
    return '${(bytes / 1073741824).toStringAsFixed(1)} GB';
  }

  // Validation helpers
  static bool isTemperatureCritical(double temperature) {
    return temperature > AppConstants.maxTemperature;
  }

  static bool isHumidityCritical(double humidity) {
    return humidity > AppConstants.maxHumidity ||
        humidity < AppConstants.minHumidity;
  }

  static bool isVibrationCritical(double vibration) {
    return vibration > AppConstants.maxVibration;
  }

  static bool isVoltageCritical(double voltage) {
    return voltage < AppConstants.minVoltage ||
        voltage > AppConstants.maxVoltage;
  }

  static String getSensorStatusMessage(
      double temperature, double humidity, double vibration, double voltage) {
    final issues = <String>[];

    if (isTemperatureCritical(temperature)) {
      issues.add('Température élevée');
    }
    if (isHumidityCritical(humidity)) {
      issues.add('Humidité anormale');
    }
    if (isVibrationCritical(vibration)) {
      issues.add('Vibration excessive');
    }
    if (isVoltageCritical(voltage)) {
      issues.add('Tension anormale');
    }

    if (issues.isEmpty) {
      return 'Tous les systèmes sont normaux';
    } else {
      return issues.join(', ');
    }
  }

  // UI helpers
  static double getResponsiveFontSize(BuildContext context, double baseSize) {
    final scale = MediaQuery.of(context).textScaleFactor;
    final width = MediaQuery.of(context).size.width;

    if (width < 360) {
      return baseSize * 0.9 * scale;
    } else if (width > 600) {
      return baseSize * 1.2 * scale;
    } else {
      return baseSize * scale;
    }
  }

  static bool isDarkMode(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark;
  }

  static Color getAdaptiveTextColor(BuildContext context) {
    return isDarkMode(context)
        ? const Color(AppColors.darkTextPrimary)
        : const Color(AppColors.lightTextPrimary);
  }

  static Color getAdaptiveBackgroundColor(BuildContext context) {
    return isDarkMode(context)
        ? const Color(AppColors.darkBackground)
        : const Color(AppColors.lightBackground);
  }

  static Color getAdaptiveSurfaceColor(BuildContext context) {
    return isDarkMode(context)
        ? const Color(AppColors.darkSurface)
        : const Color(AppColors.lightSurface);
  }

  static void showSnackBar(BuildContext context, String message,
      {bool isError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError
            ? const Color(AppColors.errorColor)
            : const Color(AppColors.successColor),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppConstants.defaultBorderRadius),
        ),
      ),
    );
  }

  // Navigation helpers
  static void navigateTo(BuildContext context, Widget page) {
    Navigator.push(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) => page,
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          const begin = Offset(1.0, 0.0);
          const end = Offset.zero;
          const curve = Curves.easeInOut;

          var tween =
              Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
          var offsetAnimation = animation.drive(tween);

          return SlideTransition(
            position: offsetAnimation,
            child: child,
          );
        },
        transitionDuration: AppConstants.defaultAnimationDuration,
      ),
    );
  }

  static void navigateReplacement(BuildContext context, Widget page) {
    Navigator.pushReplacement(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) => page,
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          const begin = Offset(1.0, 0.0);
          const end = Offset.zero;
          const curve = Curves.easeInOut;

          var tween =
              Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
          var offsetAnimation = animation.drive(tween);

          return SlideTransition(
            position: offsetAnimation,
            child: child,
          );
        },
        transitionDuration: AppConstants.defaultAnimationDuration,
      ),
    );
  }

  // Device info helpers
  static bool isTablet(BuildContext context) {
    final shortestSide = MediaQuery.of(context).size.shortestSide;
    return shortestSide > 600;
  }

  static bool isLandscape(BuildContext context) {
    return MediaQuery.of(context).orientation == Orientation.landscape;
  }

  // Debug helpers
  static void log(String message, {bool isError = false}) {
    final timestamp = DateTime.now().toIso8601String();
    final prefix = isError ? '❌ ERROR' : '✅ INFO';
    print('$prefix [$timestamp]: $message');
  }

  static void logApiCall(String endpoint, {dynamic data, dynamic response}) {
    final timestamp = DateTime.now().toIso8601String();
    print('🌐 API CALL [$timestamp]: $endpoint');
    if (data != null) print('📦 Request: $data');
    if (response != null) print('📥 Response: $response');
  }
}
