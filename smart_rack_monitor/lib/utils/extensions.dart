import 'package:flutter/material.dart';

// String extensions
extension StringExtensions on String {
  String get capitalizeFirst {
    if (isEmpty) return this;
    return this[0].toUpperCase() + substring(1).toLowerCase();
  }

  String get toTitleCase {
    if (isEmpty) return this;
    return split(' ').map((word) => word.capitalizeFirst).join(' ');
  }

  bool get isEmail {
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    return emailRegex.hasMatch(this);
  }

  bool get isPhoneNumber {
    final phoneRegex = RegExp(r'^(\+33|0)[1-9](\d{2}){4}$');
    return phoneRegex.hasMatch(replaceAll(' ', ''));
  }

  String truncate(int maxLength) {
    if (length <= maxLength) return this;
    return '${substring(0, maxLength)}...';
  }
}

// DateTime extensions
extension DateTimeExtensions on DateTime {
  String get toFormattedDate {
    return Helpers.formatDate(this);
  }

  String get toFormattedDateTime {
    return Helpers.formatDateTime(this);
  }

  String get toFormattedTime {
    return Helpers.formatTime(this);
  }

  String get toRelativeTime {
    return Helpers.formatRelativeTime(this);
  }

  bool get isToday {
    final now = DateTime.now();
    return year == now.year && month == now.month && day == now.day;
  }

  bool get isThisWeek {
    final now = DateTime.now();
    final difference = now.difference(this);
    return difference.inDays < 7;
  }

  bool get isThisMonth {
    final now = DateTime.now();
    return year == now.year && month == now.month;
  }
}

// Color extensions
extension ColorExtensions on Color {
  Color darken([double amount = 0.1]) {
    assert(amount >= 0 && amount <= 1);

    final hsl = HSLColor.fromColor(this);
    final hslDark = hsl.withLightness((hsl.lightness - amount).clamp(0.0, 1.0));

    return hslDark.toColor();
  }

  Color lighten([double amount = 0.1]) {
    assert(amount >= 0 && amount <= 1);

    final hsl = HSLColor.fromColor(this);
    final hslLight =
        hsl.withLightness((hsl.lightness + amount).clamp(0.0, 1.0));

    return hslLight.toColor();
  }

  Color withOpacity(double opacity) {
    return withOpacity(opacity.clamp(0.0, 1.0));
  }
}

// BuildContext extensions
extension ContextExtensions on BuildContext {
  ThemeData get theme => Theme.of(this);
  TextTheme get textTheme => Theme.of(this).textTheme;
  ColorScheme get colorScheme => Theme.of(this).colorScheme;
  MediaQueryData get mediaQuery => MediaQuery.of(this);
  NavigatorState get navigator => Navigator.of(this);
  ScaffoldMessengerState get scaffoldMessenger => ScaffoldMessenger.of(this);

  double get width => mediaQuery.size.width;
  double get height => mediaQuery.size.height;
  double get aspectRatio => width / height;
  Orientation get orientation => mediaQuery.orientation;

  bool get isDarkMode => theme.brightness == Brightness.dark;
  bool get isLightMode => theme.brightness == Brightness.light;
  bool get isTablet => mediaQuery.size.shortestSide > 600;
  bool get isPhone => mediaQuery.size.shortestSide <= 600;
  bool get isLandscape => orientation == Orientation.landscape;
  bool get isPortrait => orientation == Orientation.portrait;

  void showSnackBar(String message, {bool isError = false}) {
    Helpers.showSnackBar(this, message, isError: isError);
  }

  void navigateTo(Widget page) {
    Helpers.navigateTo(this, page);
  }

  void navigateReplacement(Widget page) {
    Helpers.navigateReplacement(this, page);
  }

  void pop<T>([T? result]) {
    navigator.pop(result);
  }
}

// List extensions
extension ListExtensions<T> on List<T> {
  List<T> get unique {
    return toSet().toList();
  }

  List<T> separated(T separator) {
    if (isEmpty) return [];

    final result = <T>[];
    for (int i = 0; i < length; i++) {
      result.add(this[i]);
      if (i < length - 1) {
        result.add(separator);
      }
    }
    return result;
  }

  T? get safeFirst => isEmpty ? null : first;
  T? get safeLast => isEmpty ? null : last;
}

// Double extensions
extension DoubleExtensions on double {
  String get toFormattedString {
    return Helpers.formatNumber(this);
  }

  String get toPercentageString {
    return '${toStringAsFixed(1)}%';
  }

  String get toTemperatureString {
    return '${toStringAsFixed(1)}°C';
  }

  String get toVoltageString {
    return '${toStringAsFixed(0)}V';
  }
}

// Int extensions
extension IntExtensions on int {
  String get toFormattedString {
    return Helpers.formatNumber(toDouble());
  }

  String get toFileSizeString {
    return Helpers.formatFileSize(this);
  }

  String get toDurationString {
    if (this < 60) return '${this}m';
    if (this < 1440) return '${(this / 60).floor()}h ${this % 60}m';
    return '${(this / 1440).floor()}j ${((this % 1440) / 60).floor()}h';
  }
}
