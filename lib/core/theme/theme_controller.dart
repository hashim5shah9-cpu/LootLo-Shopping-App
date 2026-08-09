import 'package:flutter/material.dart';

import '../database/app_database.dart';
import 'app_theme.dart';

class ThemeController extends ChangeNotifier {
  ThemeController(this._isDark);

  bool _isDark;

  bool get isDark => _isDark;

  ThemeData get theme => isDark ? AppTheme.dark() : AppTheme.light();

  void toggle() {
    _isDark = !_isDark;
    AppDatabase.setDarkMode(_isDark);
    notifyListeners();
  }
}
