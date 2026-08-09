class AppConfig {
  AppConfig._();

  static const String appName = 'LootLo';
  static const String appVersion = '1.0.0';
  static const int appBuildNumber = 1;

  static const String apiBaseUrl = 'https://api.example.com/v1';

  static const Duration apiTimeout = Duration(seconds: 20);

  static const String currencySymbol = 'Rs.';

  static const double shippingFee = 4.99;

  static const double freeShippingThreshold = 50.0;

  static const double taxRate = 0.07;
}
