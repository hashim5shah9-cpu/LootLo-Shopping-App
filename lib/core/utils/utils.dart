import '../config/app_config.dart';

class Formatters {
  Formatters._();

  static String currency(double value) {
    final isWhole = value == value.roundToDouble();
    return '${AppConfig.currencySymbol}'
        '${isWhole ? value.toStringAsFixed(0) : value.toStringAsFixed(2)}';
  }

  static String discountPercent(double original, double sale) {
    final percent = ((original - sale) / original * 100).round();
    return percent > 0 ? '$percent% OFF' : '';
  }
}

class Validators {
  Validators._();

  static String? email(String? value) {
    if (value == null || value.trim().isEmpty) return 'Email is required';
    final pattern = RegExp(r'^[\w\.-]+@[\w-]+\.\w{2,}$');
    if (!pattern.hasMatch(value.trim())) return 'Enter a valid email';
    return null;
  }

  static String? required(String? value, [String field = 'This field']) {
    if (value == null || value.trim().isEmpty) return '$field is required';
    return null;
  }

  static String? password(String? value) {
    if (value == null || value.isEmpty) return 'Password is required';
    if (value.length < 6) return 'Password must be at least 6 characters';
    return null;
  }

  static String? confirmPassword(String? value, String password) {
    if (value == null || value.isEmpty) return 'Confirm your password';
    if (value != password) return 'Passwords do not match';
    return null;
  }

  static String? phone(String? value) {
    if (value == null || value.trim().isEmpty) return 'Phone is required';
    final pattern = RegExp(r'^[0-9+\-\s]{8,15}$');
    if (!pattern.hasMatch(value.trim())) return 'Enter a valid phone number';
    return null;
  }
}
